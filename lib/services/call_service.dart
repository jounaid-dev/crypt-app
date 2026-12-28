import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:uuid/uuid.dart';

import 'account_service.dart';
import 'signaling_service.dart';
import 'webrtc_service.dart';

enum CallPhase { idle, incoming, outgoing, connecting, connected }

/// Handles incoming and outgoing voice/video calls over WebRTC.
///
/// Signaling uses the same server and the same offer/answer/candidate frames
/// as the chat handshake. Call frames carry kind=call and a callId so the chat
/// page ignores them and two callers cannot collide with a chat negotiation.
///
/// Media uses DTLS-SRTP, which WebRTC enables automatically, so every call is
/// encrypted end to end. A TURN relay is only needed when the two devices
/// cannot reach each other directly.
class CallService extends ChangeNotifier {
  CallService._();

  static final CallService instance = CallService._();

  final SignalingService _signaling = SignalingService.instance;
  final AccountService _accountService = AccountService();
  final Uuid _uuid = const Uuid();

  CallPhase phase = CallPhase.idle;
  String? peerUsername;
  String? callId;
  bool isVideo = false;
  bool isMuted = false;
  bool isVideoEnabled = true;
  String? errorMessage;
  DateTime? connectedAt;

  final RTCVideoRenderer localRenderer = RTCVideoRenderer();
  final RTCVideoRenderer remoteRenderer = RTCVideoRenderer();

  bool _renderersInitialized = false;

  RTCPeerConnection? _peerConnection;
  MediaStream? _localStream;
  RTCSessionDescription? _pendingOffer;
  final List<RTCIceCandidate> _pendingCandidates = <RTCIceCandidate>[];

  StreamSubscription<dynamic>? _signalSubscription;
  bool _ending = false;

  Timer? _ringTimer;

  /// How long an outgoing call rings, or an incoming call waits, before the
  /// call is ended automatically.
  static const Duration ringTimeout = Duration(seconds: 45);

  /// Why the last call ended, shown once after the call page closes.
  /// Values: 'no_answer' or 'declined'. Cleared when the next call starts.
  String? endReason;

  bool get isActive => phase != CallPhase.idle;

  Future<void> ensureListening() async {
    if (_signalSubscription != null) return;

    try {
      _signalSubscription = _signaling.stream.listen(
        _handleSignal,
        onError: (_) {
          _signalSubscription = null;
        },
        onDone: () {
          _signalSubscription = null;
        },
      );
    } catch (_) {
      // Signaling has not connected yet. The caller calls this again after
      // connect() finishes.
      _signalSubscription = null;
    }
  }

  Future<void> _initRenderers() async {
    if (_renderersInitialized) return;

    await localRenderer.initialize();
    await remoteRenderer.initialize();
    _renderersInitialized = true;
  }

  Future<void> startCall({
    required String username,
    required bool video,
  }) async {
    if (phase != CallPhase.idle) {
      throw StateError('A call is already active.');
    }

    peerUsername = username;
    callId = _uuid.v4();
    isVideo = video;
    isVideoEnabled = video;
    isMuted = false;
    errorMessage = null;
    connectedAt = null;
    endReason = null;

    phase = CallPhase.outgoing;
    notifyListeners();

    try {
      await ensureListening();

      if (!_signaling.isConnected) {
        final me = await _accountService.getUsername();
        if (me != null && me.isNotEmpty) {
          await _signaling.connect(me);
        }
      }

      await _initRenderers();
      await _openLocalMedia();
      await _createPeerConnection();

      final offer = await _peerConnection!.createOffer();

      await _peerConnection!.setLocalDescription(offer);

      _signaling.sendCallOffer(
        target: username,
        offer: offer,
        callId: callId!,
        video: video,
      );

      _startRingTimer('cancel');

      phase = CallPhase.connecting;
      notifyListeners();
    } catch (e) {
      errorMessage = _friendlyError(e);
      await _cleanup(stopRemoteControl: true);
    }
  }

  Future<void> accept() async {
    if (phase != CallPhase.incoming ||
        peerUsername == null ||
        callId == null ||
        _pendingOffer == null) {
      return;
    }

    phase = CallPhase.connecting;
    errorMessage = null;
    connectedAt = null;
    notifyListeners();

    try {
      await _initRenderers();
      await _openLocalMedia();
      await _createPeerConnection();

      await _peerConnection!.setRemoteDescription(_pendingOffer!);

      for (final candidate in _pendingCandidates) {
        try {
          await _peerConnection!.addCandidate(candidate);
        } catch (_) {}
      }
      _pendingCandidates.clear();

      final answer = await _peerConnection!.createAnswer();

      await _peerConnection!.setLocalDescription(answer);

      _signaling.sendCallAnswer(
        target: peerUsername!,
        answer: answer,
        callId: callId!,
      );
    } catch (e) {
      errorMessage = _friendlyError(e);
      await _cleanup(stopRemoteControl: true);
    }
  }

  Future<void> reject() async {
    if (peerUsername != null && callId != null) {
      _signaling.sendCallControl(
        target: peerUsername!,
        callId: callId!,
        action: 'reject',
      );
    }

    await _cleanup();
  }

  Future<void> end() async {
    if (peerUsername != null && callId != null) {
      _signaling.sendCallControl(
        target: peerUsername!,
        callId: callId!,
        action: 'end',
      );
    }

    await _cleanup();
  }

  Future<void> hangUp() async {
    if (peerUsername != null && callId != null) {
      _signaling.sendCallControl(
        target: peerUsername!,
        callId: callId!,
        action: phase == CallPhase.outgoing ? 'cancel' : 'end',
      );
    }

    await _cleanup();
  }

  void toggleMute() {
    isMuted = !isMuted;

    final stream = _localStream;
    if (stream != null) {
      for (final track in stream.getAudioTracks()) {
        track.enabled = !isMuted;
      }
    }

    notifyListeners();
  }

  void toggleVideo() {
    if (!isVideo) return;

    isVideoEnabled = !isVideoEnabled;

    final stream = _localStream;
    if (stream != null) {
      for (final track in stream.getVideoTracks()) {
        track.enabled = isVideoEnabled;
      }
    }

    notifyListeners();
  }

  Future<void> _openLocalMedia() async {
    await _initRenderers();

    final constraints = <String, dynamic>{
      'audio': true,
      'video': isVideo
          ? {
              'facingMode': 'user',
              'width': {'ideal': 640},
              'height': {'ideal': 480},
              'frameRate': {'ideal': 24},
            }
          : false,
    };

    _localStream = await navigator.mediaDevices.getUserMedia(constraints);
    localRenderer.srcObject = _localStream;
  }

  Future<void> _createPeerConnection() async {
    final List<Map<String, dynamic>> iceServers =
        await WebRTCService.resolveIceServers();

    _peerConnection = await createPeerConnection({
      'iceServers': iceServers,
      'iceTransportPolicy': 'all',
      'bundlePolicy': 'balanced',
      'rtcpMuxPolicy': 'require',
      'sdpSemantics': 'unified-plan',
    });

    final pc = _peerConnection!;

    pc.onIceCandidate = (candidate) {
      if (candidate.candidate == null ||
          candidate.candidate!.isEmpty ||
          peerUsername == null ||
          callId == null) {
        return;
      }

      _signaling.sendCallCandidate(
        target: peerUsername!,
        candidate: candidate,
        callId: callId!,
      );
    };

    pc.onTrack = (event) {
      if (event.streams.isNotEmpty) {
        remoteRenderer.srcObject = event.streams.first;
        notifyListeners();
      }
    };

    pc.onIceConnectionState = (state) {
      if (state == RTCIceConnectionState.RTCIceConnectionStateConnected ||
          state == RTCIceConnectionState.RTCIceConnectionStateCompleted) {
        _markConnected();
      } else if (state ==
              RTCIceConnectionState.RTCIceConnectionStateFailed ||
          state == RTCIceConnectionState.RTCIceConnectionStateClosed) {
        if (isActive && !_ending) {
          unawaited(_remoteEnded());
        }
      }
    };

    pc.onConnectionState = (state) {
      if (state == RTCPeerConnectionState.RTCPeerConnectionStateConnected) {
        _markConnected();
      } else if (state == RTCPeerConnectionState.RTCPeerConnectionStateFailed ||
          state == RTCPeerConnectionState.RTCPeerConnectionStateClosed) {
        if (isActive && !_ending) {
          unawaited(_remoteEnded());
        }
      }
    };

    final stream = _localStream;
    if (stream != null) {
      for (final track in stream.getTracks()) {
        try {
          await pc.addTrack(track, stream);
        } catch (e) {
          debugPrint('[Call] addTrack failed: $e');
        }
      }
    }
  }

  void _markConnected() {
    if (phase == CallPhase.connected) return;

    _ringTimer?.cancel();
    _ringTimer = null;

    phase = CallPhase.connected;
    connectedAt ??= DateTime.now();
    notifyListeners();
  }

  Future<void> _handleSignal(dynamic event) async {
    try {
      if (event is! Map) return;

      final data = Map<String, dynamic>.from(event);

      final type = data['type']?.toString();
      final sender = data['sender']?.toString();
      final rawPayload = data['payload'];

      if (sender == null || rawPayload is! Map) return;

      final payload = Map<String, dynamic>.from(rawPayload);

      if (payload['kind']?.toString() != 'call') return;

      final incomingCallId = payload['callId']?.toString();
      final action = payload['action']?.toString() ?? '';

      if (incomingCallId == null || incomingCallId.isEmpty) return;

      // Call control for a call that is not the current one.
      if (phase != CallPhase.idle) {
        if (incomingCallId != callId) {
          if (action == 'invite') {
            _signaling.sendCallControl(
              target: sender,
              callId: incomingCallId,
              action: 'reject',
            );
          }
          return;
        }
      }

      if (type == 'offer') {
        if (action == 'invite') {
          if (phase != CallPhase.idle) return;

          final sdp = payload['sdp']?.toString() ?? '';
          final offerType = payload['type']?.toString() ?? 'offer';

          if (sdp.isEmpty) return;

          peerUsername = sender;
          callId = incomingCallId;
          isVideo = payload['video'] == true;
          isVideoEnabled = isVideo;
          isMuted = false;
          errorMessage = null;
          connectedAt = null;
          _pendingOffer = RTCSessionDescription(sdp, offerType);
          _pendingCandidates.clear();
          phase = CallPhase.incoming;

          _startRingTimer('cancel');

          await ensureListening();
          notifyListeners();
          return;
        }

        if (action == 'end' || action == 'cancel' || action == 'reject') {
          if (incomingCallId == callId) {
            await _remoteEnded(action);
          }
          return;
        }
      }

      if (type == 'answer' && action == 'answer') {
        final sdp = payload['sdp']?.toString() ?? '';
        final answerType = payload['type']?.toString() ?? 'answer';

        if (sdp.isEmpty || _peerConnection == null) return;

        await _peerConnection!.setRemoteDescription(
          RTCSessionDescription(sdp, answerType),
        );

        for (final candidate in _pendingCandidates) {
          try {
            await _peerConnection!.addCandidate(candidate);
          } catch (_) {}
        }
        _pendingCandidates.clear();

        if (phase == CallPhase.outgoing) {
          phase = CallPhase.connecting;
          notifyListeners();
        }
        return;
      }

      if (type == 'candidate' && action == 'candidate') {
        final candidate = payload['candidate']?.toString();

        if (candidate == null || candidate.isEmpty) return;

        final ice = RTCIceCandidate(
          candidate,
          payload['sdpMid']?.toString(),
          payload['sdpMLineIndex'] is int
              ? payload['sdpMLineIndex'] as int
              : int.tryParse(payload['sdpMLineIndex']?.toString() ?? ''),
        );

        if (_peerConnection == null) {
          _pendingCandidates.add(ice);
        } else {
          try {
            await _peerConnection!.addCandidate(ice);
          } catch (_) {}
        }
      }
    } catch (e) {
      debugPrint('[Call] Signal error: $e');
    }
  }

  Future<void> _remoteEnded([String? action]) async {
    if (phase == CallPhase.outgoing) {
      if (action == 'reject') {
        endReason = 'declined';
      } else if (action == 'cancel') {
        endReason = 'no_answer';
      }
    }

    await _cleanup();
  }

  /// Ends a call that was never answered, and tells the other side.
  void _startRingTimer(String timeoutAction) {
    _ringTimer?.cancel();

    _ringTimer = Timer(ringTimeout, () {
      _ringTimer = null;

      if (phase == CallPhase.connected || phase == CallPhase.idle) return;

      final peer = peerUsername;
      final id = callId;

      if (peer != null && id != null) {
        _signaling.sendCallControl(
          target: peer,
          callId: id,
          action: timeoutAction,
        );
      }

      if (phase == CallPhase.outgoing) {
        endReason = 'no_answer';
      }

      unawaited(_cleanup());
    });
  }

  void clearEndReason() {
    endReason = null;
  }

  Future<void> _cleanup({bool stopRemoteControl = false}) async {
    _ringTimer?.cancel();
    _ringTimer = null;

    if (_ending) return;
    _ending = true;

    try {
      try {
        await _peerConnection?.close();
      } catch (_) {}

      _peerConnection = null;

      final stream = _localStream;
      if (stream != null) {
        for (final track in stream.getTracks()) {
          try {
            await track.stop();
          } catch (_) {}
        }
        try {
          await stream.dispose();
        } catch (_) {}
      }
      _localStream = null;

      try {
        localRenderer.srcObject = null;
        remoteRenderer.srcObject = null;
      } catch (_) {}

      _pendingOffer = null;
      _pendingCandidates.clear();

      phase = CallPhase.idle;
      peerUsername = null;
      callId = null;
      isVideo = false;
      isMuted = false;
      isVideoEnabled = true;
      connectedAt = null;

      notifyListeners();
    } finally {
      _ending = false;
    }
  }

  String _friendlyError(Object error) {
    final text = error.toString().toLowerCase();

    if (text.contains('permission') ||
        text.contains('notallowed') ||
        text.contains('denied')) {
      return 'Microphone or camera permission was refused.';
    }

    return 'Could not start the call.';
  }

  @override
  void dispose() {
    _signalSubscription?.cancel();
    super.dispose();
  }
}
