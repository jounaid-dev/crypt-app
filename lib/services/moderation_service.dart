import 'dart:typed_data';

import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

import '../models/payment_proof.dart';
import '../models/report.dart';
import 'account_flags_service.dart';
import 'moderation_validation.dart';

/// User facing moderation actions: filing reports and submitting payment
/// proofs.
///
/// Everything here runs as the signed-in user and is constrained by the RLS
/// policies in supabase/migrations/0001_moderation.sql. No privileged action
/// is reachable from this class.
class ModerationService {
  ModerationService._();

  static final ModerationService instance = ModerationService._();

  static const String screenshotBucket = 'report-screenshots';
  static const String paymentProofBucket = 'payment-proofs';

  final SupabaseClient _supabase = Supabase.instance.client;
  final AccountFlagsService _flags = AccountFlagsService.instance;

  static const Uuid _uuid = Uuid();

  /// Files a bug or abuse report, uploading any screenshots first.
  ///
  /// Screenshots are written to a private bucket under a folder named after
  /// the reporting user, which is the only prefix the storage policy allows.
  Future<Report> submitReport({
    required ReportCategory category,
    required String details,
    String? reportedUsername,
    List<Uint8List> screenshots = const <Uint8List>[],
  }) async {
    final error = ModerationValidation.validateReport(
      details: details,
      reportedUsername: reportedUsername,
      screenshotCount: screenshots.length,
    );

    if (error != null) {
      throw ModerationException(error.message);
    }

    final me = await _flags.requireUsername();

    final reported = reportedUsername?.trim();

    final paths = await Future.wait(
      screenshots.map(
        (bytes) => _upload(
          bucket: screenshotBucket,
          owner: me,
          bytes: bytes,
        ),
      ),
    );

    try {
      final response = await _supabase
          .from('reports')
          .insert({
            'reporter_username': me,
            'reported_username':
                (reported == null || reported.isEmpty) ? null : reported,
            'category': category.name,
            'details': details.trim(),
            'screenshots': paths,
          })
          .select()
          .single();

      return Report.fromJson(response);
    } catch (_) {
      // Do not leave orphaned screenshots behind when the report insert fails.
      await _removeUploads(screenshotBucket, paths);
      rethrow;
    }
  }

  /// Submits proof of a premium payment for manual review.
  ///
  /// [reference] is optional and normally empty. Premium is paid over
  /// Lightning, where the payment has no card-style transaction id, so the
  /// attached screenshot is the proof. The column stays populated with an empty
  /// string because the table requires a value.
  Future<PaymentProof> submitPaymentProof({
    required String amountText,
    required String method,
    required Uint8List proofImage,
    String reference = '',
    String? note,
  }) async {
    final error = ModerationValidation.validatePaymentProof(
      amountText: amountText,
      method: method,
      reference: reference,
      note: note,
    );

    if (error != null) {
      throw ModerationException(error.message);
    }

    if (proofImage.isEmpty) {
      throw ModerationException('Attach a photo of your payment receipt.');
    }

    final me = await _flags.requireUsername();

    final amount = ModerationValidation.trimmedAmount(amountText)!;

    final path = await _upload(
      bucket: paymentProofBucket,
      owner: me,
      bytes: proofImage,
    );

    try {
      final response = await _supabase
          .from('payment_proofs')
          .insert({
            'username': me,
            'amount': amount,
            'method': method.trim(),
            'reference': reference.trim(),
            'note': note?.trim(),
            'proof_path': path,
          })
          .select()
          .single();

      return PaymentProof.fromJson(response);
    } catch (_) {
      await _removeUploads(paymentProofBucket, <String>[path]);
      rethrow;
    }
  }

  /// Uploads bytes into a private bucket under `<owner>/`.
  Future<String> _upload({
    required String bucket,
    required String owner,
    required Uint8List bytes,
  }) async {
    final ({String extension, String contentType}) type = _detectImageType(bytes);

    final path = '$owner/${_uuid.v4()}.${type.extension}';

    await _supabase.storage.from(bucket).uploadBinary(
          path,
          bytes,
          fileOptions: FileOptions(
            upsert: false,
            contentType: type.contentType,
          ),
        );

    return path;
  }

  /// Detects the real image type from its first bytes.
  ///
  /// image_picker returns JPEG or PNG depending on the device, and the old code
  /// labelled every file as PNG. That mismatch made some viewers refuse the
  /// file even though the bytes were fine.
  ({String extension, String contentType}) _detectImageType(Uint8List bytes) {
    if (bytes.length >= 8 &&
        bytes[0] == 0x89 &&
        bytes[1] == 0x50 &&
        bytes[2] == 0x4E &&
        bytes[3] == 0x47) {
      return (extension: 'png', contentType: 'image/png');
    }

    if (bytes.length >= 3 &&
        bytes[0] == 0xFF &&
        bytes[1] == 0xD8 &&
        bytes[2] == 0xFF) {
      return (extension: 'jpg', contentType: 'image/jpeg');
    }

    if (bytes.length >= 6 &&
        bytes[0] == 0x47 &&
        bytes[1] == 0x49 &&
        bytes[2] == 0x46) {
      return (extension: 'gif', contentType: 'image/gif');
    }

    if (bytes.length >= 12 &&
        bytes[0] == 0x52 &&
        bytes[1] == 0x49 &&
        bytes[2] == 0x46 &&
        bytes[3] == 0x46 &&
        bytes[8] == 0x57 &&
        bytes[9] == 0x45 &&
        bytes[10] == 0x42 &&
        bytes[11] == 0x50) {
      return (extension: 'webp', contentType: 'image/webp');
    }

    return (extension: 'png', contentType: 'image/png');
  }

  Future<void> _removeUploads(String bucket, List<String> paths) async {
    if (paths.isEmpty) return;

    try {
      await _supabase.storage.from(bucket).remove(paths);
    } catch (_) {
      // Best effort cleanup only.
    }
  }
}

/// A moderation action that failed, with a message safe to show the user.
class ModerationException implements Exception {
  ModerationException(this.message);

  final String message;

  @override
  String toString() => message;
}
