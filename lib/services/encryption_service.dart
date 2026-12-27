import 'dart:convert';
import 'package:cryptography/cryptography.dart';

class EncryptionService {
  final Cipher algorithm = AesGcm.with256bits();

  /// Encrypts a plaintext string for the given shared key.
  ///
  /// This is the outbound path used by the chat page and the unit tests.
  /// It produces a base64 string whose layout matches the [decryptMessage]
  /// expectations, so the two paths always pair.
  Future<String> encryptMessage({
    required String message,
    required SecretKey key,
  }) async {
    return encryptBytes(
      data: utf8.encode(message),
      key: key,
    );
  }

  /// Encrypts raw bytes (for example a photo or a voice note).
  ///
  /// The output layout is nonce || ciphertext || mac, base64 encoded, the
  /// same layout that [decryptMessage] reads.
  Future<String> encryptBytes({
    required List<int> data,
    required SecretKey key,
  }) async {
    final nonce = algorithm.newNonce();

    final secretBox = await algorithm.encrypt(
      data,
      secretKey: key,
      nonce: nonce,
    );

    return base64Encode(secretBox.concatenation());
  }

  /// Decrypts a base64 string produced by [encryptBytes].
  Future<List<int>> decryptBytes({
    required String encryptedMessage,
    required SecretKey key,
  }) async {
    final bytes = base64Decode(encryptedMessage);

    final secretBox = SecretBox.fromConcatenation(
      bytes,
      nonceLength: algorithm.nonceLength,
      macLength: algorithm.macAlgorithm.macLength,
    );

    return algorithm.decrypt(
      secretBox,
      secretKey: key,
    );
  }

  /// The critical decryption path must never surface a "failed/no result"
  /// boolean to the UI. It either returns the plaintext or throws, so the
  /// caller can treat any non-success as a true error rather than a silent
  /// "false" that can be mistaken for a legitimate empty result.
  Future<String> decryptMessage({
    required String encryptedMessage,
    required SecretKey key,
  }) async {
    final clear = await decryptBytes(
      encryptedMessage: encryptedMessage,
      key: key,
    );

    return utf8.decode(clear);
  }
}
