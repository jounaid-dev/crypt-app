import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'identity_service.dart';

class SessionService {
  SessionService._();

  static final SessionService instance = SessionService._();

  /// Where the master password is kept between app launches.
  ///
  /// It is stored in the OS keystore only. The unlock timestamp is stored
  /// next to it so the password can be used without asking again for a while,
  /// and then the user is asked to type it again for safety.
  static const String _passwordKey = "session_password";

  static const String _lastUnlockKey = "session_last_unlock";

  /// Where older builds kept the unlock password between app launches.
  static const String _legacyStoredPasswordKey = "session_unlock_password";

  /// How long a remembered password may be reused before the user must
  /// type it again.
  static const Duration _reverifyAfter = Duration(days: 7);

  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  String? _password;

  void unlock(String password) {
    _password = password;
  }

  String? get password => _password;

  /// Stores the password for the next cold starts.
  ///
  /// The password stays in the OS keystore. The unlock time is written so
  /// the app knows when to ask for it again.
  Future<void> remember(String password) async {
    unlock(password);

    try {
      await _storage.write(key: _passwordKey, value: password);
      await _storage.write(
        key: _lastUnlockKey,
        value: DateTime.now().toIso8601String(),
      );
      await _storage.delete(key: _legacyStoredPasswordKey);
    } catch (_) {
      // Nothing to clean up, or storage is unavailable.
    }
  }

  /// Reopens the stored session on a cold start.
  ///
  /// Returns true when a remembered password is still fresh enough to use.
  /// When it is too old or missing, the stored copy is removed and false is
  /// returned, so startup shows the UnlockPage and asks for the password
  /// again.
  Future<bool> restore() async {
    if (_password != null) {
      return true;
    }

    try {
      final stored = await _storage.read(key: _passwordKey);
      final lastStr = await _storage.read(key: _lastUnlockKey);

      if (stored != null && stored.isNotEmpty && lastStr != null) {
        final last = DateTime.tryParse(lastStr);

        if (last != null &&
            DateTime.now().difference(last) < _reverifyAfter) {
          unlock(stored);

          return true;
        }
      }

      // Expired or missing: remove the stored copy.
      await _storage.delete(key: _passwordKey);
      await _storage.delete(key: _lastUnlockKey);

      final legacy = await _storage.read(key: _legacyStoredPasswordKey);

      if (legacy != null && legacy.isNotEmpty) {
        await _storage.delete(key: _legacyStoredPasswordKey);
      }
    } catch (_) {
      // Never fail startup because of a storage problem.
    }

    return false;
  }

  /// Ends the session and takes the derived keypairs out of memory.
  void lock() {
    _password = null;

    IdentityService.clearKeyCache();

    try {
      _storage.delete(key: _passwordKey).ignore();
      _storage.delete(key: _lastUnlockKey).ignore();
      _storage.delete(key: _legacyStoredPasswordKey).ignore();
    } catch (_) {}
  }

  /// True when the remembered password is too old and must be typed again.
  Future<bool> needsReverify() async {
    try {
      final lastStr = await _storage.read(key: _lastUnlockKey);

      if (lastStr == null) return true;

      final last = DateTime.tryParse(lastStr);

      if (last == null) return true;

      return DateTime.now().difference(last) >= _reverifyAfter;
    } catch (_) {
      return true;
    }
  }
}
