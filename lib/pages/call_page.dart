import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';

import '../services/call_service.dart';

class CallPage extends StatefulWidget {
  final String peerUsername;
  final bool isVideo;

  const CallPage({
    super.key,
    required this.peerUsername,
    required this.isVideo,
  });

  @override
  State<CallPage> createState() => _CallPageState();
}

class _CallPageState extends State<CallPage> {
  final CallService _call = CallService.instance;

  Timer? _tickTimer;
  bool _popped = false;

  @override
  void initState() {
    super.initState();
    _call.addListener(_onCallChanged);
    _tickTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _tickTimer?.cancel();
    _call.removeListener(_onCallChanged);
    super.dispose();
  }

  void _onCallChanged() {
    if (!mounted) return;

    if (_call.phase == CallPhase.idle && !_popped) {
      _popped = true;
      Navigator.of(context).maybePop();
      return;
    }

    setState(() {});
  }

  String _statusText() {
    switch (_call.phase) {
      case CallPhase.idle:
        return '';
      case CallPhase.incoming:
        return 'Incoming ${widget.isVideo ? 'video' : 'voice'} call';
      case CallPhase.outgoing:
        return 'Calling...';
      case CallPhase.connecting:
        return 'Connecting...';
      case CallPhase.connected:
        return widget.isVideo ? 'Video call' : 'Voice call';
    }
  }

  String _durationText() {
    final start = _call.connectedAt;
    if (start == null) return '';

    final duration = DateTime.now().difference(start);
    final minutes = duration.inMinutes.toString().padLeft(2, '0');
    final seconds = (duration.inSeconds % 60).toString().padLeft(2, '0');

    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    final connected = _call.phase == CallPhase.connected;
    final showRemoteVideo = widget.isVideo && _call.isVideo;

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Stack(
          children: [
            Positioned.fill(
              child: showRemoteVideo
                  ? RTCVideoView(
                      _call.remoteRenderer,
                      objectFit: RTCVideoViewObjectFit.RTCVideoViewObjectFitCover,
                    )
                  : Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Color(0xFF141B2D), Color(0xFF05070D)],
                        ),
                      ),
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CircleAvatar(
                              radius: 56,
                              backgroundColor: Colors.blueAccent.withValues(
                                alpha: 0.25,
                              ),
                              child: Text(
                                widget.peerUsername.isEmpty
                                    ? '?'
                                    : widget.peerUsername[0].toUpperCase(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 42,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(height: 18),
                            Text(
                              widget.peerUsername,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              connected
                                  ? _durationText()
                                  : (_call.errorMessage ?? _statusText()),
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
            ),

            if (connected && showRemoteVideo)
              Positioned(
                top: 16,
                left: 0,
                right: 0,
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black54,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          widget.peerUsername,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          _durationText(),
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

            if (showRemoteVideo && _call.isVideoEnabled)
              Positioned(
                top: 16,
                right: 16,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: SizedBox(
                    width: 104,
                    height: 148,
                    child: RTCVideoView(
                      _call.localRenderer,
                      mirror: true,
                      objectFit:
                          RTCVideoViewObjectFit.RTCVideoViewObjectFitCover,
                    ),
                  ),
                ),
              ),

            Positioned(
              left: 0,
              right: 0,
              bottom: 28,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _CallButton(
                    icon: _call.isMuted ? Icons.mic_off : Icons.mic,
                    label: _call.isMuted ? 'Unmute' : 'Mute',
                    onTap: _call.toggleMute,
                  ),
                  if (widget.isVideo) ...[
                    const SizedBox(width: 20),
                    _CallButton(
                      icon: _call.isVideoEnabled
                          ? Icons.videocam
                          : Icons.videocam_off,
                      label: _call.isVideoEnabled ? 'Camera' : 'Camera off',
                      onTap: _call.toggleVideo,
                    ),
                  ],
                  const SizedBox(width: 20),
                  _CallButton(
                    icon: Icons.call_end,
                    label: 'End',
                    background: Colors.red,
                    onTap: () async {
                      await _call.hangUp();
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CallButton extends StatelessWidget {
  const _CallButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.background,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color? background;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Material(
          color: background ?? Colors.white24,
          shape: const CircleBorder(),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Icon(icon, color: Colors.white, size: 26),
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 12),
        ),
      ],
    );
  }
}
