import 'dart:convert';

import 'package:cryptography/cryptography.dart';

import 'identity_service.dart';

class KeyExchangeService {
  final X25519 _algorithm = X25519();
  final IdentityService _identityService = IdentityService();

  final Hkdf _hkdf = Hkdf(
    hmac: Hmac.sha256(),
    outputLength: 32,
  );

  final Sha256 _sha256 = Sha256();

  /// Context string mixed into the HKDF step so the AES key can only be used
  /// for the chat transport and not for anything else derived from the same
  /// X25519 secret.
  static const String _keyInfo = "crypt-p2p-key-v2";

  /// Derives the shared chat key for [peerPublicKey].
  ///
  /// The raw X25519 output is never used as an AES key directly. It is passed
  /// through HKDF-SHA256 with a salt built from both public keys, so the key
  /// has full independent randomness and is bound to this exact pair of
  /// identities.
  Future<SecretKey> deriveSharedKey({
    required String password,
    required String peerPublicKey,
  }) async {
    final sharedSecret = await _deriveRawSharedKey(
      password: password,
      peerPublicKey: peerPublicKey,
    );

    final sharedBytes = await sharedSecret.extractBytes();

    final myKeyPair = await _identityService.getEncryptionKeyPair(password);

    final myPublicKey = await myKeyPair.extractPublicKey();

    final keys = <String>[
      base64Encode(myPublicKey.bytes),
      base64Encode(base64Decode(peerPublicKey)),
    ]..sort();

    final salt = (await _sha256.hash(utf8.encode(keys.join("|")))).bytes;

    return _hkdf.deriveKey(
      secretKey: SecretKey(sharedBytes),
      nonce: salt,
      info: utf8.encode(_keyInfo),
    );
  }

  /// The raw X25519 secret used by builds before the HKDF step was added.
  ///
  /// Only read when a stored or incoming message cannot be decrypted with the
  /// current key, so chat history written by older builds still opens.
  Future<SecretKey> deriveLegacySharedKey({
    required String password,
    required String peerPublicKey,
  }) {
    return _deriveRawSharedKey(
      password: password,
      peerPublicKey: peerPublicKey,
    );
  }

  Future<SecretKey> _deriveRawSharedKey({
    required String password,
    required String peerPublicKey,
  }) async {
    if (password.isEmpty) {
      throw Exception("Password is required.");
    }

    if (peerPublicKey.isEmpty) {
      throw Exception("Peer public encryption key is missing.");
    }

    // ------------------------------------------------------------
    // LOAD MY X25519 KEYPAIR
    // ------------------------------------------------------------

    final myKeyPair =
        await _identityService.getEncryptionKeyPair(password);

    // ------------------------------------------------------------
    // DECODE PEER PUBLIC KEY
    // ------------------------------------------------------------

    final List<int> peerPublicKeyBytes;

    try {
      peerPublicKeyBytes = base64Decode(peerPublicKey);
    } catch (_) {
      throw Exception(
        "Invalid peer encryption public key.",
      );
    }

    // X25519 public keys are exactly 32 bytes.
    if (peerPublicKeyBytes.length != 32) {
      throw Exception(
        "Invalid X25519 public key length.",
      );
    }

    final peerKey = SimplePublicKey(
      peerPublicKeyBytes,
      type: KeyPairType.x25519,
    );

    // ------------------------------------------------------------
    // X25519 DIFFIE-HELLMAN
    // ------------------------------------------------------------

    return _algorithm.sharedSecretKey(
      keyPair: myKeyPair,
      remotePublicKey: peerKey,
    );
  }
}
