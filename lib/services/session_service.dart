import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'identity_service.dart';

class SessionService {
  SessionService._();

  static final SessionService instance = SessionService._();

  /// Where older builds kept the unlock password between app launches.
  ///
  /// The raw password is no longer stored on disk. Keeping the unlock password
  /// meant anyone who could read the OS keystore entry had the account
  /// password itself, not just the derived keys. The password now lives only
  /// in memory for the current launch, and a returning user unlocks on the
  /// UnlockPage once per cold start.
  static const String _legacyStoredPasswordKey = "session_unlock_password";

  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  String? _password;

  void unlock(String password) {
    _password = password;
  }

  String? get password => _password;

  /// Unlocks the session for this launch only.
  ///
  /// Any password left on disk by an older build is removed here so it does
  /// not survive the upgrade.
  Future<void> remember(String password) async {
    unlock(password);

    try {
      await _storage.delete(key: _legacyStoredPasswordKey);
    } catch (_) {
      // Nothing to clean up, or storage is unavailable.
    }
  }

  /// Reopens the stored session on a cold start.
  ///
  /// Returns true only when a password is already in memory. The old stored
  /// copy is deleted (if present) and false is returned, so startup shows the
  /// UnlockPage and asks for the password again.
  Future<bool> restore() async {
    if (_password != null) {
      return true;
    }

    try {
      final legacy = await _storage.read(key: _legacyStoredPasswordKey);

      if (legacy != null && legacy.isNotEmpty) {
        await _storage.delete(key: _legacyStoredPasswordKey);
      }
    } catch (_) {
      // Never fail startup because of a storage cleanup problem.
    }

    return false;
  }

  /// Ends the session and takes the derived keypairs out of memory.
  ///
  /// IdentityService caches the unlocked private keys so that a key is not
  /// re-derived with a full PBKDF2 pass for every message. Locking exists to
  /// stop key material being reachable, so the cache has to be dropped here
  /// rather than at each individual call site: one place means a new lock
  /// point cannot forget it.
  void lock() {
    _password = null;

    IdentityService.clearKeyCache();

    // A sign-out must not leave a password on the device either.
    try {
      _storage.delete(key: _legacyStoredPasswordKey).ignore();
    } catch (_) {}
  }
}
