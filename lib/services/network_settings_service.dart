import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Optional network settings: a user-supplied TURN relay for calls and a
/// user-supplied signaling server.
///
/// Defaults keep working with no setup: free STUN servers and the public
/// CRYPT signaling server. A TURN relay is only added when the user turns it
/// on and enters a valid address, which helps calls on mobile data and strict
/// Wi-Fi where direct connections fail.
class NetworkSettingsService {
  NetworkSettingsService._();

  static final NetworkSettingsService instance = NetworkSettingsService._();

  static const String defaultSignalingServer = "wss://crypt.fadehost.app/ws";

  static const String _turnEnabledKey = "crypt_turn_enabled";
  static const String _turnUrlsKey = "crypt_turn_urls";
  static const String _turnUsernameKey = "crypt_turn_username";
  static const String _turnPasswordKey = "crypt_turn_password";
  static const String _signalingUrlKey = "crypt_signaling_url";

  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  bool _loaded = false;
  bool _turnEnabled = false;
  List<String> _turnUrls = const <String>[];
  String _turnUsername = "";
  String _turnPassword = "";
  String _signalingUrl = defaultSignalingServer;

  bool get turnEnabled => _turnEnabled;

  List<String> get turnUrls => List<String>.unmodifiable(_turnUrls);

  String get turnUsername => _turnUsername;

  String get turnPassword => _turnPassword;

  String get signalingServer => _signalingUrl;

  bool get hasCustomSignalingServer =>
      _signalingUrl != defaultSignalingServer;

  /// The TURN entry to add to the WebRTC ICE server list, or null when TURN
  /// is off or has no usable address.
  Map<String, dynamic>? get turnServerEntry => buildTurnEntry(
        enabled: _turnEnabled,
        urls: _turnUrls,
        username: _turnUsername,
        password: _turnPassword,
      );

  /// Reads the saved settings once. Safe to call from every entry point; a
  /// storage failure falls back to the defaults instead of breaking the app.
  Future<void> ensureLoaded() async {
    if (_loaded) return;

    try {
      _turnEnabled = (await _storage.read(key: _turnEnabledKey)) == "true";
      _turnUrls = parseTurnUrls(await _storage.read(key: _turnUrlsKey) ?? "");
      _turnUsername = await _storage.read(key: _turnUsernameKey) ?? "";
      _turnPassword = await _storage.read(key: _turnPasswordKey) ?? "";

      final savedSignaling = normalizeSignalingUrl(
        await _storage.read(key: _signalingUrlKey),
      );
      _signalingUrl = savedSignaling ?? defaultSignalingServer;
    } catch (e) {
      debugPrint("[NetworkSettings] Could not load settings: $e");
    }

    _loaded = true;
  }

  Future<void> setTurnConfig({
    required bool enabled,
    required String urls,
    required String username,
    required String password,
  }) async {
    final parsed = parseTurnUrls(urls);

    await _storage.write(key: _turnEnabledKey, value: enabled ? "true" : "false");
    await _storage.write(key: _turnUrlsKey, value: parsed.join(","));
    await _storage.write(key: _turnUsernameKey, value: username.trim());
    await _storage.write(key: _turnPasswordKey, value: password);

    _turnEnabled = enabled;
    _turnUrls = parsed;
    _turnUsername = username.trim();
    _turnPassword = password;
    _loaded = true;
  }

  Future<void> setSignalingServer(String url) async {
    final normalized = normalizeSignalingUrl(url);

    if (normalized == null) {
      throw ArgumentError("Invalid signaling server address.");
    }

    await _storage.write(key: _signalingUrlKey, value: normalized);

    _signalingUrl = normalized;
    _loaded = true;
  }

  Future<void> resetSignalingServer() async {
    await _storage.delete(key: _signalingUrlKey);

    _signalingUrl = defaultSignalingServer;
    _loaded = true;
  }

  /// Splits a comma or whitespace separated list into non-empty entries.
  static List<String> splitServerList(String input) {
    return input
        .split(RegExp(r"[\s,]+"))
        .map((entry) => entry.trim())
        .where((entry) => entry.isNotEmpty)
        .toList();
  }

  /// Keeps only valid TURN addresses, in order, without duplicates.
  static List<String> parseTurnUrls(String input) {
    final seen = <String>{};
    final result = <String>[];

    for (final entry in splitServerList(input)) {
      if (isValidTurnUrl(entry) && seen.add(entry)) {
        result.add(entry);
      }
    }

    return result;
  }

  /// True when the input contains at least one entry that is not a valid TURN
  /// or TURNS address.
  static bool hasInvalidTurnUrl(String input) {
    return splitServerList(input).any((entry) => !isValidTurnUrl(entry));
  }

  static bool isValidTurnUrl(String url) {
    final trimmed = url.trim();
    final lower = trimmed.toLowerCase();

    String rest;

    if (lower.startsWith("turns:")) {
      rest = trimmed.substring(6);
    } else if (lower.startsWith("turn:")) {
      rest = trimmed.substring(5);
    } else {
      return false;
    }

    if (rest.startsWith("//")) {
      rest = rest.substring(2);
    }

    // TURN addresses have no // before the host. Cut off path/query first,
    // then take the host before any optional port.
    final authority = rest.split(RegExp(r"[/?#]")).first;

    if (authority.isEmpty) return false;

    if (authority.startsWith("[")) {
      final end = authority.indexOf("]");
      return end > 1;
    }

    final host = authority.split(":").first;

    if (host.isEmpty) return false;

    return RegExp(r"^[A-Za-z0-9.\-]+$").hasMatch(host);
  }

  /// Returns a trimmed ws:// or wss:// address, or null when it is not valid.
  static String? normalizeSignalingUrl(String? input) {
    final trimmed = input?.trim() ?? "";

    if (trimmed.isEmpty) return null;

    final uri = Uri.tryParse(trimmed);

    if (uri == null) return null;

    final scheme = uri.scheme.toLowerCase();

    if ((scheme != "ws" && scheme != "wss") || uri.host.isEmpty) {
      return null;
    }

    return trimmed;
  }

  /// Builds the ICE server entry for TURN, or null when it should not be used.
  static Map<String, dynamic>? buildTurnEntry({
    required bool enabled,
    required List<String> urls,
    required String username,
    required String password,
  }) {
    if (!enabled) return null;

    final validUrls = parseTurnUrls(urls.join(","));

    if (validUrls.isEmpty) return null;

    final entry = <String, dynamic>{"urls": validUrls};

    if (username.isNotEmpty) {
      entry["username"] = username;
      entry["credential"] = password;
    }

    return entry;
  }
}
