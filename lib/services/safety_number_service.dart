import 'dart:convert';

import 'package:crypto/crypto.dart';

/// Builds the short number two people compare to confirm they are talking to
/// the right person and not to someone in the middle.
///
/// The number is a hash of both usernames and both public keys (signing and
/// encryption), sorted so both phones compute the same value. A person in the
/// middle would have to use different keys on each side, which gives a
/// different number on the two phones.
class SafetyNumberService {
  static const int _groups = 12;
  static const int _groupsPerLine = 4;

  static String generate({
    required String myUsername,
    required String mySigningKey,
    required String myEncryptionKey,
    required String peerUsername,
    required String peerSigningKey,
    required String peerEncryptionKey,
  }) {
    final entries = <String>[
      "$myUsername:$mySigningKey:$myEncryptionKey",
      "$peerUsername:$peerSigningKey:$peerEncryptionKey",
    ]..sort();

    final canonical = entries.join("|");

    final groups = <String>[];

    // Each SHA-256 block has 32 bytes: six 4-byte values, each mapped to a
    // 5-digit group. Two blocks give the 12 groups (60 digits).
    for (int round = 0; round < 2 && groups.length < _groups; round++) {
      final block = sha256.convert(utf8.encode("crypt-safety:$canonical:$round")).bytes;

      for (int g = 0; g < 6 && groups.length < _groups; g++) {
        final offset = g * 4;

        final value =
            (block[offset] << 24) |
            (block[offset + 1] << 16) |
            (block[offset + 2] << 8) |
            block[offset + 3];

        groups.add((value % 100000).toString().padLeft(5, "0"));
      }
    }

    final lines = <String>[];

    for (int i = 0; i < groups.length; i += _groupsPerLine) {
      final end = (i + _groupsPerLine).clamp(0, groups.length);

      lines.add(groups.sublist(i, end).join(" "));
    }

    return lines.join("\n");
  }
}
