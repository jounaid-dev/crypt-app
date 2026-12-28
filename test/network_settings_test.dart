import 'package:crypt_messenger/services/network_settings_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('TURN addresses', () {
    test('accepts turn and turns addresses with a host', () {
      expect(
        NetworkSettingsService.isValidTurnUrl("turn:relay.example.com:3478"),
        isTrue,
      );
      expect(
        NetworkSettingsService.isValidTurnUrl(
          "turns:relay.example.com:5349?transport=tcp",
        ),
        isTrue,
      );
      expect(
        NetworkSettingsService.isValidTurnUrl("turn:192.168.1.10:3478"),
        isTrue,
      );
    });

    test('rejects other schemes and addresses without a host', () {
      expect(
        NetworkSettingsService.isValidTurnUrl("stun:stun.example.com:3478"),
        isFalse,
      );
      expect(
        NetworkSettingsService.isValidTurnUrl("https://relay.example.com"),
        isFalse,
      );
      expect(NetworkSettingsService.isValidTurnUrl("turn:"), isFalse);
      expect(NetworkSettingsService.isValidTurnUrl(""), isFalse);
    });

    test('parses comma and space separated lists and removes duplicates', () {
      final parsed = NetworkSettingsService.parseTurnUrls(
        " turn:a.example:3478 , turn:b.example:3478\n"
        "turn:a.example:3478  not-a-turn-url ",
      );

      expect(parsed, <String>[
        "turn:a.example:3478",
        "turn:b.example:3478",
      ]);
    });

    test('flags an input that contains an invalid entry', () {
      expect(
        NetworkSettingsService.hasInvalidTurnUrl(
          "turn:a.example:3478, https://example.com",
        ),
        isTrue,
      );
      expect(
        NetworkSettingsService.hasInvalidTurnUrl(
          "turn:a.example:3478 turn:b.example:3478",
        ),
        isFalse,
      );
      expect(NetworkSettingsService.hasInvalidTurnUrl(""), isFalse);
    });
  });

  group('signaling server address', () {
    test('accepts ws and wss addresses', () {
      expect(
        NetworkSettingsService.normalizeSignalingUrl(
          " wss://signal.example.com/ws ",
        ),
        "wss://signal.example.com/ws",
      );
      expect(
        NetworkSettingsService.normalizeSignalingUrl("ws://10.0.0.2:8080/ws"),
        "ws://10.0.0.2:8080/ws",
      );
    });

    test('rejects missing or non-WebSocket addresses', () {
      expect(NetworkSettingsService.normalizeSignalingUrl(null), isNull);
      expect(NetworkSettingsService.normalizeSignalingUrl("   "), isNull);
      expect(
        NetworkSettingsService.normalizeSignalingUrl(
          "https://signal.example.com/ws",
        ),
        isNull,
      );
      expect(NetworkSettingsService.normalizeSignalingUrl("wss://"), isNull);
    });
  });

  group('ICE server entry', () {
    test('is omitted when TURN is off or has no valid address', () {
      expect(
        NetworkSettingsService.buildTurnEntry(
          enabled: false,
          urls: const <String>["turn:a.example:3478"],
          username: "user",
          password: "pass",
        ),
        isNull,
      );
      expect(
        NetworkSettingsService.buildTurnEntry(
          enabled: true,
          urls: const <String>["https://not-turn.example"],
          username: "",
          password: "",
        ),
        isNull,
      );
    });

    test('includes credentials only when a username is set', () {
      final withUser = NetworkSettingsService.buildTurnEntry(
        enabled: true,
        urls: const <String>["turn:a.example:3478"],
        username: "crypt",
        password: "secret",
      );

      expect(withUser, <String, dynamic>{
        "urls": <String>["turn:a.example:3478"],
        "username": "crypt",
        "credential": "secret",
      });

      final withoutUser = NetworkSettingsService.buildTurnEntry(
        enabled: true,
        urls: const <String>["turn:a.example:3478"],
        username: "",
        password: "unused",
      );

      expect(withoutUser, <String, dynamic>{
        "urls": <String>["turn:a.example:3478"],
      });
    });

    test('keeps only valid addresses and drops duplicates', () {
      final entry = NetworkSettingsService.buildTurnEntry(
        enabled: true,
        urls: const <String>[
          "turn:a.example:3478",
          "turn:a.example:3478",
          "bad-host",
        ],
        username: "",
        password: "",
      );

      expect(entry, <String, dynamic>{
        "urls": <String>["turn:a.example:3478"],
      });
    });
  });
}
