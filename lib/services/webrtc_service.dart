import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';

import 'network_settings_service.dart';

class WebRTCService {
  WebRTCService._();

  static final WebRTCService instance = WebRTCService._();

  /// Free STUN servers used for direct P2P connections (chat and calls).
  ///
  /// STUN is enough when both devices can reach each other. On strict mobile
  /// or office networks a TURN relay is required; the user can add their own
  /// relay in Settings. See [resolveIceServers].
  static const List<Map<String, dynamic>> defaultIceServers =
      <Map<String, dynamic>>[
    {
      "urls": [
        "stun:stun.l.google.com:19302",
        "stun:stun1.l.google.com:19302",
        "stun:stun2.l.google.com:19302",
        "stun:stun3.l.google.com:19302",
      ],
    },
    {
      "urls": [
        "stun:stun.cloudflare.com:3478",
        "stun:stun.nextcloud.com:443",
      ],
    },
  ];

  /// Default ICE servers plus the user's own TURN relay when one is set in
  /// Settings. Nothing changes for users who do not set a relay.
  static Future<List<Map<String, dynamic>>> resolveIceServers() async {
    final networkSettings = NetworkSettingsService.instance;

    await networkSettings.ensureLoaded();

    final turnEntry = networkSettings.turnServerEntry;

    return <Map<String, dynamic>>[
      ...defaultIceServers.map(
        (server) => Map<String, dynamic>.from(server),
      ),
      ?turnEntry,
    ];
  }

  RTCPeerConnection? peerConnection;
  RTCDataChannel? dataChannel;

  void Function(RTCIceCandidate candidate)? onIceCandidate;
  void Function(String message)? onMessage;
  void Function(RTCDataChannelState state)? onDataChannelState;

  // Called when WebRTC determines that the P2P connection has failed.
  void Function()? onConnectionFailed;

  final List<RTCIceCandidate> _remoteCandidateQueue = [];

  /// Bound on the queue, so a long series of failed attempts cannot grow it
  /// without limit.
  static const int _maxRemoteCandidates = 128;

  bool _isRemoteDescriptionSet = false;

  /// Data channel frames larger than this are split into chunks. Media
  /// messages (photos and voice notes) can be much larger than the safe SCTP
  /// message size on some Android devices.
  static const int _maxChunkChars = 12000;

  // Handshake id for this connection, see SignalingService.
  String? handshakeId;

  /// Partial incoming chunked messages, keyed by transfer id.
  final Map<String, List<String?>> _chunkAssemblies = <String, List<String?>>{};

  int _chunkCounter = 0;

  /// The initialization currently running, if any.
  Future<void>? _initializing;

  Future<void> initialize() {
    final inFlight = _initializing;

    if (inFlight != null) {
      return inFlight;
    }

    final future = _initializeOnce();

    _initializing = future;

    return future.whenComplete(() {
      if (identical(_initializing, future)) {
        _initializing = null;
      }
    });
  }

  Future<void> _initializeOnce() async {
    // Candidates for the offer that is about to be applied can arrive before
    // this connection exists. dispose() clears the queue, so carry them over
    // instead of throwing them away.
    final List<RTCIceCandidate> pendingCandidates =
        List<RTCIceCandidate>.of(_remoteCandidateQueue);

    if (peerConnection != null) {
      await dispose();
    }

    for (final candidate in pendingCandidates) {
      _enqueueRemoteCandidate(candidate);
    }

    _isRemoteDescriptionSet = false;

    final List<Map<String, dynamic>> servers = await resolveIceServers();

    debugPrint(
      "=== ICE CONFIG: ${servers.length} server group(s) ===",
    );

    peerConnection = await createPeerConnection({
      "iceServers": servers,
      "iceTransportPolicy": "all",
      "bundlePolicy": "balanced",
      "rtcpMuxPolicy": "require",
      "sdpSemantics": "unified-plan",
    });

    peerConnection!.onIceConnectionState = (state) {
      debugPrint(
        "=== ICE Connection State: $state ===",
      );

      if (state ==
          RTCIceConnectionState.RTCIceConnectionStateFailed) {
        debugPrint(
          "=== P2P CONNECTION FAILED ===",
        );

        onConnectionFailed?.call();
      }
    };

    peerConnection!.onSignalingState = (state) {
      debugPrint(
        "=== Signaling State: $state ===",
      );
    };

    peerConnection!.onConnectionState = (state) {
      debugPrint(
        "=== Peer Connection State: $state ===",
      );

      if (state ==
          RTCPeerConnectionState.RTCPeerConnectionStateFailed) {
        debugPrint(
          "=== PEER CONNECTION FAILED ===",
        );

        onConnectionFailed?.call();
      }
    };

    peerConnection!.onIceGatheringState = (state) {
      debugPrint(
        "=== ICE Gathering State: $state ===",
      );
    };

    peerConnection!.onIceCandidate = (candidate) {
      if (candidate.candidate != null &&
          candidate.candidate!.isNotEmpty) {
        onIceCandidate?.call(candidate);
      }
    };

    peerConnection!.onDataChannel = (channel) {
      debugPrint(
        "=== Received Remote DataChannel ===",
      );

      dataChannel = channel;
      _bindDataChannelListeners();
    };
  }

  void _bindDataChannelListeners() {
    final channel = dataChannel;
    if (channel == null) return;

    channel.onDataChannelState = (state) {
      debugPrint(
        "=== DataChannel State: $state ===",
      );

      onDataChannelState?.call(state);
    };

    channel.onMessage = (message) {
      debugPrint(
        "=== Received P2P Message ===",
      );

      _handleIncomingFrame(message.text);
    };
  }

  void _handleIncomingFrame(String frame) {
    if (!frame.startsWith("C1|")) {
      onMessage?.call(frame);
      return;
    }

    try {
      final parts = frame.split("|");

      if (parts.length < 5) return;

      final id = parts[1];
      final index = int.tryParse(parts[2]);
      final total = int.tryParse(parts[3]);

      if (index == null || total == null || total <= 0) return;

      // The chunk data itself can contain no '|' because it is base64.
      final data = parts.sublist(4).join("|");

      final assembly = _chunkAssemblies.putIfAbsent(
        id,
        () => List<String?>.filled(total, null),
      );

      if (assembly.length != total || index < 0 || index >= total) return;

      assembly[index] = data;

      if (assembly.any((element) => element == null)) {
        return;
      }

      _chunkAssemblies.remove(id);

      final joined = assembly.join();
      final bytes = base64Decode(joined);
      onMessage?.call(utf8.decode(bytes));
    } catch (e) {
      debugPrint("=== P2P chunk receive failed: $e ===");
    }
  }

  Future<RTCSessionDescription> createOffer() async {
    if (peerConnection == null) {
      await initialize();
    }

    final init = RTCDataChannelInit()..ordered = true;

    dataChannel = await peerConnection!.createDataChannel(
      "crypt",
      init,
    );

    _bindDataChannelListeners();

    final offer = await peerConnection!.createOffer();

    await peerConnection!.setLocalDescription(
      offer,
    );

    debugPrint(
      "=== Local Offer Created ===",
    );

    return offer;
  }

  Future<void> setRemoteOffer(
    RTCSessionDescription offer,
  ) async {
    if (peerConnection == null) {
      await initialize();
    }

    await peerConnection!.setRemoteDescription(
      offer,
    );

    _isRemoteDescriptionSet = true;

    await _drainCandidateQueue();

    debugPrint(
      "=== Remote Offer Set ===",
    );
  }

  Future<RTCSessionDescription> createAnswer() async {
    if (peerConnection == null) {
      throw Exception(
        "PeerConnection is null during createAnswer",
      );
    }

    final answer = await peerConnection!.createAnswer();

    await peerConnection!.setLocalDescription(
      answer,
    );

    debugPrint(
      "=== Local Answer Created ===",
    );

    return answer;
  }

  Future<void> setRemoteAnswer(
    RTCSessionDescription answer,
  ) async {
    if (peerConnection == null) return;

    await peerConnection!.setRemoteDescription(
      answer,
    );

    _isRemoteDescriptionSet = true;

    await _drainCandidateQueue();

    debugPrint(
      "=== Remote Answer Set ===",
    );
  }

  Future<void> addCandidate(
    RTCIceCandidate candidate,
  ) async {
    if (peerConnection == null) {
      debugPrint(
        "=== Queuing Remote ICE Candidate (no connection yet) ===",
      );

      _enqueueRemoteCandidate(candidate);
      return;
    }

    if (!_isRemoteDescriptionSet) {
      debugPrint(
        "=== Queuing Remote ICE Candidate ===",
      );

      _enqueueRemoteCandidate(candidate);
      return;
    }

    try {
      await peerConnection!.addCandidate(
        candidate,
      );

      debugPrint(
        "=== Remote ICE Candidate Added ===",
      );
    } catch (e) {
      debugPrint(
        "=== Error Adding ICE Candidate: $e ===",
      );
    }
  }

  void _enqueueRemoteCandidate(RTCIceCandidate candidate) {
    if (_remoteCandidateQueue.length >= _maxRemoteCandidates) {
      _remoteCandidateQueue.removeAt(0);
    }

    _remoteCandidateQueue.add(candidate);
  }

  Future<void> _drainCandidateQueue() async {
    if (peerConnection == null) return;

    for (final candidate in List<RTCIceCandidate>.from(
      _remoteCandidateQueue,
    )) {
      try {
        await peerConnection!.addCandidate(
          candidate,
        );
      } catch (e) {
        debugPrint(
          "=== Error Draining ICE Candidate: $e ===",
        );
      }
    }

    _remoteCandidateQueue.clear();
  }

  bool get isDataChannelOpen {
    return dataChannel?.state ==
        RTCDataChannelState.RTCDataChannelOpen;
  }

  Future<void> sendMessage(String text) async {
    final channel = dataChannel;

    if (channel == null) {
      debugPrint(
        "=== P2P SEND FAILED: DataChannel is null ===",
      );
      return;
    }

    if (channel.state !=
        RTCDataChannelState.RTCDataChannelOpen) {
      debugPrint(
        "=== P2P SEND FAILED: Channel not open ===",
      );
      return;
    }

    if (text.length <= _maxChunkChars) {
      await channel.send(
        RTCDataChannelMessage(text),
      );
    } else {
      final encoded = base64Encode(utf8.encode(text));

      final total = (encoded.length / _maxChunkChars).ceil();
      final id = "${DateTime.now().microsecondsSinceEpoch}_${_chunkCounter++}";

      for (int i = 0; i < total; i++) {
        final start = i * _maxChunkChars;
        final end = (start + _maxChunkChars).clamp(0, encoded.length);

        await channel.send(
          RTCDataChannelMessage(
            "C1|$id|$i|$total|${encoded.substring(start, end)}",
          ),
        );
      }
    }

    debugPrint(
      "=== P2P MESSAGE SENT ===",
    );
  }

  Future<void> dispose() async {
    try {
      await dataChannel?.close();
      await peerConnection?.close();
    } catch (e) {
      debugPrint(
        "=== WebRTC Dispose Error: $e ===",
      );
    } finally {
      dataChannel = null;
      peerConnection = null;

      _remoteCandidateQueue.clear();
      _chunkAssemblies.clear();
      _isRemoteDescriptionSet = false;
    }
  }
}
