import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

import 'network_settings_service.dart';

class SignalingService {
  SignalingService._();

  static final SignalingService instance = SignalingService._();

  /// WebSocket address used for signaling.
  ///
  /// Uses the public CRYPT server unless the user set their own server in
  /// Settings. Read through a getter so a changed setting applies on the next
  /// connect without restarting the app.
  String get server => NetworkSettingsService.instance.signalingServer;

  /// The broadcast stream listeners subscribe to.
  ///
  /// Created once and kept across reconnects. It used to be built inside
  /// connect() and closed on teardown, so an automatic reconnect would hand
  /// every existing listener a dead stream and no further events would ever be
  /// delivered. It is only closed on an explicit disconnect().
  StreamController<dynamic>? _streamController;

  StreamController<dynamic> get _events {
    return _streamController ??= StreamController<dynamic>.broadcast();
  }

  WebSocketChannel? _channel;
  StreamSubscription? _channelSubscription;
  String? _currentUsername;

  bool _connected = false;

  bool get isConnected => _connected;

  /// True while a socket is being opened, so callers can tell "not ready yet"
  /// apart from "not available at all".
  bool get isConnecting => _connecting;

  bool _connecting = false;

  /// Set by disconnect() so an intentional close does not schedule a
  /// reconnect behind the user's back.
  bool _closedDeliberately = false;

  /// Frames produced before the socket was ready.
  ///
  /// Sending while disconnected used to be a silent no-op, so a conversation
  /// request, offer, answer or ICE candidate raised while the socket was still
  /// opening was thrown away with no error anywhere. The far end then waited
  /// out its connection timeout for a frame that was never sent. Frames are
  /// held here instead and flushed in order the moment the socket is ready.
  final List<Map<String, dynamic>> _pendingFrames =
      <Map<String, dynamic>>[];

  /// Bound on the backlog, so a peer that is offline for a long time cannot
  /// grow this without limit. Conversation requests are the only frames worth
  /// holding on to; older signals are dropped first because they are stale by
  /// the time a socket reopens.
  static const int _maxPendingFrames = 32;

  Timer? _reconnectTimer;

  /// Watches a socket that still looks open but has stopped carrying answers.
  ///
  /// A phone that moves between Wi-Fi and mobile data often keeps a socket
  /// that never reports an error: writes go into a connection that no longer
  /// reaches the server, so offers and candidates are lost and the chat sits
  /// on "connecting". The periodic blacklist refresh doubles as a ping; if
  /// nothing at all comes back the socket is rebuilt.
  Timer? _livenessTimer;

  static const Duration _livenessTimeout = Duration(seconds: 10);

  /// How many probes may go unanswered before the socket is rebuilt.
  ///
  /// The probe is a blacklist_request, and the server deliberately sends
  /// nothing back while its blacklist is empty (`sendBlacklistToUser` returns
  /// early when the version is 0). Treating one silent probe as a dead socket
  /// rebuilt a perfectly healthy connection every ten seconds. The server
  /// forwards WebRTC signaling only to clients that are connected at that
  /// instant and keeps no queue for it, so every one of those rebuilds threw
  /// away offers, answers and ICE candidates: scanning still worked (those
  /// conversation requests are queued and delivered later) while the chat sat
  /// on "Connecting to P2P..." indefinitely. Silence is now only treated as a
  /// stale socket after several consecutive probes, and any inbound frame
  /// resets the count.
  static const int _maxSilentProbes = 3;

  /// The larger limit used while this server has never sent a blacklist.
  ///
  /// A blacklist that has never had an entry is the normal state of a fresh
  /// server, and then no probe is ever answered at all, so silence says
  /// nothing about the socket. It is still worth recovering from a half-open
  /// connection, just far less eagerly.
  static const int _maxSilentProbesWithoutBlacklist = 9;

  int _silentProbes = 0;

  /// Whether this server has ever answered with a blacklist.
  bool _hasSeenBlacklistUpdate = false;

  /// Backoff schedule for an unexpected drop, in milliseconds.
  /// Optimized: faster reconnection, max 5s instead of 15s.
  static const List<int> _reconnectDelaysMs = <int>[
    500,
    1000,
    2000,
    4000,
    5000,
  ];

  int _reconnectAttempt = 0;

  /// Fires once a socket has been up long enough to be considered healthy, at
  /// which point the backoff is allowed to reset.
  Timer? _stabilityTimer;

  /// Timer for periodic ban checks while connected.
  Timer? _banCheckTimer;

  // ============================================================
  // CONNECTION
  // ============================================================

  /// The attempt currently opening a socket, if any.
  ///
  /// HomePage and ChatPage both call connect() when they start. Two
  /// overlapping attempts used to tear down each other's socket, which left
  /// the app flapping between reconnecting and online. A second caller now
  /// waits for the attempt that is already running instead.
  Future<void>? _connectInFlight;

  Future<void> connect(String username) {
    final inFlight = _connectInFlight;

    if (inFlight != null) {
      return inFlight;
    }

    final future = _openSocket(username);

    _connectInFlight = future;

    return future.whenComplete(() {
      if (identical(_connectInFlight, future)) {
        _connectInFlight = null;
      }
    });
  }

  Future<void> _openSocket(String username) async {
    await NetworkSettingsService.instance.ensureLoaded();

    // The event stream deliberately survives: listeners subscribed to it must
    // keep receiving events across a reconnect.
    await _teardown(closeStream: false);

    // Materialise the stream now, not on the first inbound event. Listeners
    // read .stream straight after connect() returns, and a lazily created
    // controller would not exist yet.
    _streamController ??= StreamController<dynamic>.broadcast();

    _closedDeliberately = false;

    _connecting = true;

    _currentUsername = username;
    _connected = false;

    // The backoff attempt counter is deliberately NOT reset here. Resetting it
    // on every attempt made a failing server reconnect forever at 500ms,
    // because each retry started the schedule over. It is cleared only once a
    // socket has stayed up long enough to be trusted.

    try {
      final channel = WebSocketChannel.connect(Uri.parse(server));

      _channel = channel;

      _channelSubscription = channel.stream.listen(
        (data) {
          // Anything at all from the server proves the socket is alive.
          _livenessTimer?.cancel();
          _livenessTimer = null;

          _silentProbes = 0;

          try {
            final decoded = jsonDecode(data.toString());

            if (decoded is Map<String, dynamic>) {
              if (decoded["type"]?.toString() == "blacklist_update") {
                _hasSeenBlacklistUpdate = true;
              }

              _checkBlacklistForBan(decoded);
            }

            if (!_events.isClosed) {
              _events.add(decoded);
            }
          } catch (_) {
            if (!_events.isClosed) {
              _events.add(data);
            }
          }
        },
        onError: (error) {
          _connected = false;

          if (!_events.isClosed) {
            _events.addError(error);
          }

          _scheduleReconnect();
        },
        onDone: () {
          _connected = false;

          _scheduleReconnect();
        },
        cancelOnError: false,
      );

      // Bound the wait. A socket that never reports ready used to leave the
      // app stuck in "connecting" with no reconnect scheduled at all.
      await channel.ready.timeout(const Duration(seconds: 10));

      _connected = true;
      _connecting = false;

      // Register with the server.
      _send({"type": "register", "username": username});

      // Request the complete current blacklist.
      requestBlacklist();

      // Hand over anything that was produced while the socket was opening.
      _flushPendingFrames();

      // Start periodic ban check while connected (every 30 seconds)
      _startBanCheckTimer(username);

      // Only treat the socket as healthy once it has actually stayed up. A
      // server that accepts and immediately drops would otherwise reset the
      // backoff on every attempt and turn into a tight 500ms loop.
      _stabilityTimer?.cancel();

      _stabilityTimer = Timer(const Duration(seconds: 30), () {
        _reconnectAttempt = 0;
      });
    } catch (error) {
      debugPrint("[Signaling] Connection to $server failed: $error");
      _connected = false;
      _connecting = false;

      _scheduleReconnect();
    }
  }

  /// Periodically refresh the blacklist while connected.
  ///
  /// The server answers blacklist_request with the full
  /// blacklist, so this doubles as a ban check: when the
  /// account has been deleted server-side, the next
  /// blacklist_update contains this username and triggers
  /// a force disconnect.
  void _startBanCheckTimer(String username) {
    _banCheckTimer?.cancel();
    _banCheckTimer = Timer.periodic(const Duration(seconds: 30), (timer) {
      if (!_connected || _closedDeliberately) {
        timer.cancel();
        return;
      }
      requestBlacklist();
    });
  }

  /// Checks a server blacklist update for this account.
  ///
  /// The server sends the blacklist on register, on every
  /// blacklist_request, and broadcasts it whenever an account
  /// is deleted. If this username appears in the entries, the
  /// account was removed server-side: notify the UI and drop
  /// the socket.
  void _checkBlacklistForBan(Map<String, dynamic> data) {
    if (data["type"]?.toString() != "blacklist_update") {
      return;
    }

    final username = _currentUsername;

    if (username == null || username.isEmpty) {
      return;
    }

    final payload = data["payload"];

    if (payload is! Map) {
      return;
    }

    final entries = payload["entries"];

    if (entries is! List) {
      return;
    }

    for (final entry in entries) {
      if (entry is Map &&
          entry["username"]?.toString() == username) {
        debugPrint("[Signaling] Account banned on server: $username");

        if (!_events.isClosed) {
          _events.add({
            "type": "force_disconnect",
            "reason": "Your account has been banned.",
          });
        }

        disconnect();
        return;
      }
    }
  }

  /// Retries the socket after a drop, backing off so a server outage does not
  /// turn into a reconnect loop.
  ///
  /// Optimized for faster reconnection: starts at 500ms, caps at 5s instead of 15s.
  void _scheduleReconnect() {
    if (_closedDeliberately) return;

    if (_reconnectTimer?.isActive ?? false) return;

    if (_currentUsername == null) return;

    final int index = _reconnectAttempt < _reconnectDelaysMs.length
        ? _reconnectAttempt
        : _reconnectDelaysMs.length - 1;

    final int delayMs = _reconnectDelaysMs[index];

    _reconnectAttempt++;

    _reconnectTimer = Timer(
      Duration(milliseconds: delayMs),
      () {
        _reconnectTimer = null;

        if (_closedDeliberately) return;

        final String username = _currentUsername ?? "";

        if (username.isEmpty) return;

        unawaited(connect(username));
      },
    );
  }

  /// Fast reconnect - attempts immediate reconnection without backoff.
  /// Used when the app regains focus and we suspect the connection may be stale.
  void fastReconnect() {
    if (_closedDeliberately) return;
    if (_currentUsername == null) return;
    if (_connected || _connecting) return;

    // Cancel any pending reconnect
    _reconnectTimer?.cancel();
    _reconnectTimer = null;
    _reconnectAttempt = 0;

    unawaited(connect(_currentUsername!));
  }

  /// Reopens the socket so a newly saved signaling server takes effect.
  ///
  /// Does nothing when no account has connected yet; the next connect() will
  /// read the new address on its own.
  Future<void> reconnectWithCurrentServer() async {
    final username = _currentUsername;

    if (username == null || username.isEmpty) return;

    _closedDeliberately = false;

    _reconnectTimer?.cancel();
    _reconnectTimer = null;

    _reconnectAttempt = 0;

    await _teardown(closeStream: false);

    await connect(username);
  }

  // ============================================================
  // CONVERSATION REQUEST
  // ============================================================

  void sendConversationRequest({
    required String target,
    required Map<String, dynamic> payload,
  }) {
    _send({
      "type": "conversation_request",
      "sender": _currentUsername,
      "target": target,
      "payload": payload,
    });
  }

  // ============================================================
  // CONVERSATION ACCEPT
  // ============================================================

  void sendConversationAccept({
    required String target,
    required Map<String, dynamic> payload,
  }) {
    _send({
      "type": "conversation_accept",
      "sender": _currentUsername,
      "target": target,
      "payload": payload,
    });
  }

  // ============================================================
  // CONVERSATION REJECT
  // ============================================================

  void sendConversationReject({
    required String target,
    required Map<String, dynamic> payload,
  }) {
    _send({
      "type": "conversation_reject",
      "sender": _currentUsername,
      "target": target,
      "payload": payload,
    });
  }

  // ============================================================
  // ACCOUNT DELETED
  // ============================================================

  /// Notifies the server that this account has been deleted.
  ///
  /// The server adds the username + publicId to its
  /// authoritative blacklist and broadcasts the updated
  /// blacklist to connected clients.
  void sendAccountDeleted({
    required String username,
    required String publicId,
  }) {
    _send({
      "type": "account_deleted",
      "sender": username,
      "payload": {"username": username, "publicId": publicId},
    });
  }

  // ============================================================
  // BLACKLIST
  // ============================================================

  /// Requests the complete current blacklist from the server.
  void requestBlacklist() {
    if (_currentUsername == null) {
      return;
    }

    _send({"type": "blacklist_request", "sender": _currentUsername});

    _armLivenessCheck();
  }

  /// Starts the "did the server answer?" watchdog.
  void _armLivenessCheck() {
    if (!_connected || _closedDeliberately) return;

    _livenessTimer?.cancel();

    _livenessTimer = Timer(_livenessTimeout, () {
      _livenessTimer = null;

      if (!_connected || _closedDeliberately) return;

      _silentProbes++;

      final int limit = _hasSeenBlacklistUpdate
          ? _maxSilentProbes
          : _maxSilentProbesWithoutBlacklist;

      // An empty blacklist means the server has nothing to answer with, so a
      // single miss proves nothing. Keep the socket and wait for the next
      // probe instead of dropping a handshake that is still in flight.
      if (_silentProbes < limit) {
        debugPrint(
          "[Signaling] No reply to probe "
          "($_silentProbes/$limit); keeping the socket.",
        );

        _armLivenessCheck();

        return;
      }

      _silentProbes = 0;

      debugPrint(
        "[Signaling] Server stopped answering; rebuilding the socket.",
      );

      unawaited(_recoverStaleSocket());
    });
  }

  /// Drops a socket that stopped answering and reconnects immediately.
  Future<void> _recoverStaleSocket() async {
    if (_closedDeliberately) return;

    _livenessTimer?.cancel();
    _livenessTimer = null;

    final subscription = _channelSubscription;
    final channel = _channel;

    _channelSubscription = null;
    _channel = null;

    _connected = false;
    _connecting = false;

    await subscription?.cancel();

    try {
      await channel?.sink.close();
    } catch (_) {}

    _scheduleReconnect();
  }

  // ============================================================
  // WEBRTC OFFER
  // ============================================================

  void sendOffer({
    required String target,
    required RTCSessionDescription offer,
    required String handshakeId,
  }) {
    _send({
      "type": "offer",
      "sender": _currentUsername,
      "target": target,
      "payload": {
        "sdp": offer.sdp,
        "type": offer.type,
        "sid": handshakeId,
      },
    });
  }

  // ============================================================
  // WEBRTC ANSWER
  // ============================================================

  void sendAnswer({
    required String target,
    required RTCSessionDescription answer,
    required String handshakeId,
  }) {
    _send({
      "type": "answer",
      "sender": _currentUsername,
      "target": target,
      "payload": {
        "sdp": answer.sdp,
        "type": answer.type,
        "sid": handshakeId,
      },
    });
  }

  // ============================================================
  // WEBRTC ICE CANDIDATE
  // ============================================================

  void sendCandidate({
    required String target,
    required RTCIceCandidate candidate,
    required String handshakeId,
  }) {
    _send({
      "type": "candidate",
      "sender": _currentUsername,
      "target": target,
      "payload": {
        "candidate": candidate.candidate,
        "sdpMid": candidate.sdpMid,
        "sdpMLineIndex": candidate.sdpMLineIndex,
        "sid": handshakeId,
      },
    });
  }

  // ============================================================
  // CALL SIGNALING
  //
  // The signaling server already forwards offer, answer and candidate
  // frames. Call frames reuse those three types with kind=call and a callId,
  // so no server change is needed and chat signaling ignores them.
  // ============================================================

  void sendCallOffer({
    required String target,
    required RTCSessionDescription offer,
    required String callId,
    required bool video,
    String? signature,
    String? senderSigningPublicKey,
    int? timestamp,
  }) {
    _send({
      "type": "offer",
      "sender": _currentUsername,
      "target": target,
      "payload": {
        "kind": "call",
        "action": "invite",
        "callId": callId,
        "video": video,
        "sdp": offer.sdp,
        "type": offer.type,
        "sid": "call_$callId",
        "timestamp": ?timestamp,
        "signature": ?signature,
        "senderSigningPublicKey": ?senderSigningPublicKey,
      },
    });
  }

  void sendCallAnswer({
    required String target,
    required RTCSessionDescription answer,
    required String callId,
    String? signature,
    String? senderSigningPublicKey,
    int? timestamp,
  }) {
    _send({
      "type": "answer",
      "sender": _currentUsername,
      "target": target,
      "payload": {
        "kind": "call",
        "action": "answer",
        "callId": callId,
        "sdp": answer.sdp,
        "type": answer.type,
        "sid": "call_$callId",
        "timestamp": ?timestamp,
        "signature": ?signature,
        "senderSigningPublicKey": ?senderSigningPublicKey,
      },
    });
  }

  void sendCallCandidate({
    required String target,
    required RTCIceCandidate candidate,
    required String callId,
  }) {
    _send({
      "type": "candidate",
      "sender": _currentUsername,
      "target": target,
      "payload": {
        "kind": "call",
        "action": "candidate",
        "callId": callId,
        "candidate": candidate.candidate,
        "sdpMid": candidate.sdpMid,
        "sdpMLineIndex": candidate.sdpMLineIndex,
        "sid": "call_$callId",
      },
    });
  }

  /// Ends, rejects or cancels a call. Sent as an offer frame with an empty
  /// SDP so the existing server forwards it like any other call control.
  void sendCallControl({
    required String target,
    required String callId,
    required String action,
  }) {
    _send({
      "type": "offer",
      "sender": _currentUsername,
      "target": target,
      "payload": {
        "kind": "call",
        "action": action,
        "callId": callId,
        "sid": "call_$callId",
        "type": "offer",
        "sdp": "",
      },
    });
  }

  // ============================================================
  // INTERNAL SEND
  // ============================================================

  void _send(Map<String, dynamic> data) {
    if (_channel == null || !_connected) {
      _queueFrame(data);

      return;
    }

    try {
      _channel!.sink.add(jsonEncode(data));
    } catch (_) {
      // The socket failed mid-write. Keep the frame so the reconnect can
      // deliver it rather than losing it.
      _queueFrame(data);
    }
  }

  /// Holds a frame until the socket is ready.
  void _queueFrame(Map<String, dynamic> data) {
    final String type = data["type"]?.toString() ?? "";

    // Call signaling is time-sensitive: a call invite or answer that could not
    // be sent right away is stale by the time the socket reopens, and flushing
    // it later shows up as a late or ghost call. Drop these instead of queuing.
    final payload = data["payload"];
    if (payload is Map && payload["kind"]?.toString() == "call") {
      return;
    }

    // Registration and blacklist refreshes are rebuilt on every connect, so
    // holding an old copy would only duplicate them.

    if (type == "register" || type == "blacklist_request") {
      return;
    }

    // An offer or answer that could not be sent is superseded by the next
    // one. Flushing a backlog of seven identical offers after a reconnect
    // made the other device rebuild its connection seven times in a row.
    if (type == "offer" || type == "answer") {
      _pendingFrames.removeWhere((frame) => frame["type"] == type);
    }

    // An ICE candidate for a peer connection that no longer exists is noise by
    // the time the socket reopens.
    if (type == "candidate" && _pendingFrames.length >= _maxPendingFrames) {
      return;
    }

    if (_pendingFrames.length >= _maxPendingFrames) {
      // An ICE candidate belongs to a handshake that is already stale, while a
      // conversation request is the only thing that makes the other side aware
      // of the new chat. Drop the oldest candidate rather than the oldest
      // frame, so a busy reconnect cannot silently swallow the request.
      final int candidateIndex = _pendingFrames.indexWhere(
        (frame) => frame["type"] == "candidate",
      );

      _pendingFrames.removeAt(candidateIndex >= 0 ? candidateIndex : 0);
    }

    _pendingFrames.add(data);
  }

  void _flushPendingFrames() {
    if (_pendingFrames.isEmpty) return;

    final List<Map<String, dynamic>> frames = List<Map<String, dynamic>>.of(
      _pendingFrames,
    );

    _pendingFrames.clear();

    for (final Map<String, dynamic> frame in frames) {
      try {
        _channel?.sink.add(jsonEncode(frame));
      } catch (_) {
        // Still not usable. Put the rest back so the next attempt retries.
        _pendingFrames.add(frame);
      }
    }
  }

  // ============================================================
  // STREAM
  // ============================================================

  Stream<dynamic> get stream {
    final controller = _streamController;

    if (controller == null) {
      throw StateError("Call connect() before listening to signaling stream.");
    }

    return controller.stream;
  }

  // ============================================================
  // DISCONNECT
  // ============================================================

  void disconnect() {
    _closedDeliberately = true;

    _reconnectTimer?.cancel();
    _reconnectTimer = null;

    _banCheckTimer?.cancel();
    _banCheckTimer = null;

    _livenessTimer?.cancel();
    _livenessTimer = null;

    _pendingFrames.clear();

    unawaited(_teardown(closeStream: true));

    _currentUsername = null;
  }

  /// Closes the current socket without touching the reconnect state, so both
  /// an explicit disconnect and a reconnect can share it.
  ///
  /// [closeStream] is only true for an explicit disconnect. A reconnect has to
  /// leave the event stream open or every existing listener is stranded.
  Future<void> _teardown({required bool closeStream}) async {
    _connected = false;
    _connecting = false;

    _silentProbes = 0;

    _stabilityTimer?.cancel();
    _stabilityTimer = null;

    _banCheckTimer?.cancel();
    _banCheckTimer = null;

    _livenessTimer?.cancel();
    _livenessTimer = null;

    final subscription = _channelSubscription;
    final channel = _channel;

    _channelSubscription = null;
    _channel = null;

    await subscription?.cancel();

    try {
      await channel?.sink.close();
    } catch (_) {}

    if (!closeStream) return;

    final controller = _streamController;

    _streamController = null;

    try {
      await controller?.close();
    } catch (_) {}
  }
}
