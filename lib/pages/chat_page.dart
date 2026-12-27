import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:crypt_messenger/l10n/app_localizations.dart';
import 'package:uuid/uuid.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart' hide MessageType;
import 'package:cryptography/cryptography.dart';

import 'package:crypt_messenger/services/encryption_service.dart';
import '../services/signaling_service.dart';
import '../services/account_service.dart';
import '../models/conversation.dart';
import '../models/message.dart';
import '../services/message_service.dart';
import '../services/webrtc_service.dart';
import '../services/session_service.dart';
import '../services/key_exchange_service.dart';
import '../services/signature_service.dart';
import '../main.dart';

class ChatPage extends StatefulWidget {
  final Conversation conversation;

  const ChatPage({super.key, required this.conversation});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final MessageService _messageService = MessageService();

  final TextEditingController _messageController = TextEditingController();

  final ScrollController _scrollController = ScrollController();

  final Uuid _uuid = const Uuid();

  final SignalingService _signaling = SignalingService.instance;

  final AccountService _accountService = AccountService();

  final WebRTCService _webrtc = WebRTCService.instance;

  final KeyExchangeService _keyExchangeService = KeyExchangeService();

  final EncryptionService _encryptionService = EncryptionService();

  final SignatureService _signatureService = SignatureService();

  RTCDataChannelState _channelState = RTCDataChannelState.RTCDataChannelClosed;

  bool get _isP2PActive =>
      _channelState == RTCDataChannelState.RTCDataChannelOpen;

  /// The device with the greater username offers, the other one answers.
  ///
  /// Both sides compute this the same way, so they never offer at the same
  /// time and there is no glare to resolve.
  bool get _isOfferer =>
      (_currentUsername ?? "").compareTo(widget.conversation.username) > 0;

  /// The handshake steps this device has reached, with their detail.
  ///
  /// They are shown in the chat itself, so the connection can be followed on
  /// the phone without a logcat. 1 identity and socket, 2 peer connection,
  /// 3 offer, 4 answer, 5 candidate, 6 data channel, 7 failure.
  final Map<int, String> _traceDetails = {};

  /// Highest handshake step reached in the current attempt (1..6).
  int _highestStep = 0;

  /// One numbered line per handshake step.
  ///
  /// The same numbered line also appears in the chat header, so the user can
  /// see how far the direct connection got and where it stopped.
  void _trace(String step, String detail) {
    debugPrint("[P2P $step] $detail");

    final number = int.tryParse(step);

    if (number == null || !mounted || _disposed) return;

    setState(() {
      _traceDetails[number] = detail;

      if (number <= 6 && number > _highestStep) {
        _highestStep = number;
      }
    });
  }

  StreamSubscription? _signalingSubscription;

  String? _currentUsername;

  SecretKey? _cachedSharedKey;
  Future<SecretKey>? _sharedKeyDerivation;

  // ============================================================
  // MESSAGE STATE
  // ============================================================

  List<Message> _messages = [];

  final Map<String, String> _decryptedTexts = {};

  final Set<String> _decryptingMessageIds = {};

  // Message IDs whose ciphertext could not be decrypted.
  //
  // Without this the bubble had no way to tell "still decrypting" apart from
  // "decryption failed", so a failed message kept a spinner forever and
  // looked like infinite loading. A failed message now shows an explicit
  // "unable to decrypt" state instead.
  final Set<String> _failedDecryptions = {};

  /*
   * Messages that have been sent but have NOT yet received
   * a verified delivery ACK.
   *
   * They are persisted locally as pending so they survive
   * connection loss or app restart.
   */
  final Map<String, Message> _pendingMessages = {};

  bool _isLoading = true;

  // Whether the user has scrolled away from the newest message.
  //
  // While true we show a "jump to latest" button so a long conversation
  // stays easy to catch up with, instead of forcing the user to scroll
  // manually back to the bottom.
  bool _showScrollToBottom = false;

  bool _connectionFailed = false;

  Timer? _connectionTimeoutTimer;

  /// Retries the P2P handshake for as long as this chat is open.
  Timer? _autoReconnectTimer;

  /// The offer this device sent and is still waiting on.
  ///
  /// It is re-sent every few seconds instead of being thrown away, so the
  /// other device can still answer it once it opens the chat.
  RTCSessionDescription? _pendingOffer;

  /// Whether an answer for [_pendingOffer] has been applied.
  bool _remoteAnswerApplied = false;

  /// The offer SDP this device answered, with the answer it produced.
  ///
  /// A re-sent offer is identical, so it is answered from this cache instead
  /// of rebuilding the peer connection and losing the candidates that were
  /// already exchanged.
  String? _answeredOfferSdp;
  RTCSessionDescription? _cachedAnswer;

  /// The SDP of the answer applied to the current connection.
  String? _appliedAnswerSdp;

  /// Identifies the current handshake attempt.
  ///
  /// Frames belonging to an attempt that was already replaced must not touch
  /// the current connection: a stale answer failed on a peer connection that
  /// had moved on, and a stale candidate went to a connection that no longer
  /// existed.
  String _handshakeId = const Uuid().v4();

  /// Rebuilds the handshake after a real ICE failure or a timeout.
  Timer? _rebuildTimer;

  /*
   * Periodic outbox retry timer.
   *
   * Pending messages remain pending until a valid signed ACK
   * is received and successfully persisted.
   */
  Timer? _pendingRetryTimer;

  bool _isPendingRetryRunning = false;

  bool _isConnectionAttemptRunning = false;
  bool _hasConnectedOnce = false;

  static const int _pageSize = 20;

  int _loadedMessageCount = 0;

  bool _isLoadingOlderMessages = false;

  bool _hasMoreMessages = true;

  static const int _initialBatchSize = 20;

  static const Duration _pendingRetryInterval = Duration(seconds: 5);

  /// How long the offering device waits for a data channel before rebuilding.
  static const Duration _connectionTimeout = Duration(seconds: 15);

  /// The answering device only waits for an offer that the other side has to
  /// produce, so it must not tear its own connection down on the offerer's
  /// clock: doing that threw away a negotiation that was about to complete.
  static const Duration _answererConnectionTimeout = Duration(seconds: 45);

  bool _disposed = false;

  // ============================================================
  // INIT
  // ============================================================

  @override
  void initState() {
    super.initState();

    _scrollController.addListener(_handleScroll);

    _loadMessages();
    _connect();
    _startAutoReconnect();
  }

  // ============================================================
  // LOCAL MESSAGES
  // ============================================================

  Future<void> _loadMessages() async {
    try {
      final allMessages = await _messageService.getMessages(
        widget.conversation.id,
      );

      final messages = allMessages.reversed.take(_pageSize).toList();

      /*
       * Restore the OUTBOX from ALL locally stored messages.
       *
       * The UI only loads 20 messages initially, but pending
       * messages can be much older than those 20.
       */
      final pendingMessages = allMessages
          .where(
            (message) =>
                message.outgoing && message.status == MessageStatus.pending,
          )
          .toList();

      if (!mounted || _disposed) return;

      _pendingMessages.clear();

      for (final message in pendingMessages) {
        _pendingMessages[message.id] = message;
      }

      /*
       * Newest -> oldest.
       */
      messages.sort((a, b) => b.timestamp.compareTo(a.timestamp));

      setState(() {
        _messages = messages;
        _loadedMessageCount = messages.length;
        _hasMoreMessages = messages.length == _pageSize;
        _isLoading = false;
      });

      if (messages.isEmpty) {
        return;
      }

      // --------------------------------------------------------
      // INITIAL 20
      // --------------------------------------------------------

      final initialCount = messages.length < _initialBatchSize
          ? messages.length
          : _initialBatchSize;

      final firstBatch = messages.take(initialCount).toList();

      await _decryptInitialBatch(firstBatch);

      if (!mounted || _disposed) return;

      // --------------------------------------------------------
      // BACKGROUND
      // --------------------------------------------------------

      _startBackgroundDecryption(messages.skip(initialCount).toList());
    } catch (e, stack) {
      debugPrint("[Messages] Loading failed: $e\n$stack");

      if (!mounted || _disposed) return;

      setState(() {
        _isLoading = false;
      });
    }
  }

  // ============================================================
  // INITIAL DECRYPTION
  // ============================================================

  Future<void> _decryptInitialBatch(List<Message> messages) async {
    if (messages.isEmpty) return;

    debugPrint(
      "[Messages] Decrypting first "
      "${messages.length} messages...",
    );

    try {
      final sharedKey = await _getOrDeriveSharedKey();

      final results = await Future.wait(
        messages.map((message) => _decryptWithKey(message, sharedKey)),
      );

      if (!mounted || _disposed) return;

      for (int i = 0; i < messages.length; i++) {
        final text = results[i];

        if (text != null) {
          _decryptedTexts[messages[i].id] = text;
          _failedDecryptions.remove(messages[i].id);
        } else {
          // Stop showing a spinner for a message that will never decrypt.
          _failedDecryptions.add(messages[i].id);
        }
      }

      setState(() {});

      debugPrint(
        "[Messages] First "
        "${messages.length} messages decrypted.",
      );
    } catch (e, stack) {
      debugPrint(
        "[Messages] Initial batch decryption failed: "
        "$e\n$stack",
      );

      // The whole batch failed (for example the identity is locked). Mark
      // these messages so the UI shows an error instead of spinning forever.
      for (final message in messages) {
        _failedDecryptions.add(message.id);
      }

      if (mounted && !_disposed) {
        setState(() {});
      }
    }
  }

  // ============================================================
  // BACKGROUND DECRYPTION
  // ============================================================

  void _startBackgroundDecryption(List<Message> remainingMessages) {
    if (remainingMessages.isEmpty || _disposed || !mounted) {
      return;
    }

    unawaited(_decryptRemainingMessages(remainingMessages));
  }

  Future<void> _decryptRemainingMessages(List<Message> messages) async {
    if (messages.isEmpty) {
      return;
    }

    try {
      final sharedKey = await _getOrDeriveSharedKey();

      // Rebuilding the list once per message is what made scrolling a long
      // conversation stutter: every decrypted bubble forced a full rebuild of
      // every other bubble. Decrypt in small batches instead, so the work is
      // the same but the rebuilds are a fraction of the count.
      const int batchSize = 8;

      int decryptedInBatch = 0;

      for (final message in messages) {
        if (_disposed || !mounted) {
          return;
        }

        if (_decryptedTexts.containsKey(message.id)) {
          continue;
        }

        if (_decryptingMessageIds.contains(message.id)) {
          continue;
        }

        _decryptingMessageIds.add(message.id);

        try {
          final text = await _decryptWithKey(message, sharedKey);

          if (text != null && !_disposed && mounted) {
            _decryptedTexts[message.id] = text;
            _failedDecryptions.remove(message.id);

            decryptedInBatch++;
          } else if (!_disposed && mounted) {
            _failedDecryptions.add(message.id);
          }
        } catch (e) {
          debugPrint(
            "[Crypto] Background decryption failed "
            "for ${message.id}: $e",
          );

          // An unexpected throw here used to leave the bubble spinning
          // forever: it was neither decrypted nor marked as failed.
          _failedDecryptions.add(message.id);
        } finally {
          _decryptingMessageIds.remove(message.id);
        }

        if (decryptedInBatch >= batchSize) {
          decryptedInBatch = 0;

          if (!_disposed && mounted) {
            setState(() {});
          }

          // Yield the frame so scrolling and incoming packets stay responsive
          // while the rest of the history is decrypted.
          await Future<void>.delayed(Duration.zero);
        }
      }

      if (!_disposed && mounted) {
        setState(() {});
      }

      debugPrint("[Messages] Background decryption finished.");
    } catch (e, stack) {
      debugPrint(
        "[Messages] Background decryption error: "
        "$e\n$stack",
      );

      for (final message in messages) {
        _failedDecryptions.add(message.id);
      }

      if (!_disposed && mounted) {
        setState(() {});
      }
    }
  }

  // ============================================================
  // DECRYPT ONE MESSAGE
  // ============================================================

  Future<String?> _decryptWithKey(Message message, SecretKey sharedKey) async {
    try {
      return await _encryptionService.decryptMessage(
        encryptedMessage: message.encryptedText,
        key: sharedKey,
      );
    } catch (e) {
      debugPrint(
        "[Crypto] Failed to decrypt "
        "${message.id}: $e",
      );

      return null;
    }
  }

  // ============================================================
  // SHARED KEY
  // ============================================================

  Future<SecretKey> _getOrDeriveSharedKey() async {
    if (_cachedSharedKey != null) {
      return _cachedSharedKey!;
    }

    final derivationInProgress = _sharedKeyDerivation;
    if (derivationInProgress != null) {
      return derivationInProgress;
    }

    final password = SessionService.instance.password;

    if (password == null) {
      throw Exception("Identity locked.");
    }

    final derivation = _keyExchangeService.deriveSharedKey(
      password: password,
      peerPublicKey: widget.conversation.publicEncryptionKey,
    );

    _sharedKeyDerivation = derivation;

    try {
      final sharedKey = await derivation;
      _cachedSharedKey = sharedKey;
      return sharedKey;
    } finally {
      if (identical(_sharedKeyDerivation, derivation)) {
        _sharedKeyDerivation = null;
      }
    }
  }

  // ============================================================
  // P2P TRANSPORT
  // ============================================================

  Future<bool> _sendPayload(
    Map<String, dynamic> payload, {
    bool showConnectionError = true,
  }) async {
    if (!_isP2PActive) {
      debugPrint("[Transport] P2P channel is not open.");

      if (showConnectionError && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.p2pConnectionNotReady),
          ),
        );
      }

      return false;
    }

    try {
      final encoded = jsonEncode(payload);

      _webrtc.sendMessage(encoded);

      return true;
    } catch (e) {
      debugPrint("[Transport] P2P send failed: $e");

      return false;
    }
  }

  // ============================================================
  // CONNECTION
  // ============================================================

  Future<void> _connect() async {
    if (_isConnectionAttemptRunning || _disposed || !mounted) {
      return;
    }

    _isConnectionAttemptRunning = true;

    await _resetConnectionResources();
    _hasConnectedOnce = false;

    // Every rebuild is a new handshake, and anything still in flight for the
    // previous one has to be recognisable as stale.
    _handshakeId = _uuid.v4();

    // A rebuilt handshake starts over: the panel must not keep showing the
    // progress of the attempt that just failed.
    if (mounted) {
      setState(() {
        _traceDetails.clear();
        _highestStep = 0;
      });
    }

    // The ICE handler is attached before anything starts gathering. Host
    // candidates, the ones that actually matter when both phones are on the
    // same Wi-Fi, are emitted within milliseconds of the offer being created;
    // attaching this after the connection was set up dropped them for good
    // and the two devices never found a route to each other.
    _webrtc.onIceCandidate = (candidate) {
      _signaling.sendCandidate(
        target: widget.conversation.username,
        candidate: candidate,
        handshakeId: _handshakeId,
      );
    };

    if (mounted && !_disposed) {
      // Keep a failure banner that is already showing: the automatic retry
      // must not make it flicker on and off every few seconds.
    }

    try {
      _currentUsername = await _accountService.getUsername();

      if (!mounted || _disposed) return;

      if (_currentUsername == null) {
        // Without an identity there is nothing to signal with. The spinner
        // used to stay up forever because no step ever finished the attempt.
        setState(() {
          _connectionFailed = true;
        });

        return;
      }

      _trace(
        "1",
        "identity=$_currentUsername offerer=$_isOfferer "
            "socket=${_signaling.isConnected}",
      );

      // --------------------------------------------------------
      // SIGNALING SOCKET
      //
      // The handshake does not need the shared key, so it no longer waits
      // for the key derivation to finish first.
      // --------------------------------------------------------

      if (!_signaling.isConnected) {
        await _signaling.connect(_currentUsername!);
      }

      // --------------------------------------------------------
      // LISTEN BEFORE ANYTHING SLOW
      //
      // The listener used to be attached after the WebRTC setup. An offer
      // that arrived while this page was still starting was therefore
      // dropped, and the chat sat on "Connecting to P2P..." until it timed
      // out.
      // --------------------------------------------------------

      await _signalingSubscription?.cancel();
      _signalingSubscription = _signaling.stream.listen((event) async {
        await _handleSignalingEvent(event);
      });

      // --------------------------------------------------------
      // WEBRTC
      //
      // An offer may already have built the connection while the steps above
      // were running; re-initialising here would throw that work away.
      // --------------------------------------------------------

      if (_webrtc.peerConnection == null) {
        await _webrtc.initialize();
      }

      _trace("2", "peer connection ready");

      _webrtc.onConnectionFailed = () {
        debugPrint("=== ChatPage: WebRTC connection failed ===");

        _markConnectionFailed(force: true);
      };

      if (!mounted || _disposed) return;

      // --------------------------------------------------------
      // DATA CHANNEL STATE
      // --------------------------------------------------------

      _webrtc.onDataChannelState = (state) {
        debugPrint("[WebRTC] DataChannel state: $state");

        if (!mounted || _disposed) return;

        setState(() {
          _channelState = state;

          if (state == RTCDataChannelState.RTCDataChannelOpen) {
            _connectionFailed = false;
            _hasConnectedOnce = true;
          }
        });

        if (state == RTCDataChannelState.RTCDataChannelOpen) {
          _connectionTimeoutTimer?.cancel();
          _connectionTimeoutTimer = null;
          _trace("6", "DATA CHANNEL OPEN");

          // ----------------------------------------------------
          // BLACKLIST
          // ----------------------------------------------------

          unawaited(_syncGossipBlacklist());

          // ----------------------------------------------------
          // OUTBOX
          // ----------------------------------------------------

          /*
           * Start the continuous retry timer.
           *
           * It remains active until this ChatPage is disposed.
           * Each cycle only sends when the P2P channel is open.
           */
          _startPendingRetryTimer();

          // Immediately retry instead of waiting 5 seconds.
          unawaited(_retryPendingMessages());
        } else if (_hasConnectedOnce &&
            (state == RTCDataChannelState.RTCDataChannelClosed ||
                state == RTCDataChannelState.RTCDataChannelClosing)) {
          unawaited(_handleConnectionDrop());
        }
      };

      // --------------------------------------------------------
      // RECEIVE P2P
      // --------------------------------------------------------

      _webrtc.onMessage = (packet) async {
        await _handleP2PPacket(packet);
      };

      // --------------------------------------------------------
      // OFFERER SELECTION
      //
      // The offer is no longer delayed: the listener above is already
      // attached, and the automatic retry keeps sending it until the other
      // device has this chat open.
      // --------------------------------------------------------

      _startConnectionTimeout();

      if (_isOfferer) {
        await _sendOffer();
      }
    } catch (e, stack) {
      debugPrint(
        "[ChatPage] Connection error: "
        "$e\n$stack",
      );

      _markConnectionFailed(force: true);
    } finally {
      _isConnectionAttemptRunning = false;
    }
  }

  /// Sends a fresh offer to the other device.
  Future<void> _sendOffer() async {
    if (_disposed || !mounted || _isP2PActive) {
      return;
    }

    final offer = await _webrtc.createOffer();

    if (!mounted || _disposed) return;

    _pendingOffer = offer;
    _remoteAnswerApplied = false;
    _appliedAnswerSdp = null;

    _sendPendingOffer();
  }

  /// Sends the offer that is still waiting for an answer.
  void _sendPendingOffer() {
    final offer = _pendingOffer;

    if (offer == null) return;

    _signaling.sendOffer(
      target: widget.conversation.username,
      offer: offer,
      handshakeId: _handshakeId,
    );

    _trace("3", "offer sent to ${widget.conversation.username}");
  }

  /// Repeats the pending offer without touching the peer connection.
  ///
  /// The offer used to be sent exactly once, and the server drops a frame
  /// addressed to a device whose chat is not open yet. The only retry tore
  /// the connection down, so both devices kept missing each other.
  void _resendPendingOffer() {
    if (_disposed || !mounted || _isP2PActive) return;
    if (!_isOfferer) return;
    if (_remoteAnswerApplied) return;

    _sendPendingOffer();
  }

  /// Keeps retrying the P2P handshake while this chat is open.
  ///
  /// A single offer with one timeout left both devices on "Connecting to
  /// P2P..." whenever the other person opened the chat a moment later, and
  /// the only way out was the Retry button. The retry now runs by itself, so
  /// the chat connects as soon as both devices have it open.
  void _startAutoReconnect() {
    _autoReconnectTimer?.cancel();

    _autoReconnectTimer = Timer.periodic(
      const Duration(seconds: 2),
      (_) {
        if (_disposed || !mounted) return;
        if (_isP2PActive) return;
        if (_isConnectionAttemptRunning) return;

        // Keep the negotiation alive and re-send the offer it is waiting on.
        //
        // This timer used to tear the whole peer connection down every few
        // seconds, so a handshake that was still gathering candidates was
        // thrown away before it could finish, and a device that opened the
        // chat a moment later could never answer the offer that had already
        // been sent. A real failure or the timeout rebuilds below.
        _resendPendingOffer();
      },
    );
  }

  // ============================================================
  // OUTBOX RETRY TIMER
  // ============================================================

  void _startPendingRetryTimer() {
    if (_disposed || !mounted) {
      return;
    }

    if (_pendingRetryTimer?.isActive ?? false) {
      return;
    }

    debugPrint("[Retry] Starting persistent outbox retry timer.");

    _pendingRetryTimer = Timer.periodic(_pendingRetryInterval, (_) {
      if (_disposed || !mounted) {
        return;
      }

      if (!_isP2PActive) {
        return;
      }

      unawaited(_retryPendingMessages());
    });
  }

  // ============================================================
  // RETRY PENDING MESSAGES
  // ============================================================

  Future<void> _retryPendingMessages() async {
    if (_disposed || !mounted || !_isP2PActive) {
      return;
    }

    /*
     * Prevent two retry cycles from running at the same time.
     */
    if (_isPendingRetryRunning) {
      return;
    }

    _isPendingRetryRunning = true;

    try {
      /*
       * Refresh the outbox directly from persistent storage.
       *
       * This guarantees that an old pending message that is
       * outside the UI's loaded 20 messages is still retried.
       */
      final persistedPending = await _messageService.getPendingOutgoingMessages(
        widget.conversation.id,
      );

      if (_disposed || !mounted || !_isP2PActive) {
        return;
      }

      /*
       * Merge persistent pending messages into memory.
       */
      for (final message in persistedPending) {
        _pendingMessages[message.id] = message;
      }

      if (_pendingMessages.isEmpty) {
        debugPrint("[Retry] No pending messages.");
        return;
      }

      debugPrint(
        "[Retry] Retrying "
        "${_pendingMessages.length} pending messages...",
      );

      /*
       * Snapshot the map so ACK handling can safely remove
       * entries while this loop is running.
       */
      final pendingMessages = List<Message>.from(_pendingMessages.values);

      for (final message in pendingMessages) {
        if (_disposed || !mounted || !_isP2PActive) {
          return;
        }

        /*
         * The message may have received an ACK while we were
         * processing another message.
         */
        if (!_pendingMessages.containsKey(message.id)) {
          continue;
        }

        try {
          /*
           * IMPORTANT:
           *
           * These are the ORIGINAL values.
           *
           * We do NOT:
           * - generate a new ID
           * - re-encrypt the plaintext
           * - generate a new timestamp
           * - create a new signature
           *
           * Therefore every retry represents the exact same
           * authenticated message.
           */
          final sent = await _sendPayload({
            "id": message.id,
            "conversationId": message.conversationId,
            "sender": message.sender,
            "receiver": message.receiver,
            "text": message.encryptedText,
            "signature": message.signature,
            "senderSigningPublicKey": message.senderSigningPublicKey,
            "timestamp": message.timestamp.millisecondsSinceEpoch,
          }, showConnectionError: false);

          if (sent) {
            debugPrint(
              "[Retry] ${message.id} resent. "
              "Waiting for ACK...",
            );
          } else {
            debugPrint("[Retry] ${message.id} could not be resent.");
          }
        } catch (e) {
          debugPrint(
            "[Retry] Failed to resend "
            "${message.id}: $e",
          );
        }
      }
    } catch (e, stack) {
      debugPrint(
        "[Retry] Outbox retry error: "
        "$e\n$stack",
      );
    } finally {
      _isPendingRetryRunning = false;
    }
  }

  // ============================================================
  // CONNECTION FAILURE / RETRY
  // ============================================================

  void _startConnectionTimeout() {
    if (_disposed || !mounted) return;

    _connectionTimeoutTimer?.cancel();

    final Duration window = _isOfferer
        ? _connectionTimeout
        : _answererConnectionTimeout;

    debugPrint(
      "=== WebRTC connection timeout started (${window.inSeconds}s) ===",
    );

    _connectionTimeoutTimer = Timer(window, _markConnectionFailed);
  }

  void _markConnectionFailed({bool force = false}) {
    if (_disposed || !mounted || (!force && _isP2PActive)) return;

    _connectionTimeoutTimer?.cancel();
    _connectionTimeoutTimer = null;

    _trace("7", "handshake failed, rebuilding");

    setState(() {
      _connectionFailed = true;
    });

    // Rebuild without waiting for the user to press "Retry". The other
    // device may only have opened the chat after this attempt started, and
    // making them tap a button is not a connection.
    _scheduleRebuild();
  }

  /// Rebuilds the handshake shortly after a failure, without piling retries
  /// on top of each other.
  void _scheduleRebuild() {
    if (_disposed || !mounted || _isP2PActive) return;
    if (_rebuildTimer?.isActive ?? false) return;

    _rebuildTimer = Timer(const Duration(seconds: 2), () {
      _rebuildTimer = null;

      if (_disposed || !mounted || _isP2PActive) return;
      if (_isConnectionAttemptRunning) return;

      unawaited(_connect());
    });
  }

  void _retryConnection() {
    if (_disposed || !mounted) return;

    // A previous attempt can still hold the flag while one of its awaits is
    // stuck, and that made the Retry button do nothing at all. A tap from the
    // user always wins over a half-finished automatic attempt.
    _isConnectionAttemptRunning = false;

    _connectionTimeoutTimer?.cancel();
    _connectionTimeoutTimer = null;

    _rebuildTimer?.cancel();
    _rebuildTimer = null;

    if (_connectionFailed) {
      setState(() {
        _connectionFailed = false;
      });
    }

    unawaited(_connect());
  }

  Future<void> _resetConnectionResources() async {
    _connectionTimeoutTimer?.cancel();
    _connectionTimeoutTimer = null;

    _pendingOffer = null;
    _remoteAnswerApplied = false;
    _answeredOfferSdp = null;
    _cachedAnswer = null;
    _appliedAnswerSdp = null;

    await _signalingSubscription?.cancel();
    _signalingSubscription = null;

    _webrtc.onMessage = null;
    _webrtc.onIceCandidate = null;
    _webrtc.onDataChannelState = null;
    _webrtc.onConnectionFailed = null;

    await _webrtc.dispose();

    if (!mounted || _disposed) return;

    setState(() {
      _channelState = RTCDataChannelState.RTCDataChannelClosed;
    });
  }

  Future<void> _handleConnectionDrop() async {
    if (_disposed || !mounted) return;

    _webrtc.onMessage = null;
    _webrtc.onIceCandidate = null;
    _webrtc.onDataChannelState = null;
    _webrtc.onConnectionFailed = null;

    await _webrtc.dispose();

    _markConnectionFailed(force: true);
  }

  // ============================================================
  // SIGNALING
  // ============================================================

  Future<void> _handleSignalingEvent(dynamic event) async {
    try {
      if (event is! Map) return;

      final data = Map<String, dynamic>.from(event);

      final type = data["type"] as String?;

      if (type == "force_disconnect") {
        await _handleForceDisconnect(data);
        return;
      }

      final sender = data["sender"] as String?;

      if (sender != null && sender != widget.conversation.username) {
        return;
      }

      final payload = _parsePayload(data["payload"]);

      switch (type) {
        case "offer":
          await _handleOffer(payload);
          break;

        case "answer":
          await _handleAnswer(payload);
          break;

        case "candidate":
          await _handleCandidate(payload);
          break;

        case "signal":
          debugPrint("[Security] Ignoring legacy signal message.");
          break;
      }
    } catch (e, stack) {
      debugPrint(
        "[ChatPage] Signaling error: "
        "$e\n$stack",
      );
    }
  }

  /// The server reported this account as banned.
  ///
  /// Shows the reason, then ends the session so the app
  /// returns to the login screen.
  Future<void> _handleForceDisconnect(
    Map<String, dynamic> data,
  ) async {
    final reason = data["reason"]?.toString() ??
        AppLocalizations.of(context)!.accountSuspendedByAdmin;

    if (mounted) {
      await showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          title: Text(
            AppLocalizations.of(context)!.accountSuspended,
          ),
          content: Text(reason),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(AppLocalizations.of(context)!.ok),
            ),
          ],
        ),
      );
    }

    _signaling.disconnect();
    await _accountService.logout();
    SessionService.instance.lock();

    if (!mounted) return;

    CryptApp.restartStartup(context);
  }

  Future<void> _handleOffer(Map<String, dynamic> payload) async {
    final sdp = payload["sdp"] as String?;

    final offerType = payload["type"] as String?;

    if (sdp == null || sdp.isEmpty || offerType == null) {
      return;
    }

    final incomingHandshakeId = payload["sid"]?.toString();

    if (incomingHandshakeId != null &&
        incomingHandshakeId.isNotEmpty &&
        incomingHandshakeId != _handshakeId) {
      // The other device started a new attempt: adopt its identifier and drop
      // the answer that was cached for the previous one.
      _handshakeId = incomingHandshakeId;
      _answeredOfferSdp = null;
      _cachedAnswer = null;
    }

    // A late duplicate offer must not tear down a channel that is already up.
    if (_isP2PActive) {
      return;
    }

    // The offerer re-sends the offer it is waiting on. Rebuilding here would
    // throw away an answer that was already produced, so a byte-identical
    // offer is answered from the cache.
    final cachedAnswer = _cachedAnswer;

    if (cachedAnswer != null &&
        _answeredOfferSdp == sdp &&
        _webrtc.peerConnection != null) {
      _signaling.sendAnswer(
        target: widget.conversation.username,
        answer: cachedAnswer,
        handshakeId: _handshakeId,
      );

      debugPrint("[WebRTC] Re-sent cached answer.");

      return;
    }

    _trace("3", "offer received");

    // Every different offer starts a fresh negotiation. Applying it to the
    // previous connection fails, because that connection already holds a
    // local answer.
    await _webrtc.initialize();

    await _webrtc.setRemoteOffer(RTCSessionDescription(sdp, offerType));

    if (!mounted || _disposed) return;

    final answer = await _webrtc.createAnswer();

    if (!mounted || _disposed) return;

    _answeredOfferSdp = sdp;
    _cachedAnswer = answer;

    _signaling.sendAnswer(
      target: widget.conversation.username,
      answer: answer,
      handshakeId: _handshakeId,
    );

    _trace("4", "answer sent");
  }

  Future<void> _handleAnswer(Map<String, dynamic> payload) async {
    final sdp = payload["sdp"] as String?;

    final answerType = payload["type"] as String?;

    if (sdp == null || sdp.isEmpty || answerType == null) {
      return;
    }

    final answerHandshakeId = payload["sid"]?.toString();

    if (answerHandshakeId != null &&
        answerHandshakeId.isNotEmpty &&
        answerHandshakeId != _handshakeId) {
      debugPrint("[WebRTC] Ignoring an answer from an older handshake.");

      return;
    }

    // A duplicate answer is left over from a re-sent offer; applying it to a
    // connection that already has one fails.
    if (_remoteAnswerApplied && _appliedAnswerSdp == sdp) {
      return;
    }

    _trace("4", "answer received and being applied");

    await _webrtc.setRemoteAnswer(RTCSessionDescription(sdp, answerType));

    _trace("4", "answer applied");

    _remoteAnswerApplied = true;
    _appliedAnswerSdp = sdp;
  }

  Future<void> _handleCandidate(Map<String, dynamic> payload) async {
    final candidate = payload["candidate"];

    if (candidate == null) {
      return;
    }

    // Candidates are not filtered by handshake id: they are gathered once and
    // never repeated, so dropping one that does not match the id this device
    // happens to hold at that instant can leave the connection without the
    // route it needed. A candidate from a replaced negotiation is ignored by
    // the peer connection itself.
    _trace("5", "candidate received");

    await _webrtc.addCandidate(
      RTCIceCandidate(candidate, payload["sdpMid"], payload["sdpMLineIndex"]),
    );
  }

  // ============================================================
  // PAYLOAD PARSER
  // ============================================================

  Map<String, dynamic> _parsePayload(dynamic rawPayload) {
    if (rawPayload is String) {
      try {
        final decoded = jsonDecode(rawPayload);

        return _parsePayload(decoded);
      } catch (_) {
        return {};
      }
    }

    if (rawPayload is Map) {
      return Map<String, dynamic>.from(rawPayload);
    }

    return {};
  }

  // ============================================================
  // P2P RECEIVER
  // ============================================================

  Future<void> _handleP2PPacket(String packet) async {
    try {
      final payload = _parsePayload(packet);

      if (payload.isEmpty) {
        debugPrint("[P2P] Invalid packet.");
        return;
      }

      final type = payload["type"]?.toString();

      // --------------------------------------------------------
      // GOSSIP BLACKLIST
      // --------------------------------------------------------

      if (type == "gossip_blacklist") {
        await _handleIncomingGossip(payload["blacklist"]);
        return;
      }

      // --------------------------------------------------------
      // ACK
      // --------------------------------------------------------

      if (type == "ack") {
        final messageId = payload["messageId"] as String?;

        final status = payload["status"] as String?;

        final sender = payload["sender"] as String?;

        final receiver = payload["receiver"] as String?;

        final conversationId = payload["conversationId"]?.toString();

        final signature = payload["signature"]?.toString() ?? "";

        final signingPublicKey =
            payload["senderSigningPublicKey"]?.toString() ?? "";

        if (messageId == null ||
            status == null ||
            sender == null ||
            receiver == null ||
            conversationId == null ||
            signature.isEmpty ||
            signingPublicKey.isEmpty) {
          debugPrint("[Security] Invalid ACK.");
          return;
        }

        // ACK must come from the person we are talking to.
        if (sender != widget.conversation.username) {
          debugPrint("[Security] ACK from unexpected sender.");
          return;
        }

        // ACK must be addressed to us.
        if (receiver != _currentUsername) {
          debugPrint("[Security] ACK is not addressed to us.");
          return;
        }

        // The signing key must be trusted.
        if (signingPublicKey != widget.conversation.publicSigningKey) {
          debugPrint("[Security] ACK signing key mismatch.");
          return;
        }

        final verificationPayload = <String, dynamic>{
          "type": "ack",
          "messageId": messageId,
          "conversationId": conversationId,
          "sender": sender,
          "receiver": receiver,
          "status": status,
        };

        bool isSignatureValid = false;

        try {
          final publicKeyBytes = base64Decode(signingPublicKey);

          final senderPublicKey = SimplePublicKey(
            publicKeyBytes,
            type: KeyPairType.ed25519,
          );

          isSignatureValid = await _signatureService.verifyMessage(
            base64Signature: signature,
            payloadData: verificationPayload,
            senderPublicKey: senderPublicKey,
          );
        } catch (e) {
          debugPrint("[Security] ACK verification error: $e");

          isSignatureValid = false;
        }

        if (!isSignatureValid) {
          debugPrint("[Security] Rejected forged ACK.");
          return;
        }

        debugPrint(
          "[ACK] Valid signed ACK received "
          "for $messageId",
        );

        await _handleIncomingAck(messageId, status, payload);

        return;
      }

      // --------------------------------------------------------
      // MESSAGE
      // --------------------------------------------------------

      final messageId = payload["id"] as String?;

      if (messageId == null) {
        debugPrint("[Security] P2P packet has no message ID.");
        return;
      }

      final incomingEncryptedText = payload["text"]?.toString() ?? "";

      final incomingSignature = payload["signature"]?.toString() ?? "";

      final incomingPubKeyBase64 =
          payload["senderSigningPublicKey"]?.toString() ?? "";

      final timestampMs = payload["timestamp"];

      if (timestampMs is! int) {
        debugPrint("[Security] Message has invalid timestamp.");
        return;
      }

      final timestamp = DateTime.fromMillisecondsSinceEpoch(timestampMs);

      final conversationId = payload["conversationId"]?.toString();

      if (conversationId == null || conversationId.isEmpty) {
        debugPrint("[Security] Message has no conversation ID.");
        return;
      }

      final sender = payload["sender"]?.toString();

      final receiver = payload["receiver"]?.toString();

      if (sender == null || sender.isEmpty) {
        debugPrint("[Security] Message has no sender.");
        return;
      }

      if (receiver == null || receiver.isEmpty) {
        debugPrint("[Security] Message has no receiver.");
        return;
      }

      // --------------------------------------------------------
      // SENDER CHECK
      // --------------------------------------------------------

      if (sender != widget.conversation.username) {
        debugPrint("[Security] Unexpected P2P sender: $sender");
        return;
      }

      // --------------------------------------------------------
      // RECEIVER CHECK
      // --------------------------------------------------------

      if (receiver != _currentUsername) {
        debugPrint("[Security] Message is not addressed to us.");
        return;
      }

      // --------------------------------------------------------
      // CONVERSATION CHECK
      // --------------------------------------------------------

      if (conversationId != widget.conversation.id) {
        debugPrint("[Security] Wrong conversation ID.");
        return;
      }

      // --------------------------------------------------------
      // BASIC FIELD CHECKS
      // --------------------------------------------------------

      if (incomingEncryptedText.isEmpty ||
          incomingSignature.isEmpty ||
          incomingPubKeyBase64.isEmpty) {
        debugPrint("[Security] Message is missing required fields.");
        return;
      }

      // --------------------------------------------------------
      // TRUSTED SIGNING KEY CHECK
      // --------------------------------------------------------

      if (incomingPubKeyBase64 != widget.conversation.publicSigningKey) {
        return;
      }

      // --------------------------------------------------------
      // SIGNATURE VERIFICATION
      // --------------------------------------------------------

      final verificationPayload = <String, dynamic>{
        "messageId": messageId,
        "conversationId": conversationId,
        "sender": sender,
        "receiver": receiver,
        "timestamp": timestampMs,
        "content": incomingEncryptedText,
      };

      bool isSignatureValid = false;

      try {
        final publicKeyBytes = base64Decode(
          widget.conversation.publicSigningKey,
        );

        final senderPublicKey = SimplePublicKey(
          publicKeyBytes,
          type: KeyPairType.ed25519,
        );

        isSignatureValid = await _signatureService.verifyMessage(
          base64Signature: incomingSignature,
          payloadData: verificationPayload,
          senderPublicKey: senderPublicKey,
        );
      } catch (e) {
        debugPrint("[Security] Signature verification error: $e");

        isSignatureValid = false;
      }

      if (!isSignatureValid) {
        debugPrint("[Security] Rejected forged/tampered message.");
        return;
      }

      // ========================================================
      // AUTHENTICATED DUPLICATE HANDLING
      // ========================================================
      //
      // IMPORTANT:
      //
      // We only reach this point after:
      // - sender validation
      // - receiver validation
      // - conversation validation
      // - trusted public-key validation
      // - signature validation
      //
      // Therefore a duplicate here is an authenticated copy
      // of a message that we already accepted.
      //
      // The sender may be retrying because our previous ACK
      // was lost. Re-ACK it instead of silently dropping it.
      // ========================================================

      final alreadyExists = _messages.any((message) => message.id == messageId);

      final pendingExists = _pendingMessages.containsKey(messageId);

      bool persistedDuplicate = false;

      if (!alreadyExists && !pendingExists) {
        /*
         * The message might not be loaded into the current
         * UI page because it is older than the latest 20.
         *
         * Check persistent storage before deciding it is new.
         */
        final storedMessages = await _messageService.getMessages(
          widget.conversation.id,
        );

        persistedDuplicate = storedMessages.any(
          (message) => message.id == messageId,
        );
      }

      if (alreadyExists || pendingExists || persistedDuplicate) {
        debugPrint(
          "[P2P] Authenticated duplicate "
          "$messageId received.",
        );

        /*
         * The receiver already has the message.
         *
         * Send the ACK again so the sender can finally
         * transition its pending outbox entry to delivered.
         */
        await _sendAck(messageId, "delivered");

        return;
      }

      // --------------------------------------------------------
      // CREATE MESSAGE
      // --------------------------------------------------------

      final message = Message(
        id: messageId,
        conversationId: conversationId,
        sender: sender,
        receiver: receiver,
        encryptedText: incomingEncryptedText,
        signature: incomingSignature,
        senderSigningPublicKey: incomingPubKeyBase64,
        timestamp: timestamp,
        outgoing: false,
        type: MessageType.text,
        status: MessageStatus.delivered,
      );

      // --------------------------------------------------------
      // PERSIST INCOMING MESSAGE
      // --------------------------------------------------------

      await _messageService.addMessage(message);

      // --------------------------------------------------------
      // DECRYPT
      // --------------------------------------------------------

      try {
        final sharedKey = await _getOrDeriveSharedKey();

        final text = await _decryptWithKey(message, sharedKey);

        if (text != null && mounted && !_disposed) {
          _decryptedTexts[message.id] = text;
          _failedDecryptions.remove(message.id);
        } else if (mounted && !_disposed) {
          _failedDecryptions.add(message.id);
        }
      } catch (e) {
        debugPrint("[Crypto] Incoming decryption failed: $e");

        if (mounted && !_disposed) {
          _failedDecryptions.add(message.id);
        }
      }

      if (!mounted || _disposed) return;

      // --------------------------------------------------------
      // ADD TO UI
      // --------------------------------------------------------

      setState(() {
        _messages.insert(0, message);
      });

      // --------------------------------------------------------
      // DELIVERY ACK
      // --------------------------------------------------------

      await _sendAck(message.id, "delivered");

      // Only yank the scroll position when the user is already looking at
      // the newest message; otherwise keep their place and surface the
      // "jump to latest" button instead.
      if (!_showScrollToBottom) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _scrollToBottom();
        });
      }

      // A light haptic makes an incoming message feel alive even when the
      // phone is in a pocket or the screen is dimmed.
      HapticFeedback.lightImpact();
    } catch (e, stack) {
      debugPrint(
        "[ChatPage] P2P packet error: "
        "$e\n$stack",
      );
    }
  }

  // ============================================================
  // SEND MESSAGE
  // ============================================================

  Future<void> _sendMessage() async {
    final text = _messageController.text.trim();

    if (text.isEmpty) return;

    _messageController.clear();

    // Set once the message has been persisted and shown. Until then a failure
    // means nothing was sent, and the typed text must not be lost.
    bool messageStored = false;

    try {
      // --------------------------------------------------------
      // SHARED KEY
      // --------------------------------------------------------

      final sharedKey = await _getOrDeriveSharedKey();

      // --------------------------------------------------------
      // ENCRYPT
      // --------------------------------------------------------

      final encrypted = await _encryptionService.encryptMessage(
        message: text,
        key: sharedKey,
      );

      final messageId = _uuid.v4();

      final timestampMs = DateTime.now().millisecondsSinceEpoch;

      final senderId = _currentUsername ?? "";

      final receiverId = widget.conversation.username;

      if (senderId.isEmpty) {
        throw Exception("Current username is unavailable.");
      }

      // --------------------------------------------------------
      // SIGNING KEY
      // --------------------------------------------------------

      final password = SessionService.instance.password;

      if (password == null) {
        throw Exception("Identity locked.");
      }

      final signingKeyPair = await _accountService.getSigningKeyPair(password);

      final senderPublicKey = await signingKeyPair.extractPublicKey();

      final senderPubKeyBase64 = base64Encode(senderPublicKey.bytes);

      // --------------------------------------------------------
      // EXACT SIGNED PAYLOAD
      // --------------------------------------------------------

      final payloadToSign = <String, dynamic>{
        "messageId": messageId,
        "conversationId": widget.conversation.id,
        "sender": senderId,
        "receiver": receiverId,
        "timestamp": timestampMs,
        "content": encrypted,
      };

      final signature = await _signatureService.signMessage(
        privateKey: signingKeyPair,
        payloadData: payloadToSign,
      );

      // --------------------------------------------------------
      // LOCAL MESSAGE
      // --------------------------------------------------------

      final newMessage = Message(
        id: messageId,
        conversationId: widget.conversation.id,
        sender: senderId,
        receiver: receiverId,
        encryptedText: encrypted,
        signature: signature,
        senderSigningPublicKey: senderPubKeyBase64,
        timestamp: DateTime.fromMillisecondsSinceEpoch(timestampMs),
        outgoing: true,
        type: MessageType.text,
        status: MessageStatus.pending,
      );

      // --------------------------------------------------------
      // SAVE PENDING MESSAGE IMMEDIATELY
      // --------------------------------------------------------
      //
      // This happens BEFORE P2P.
      //
      // If the connection is unavailable or the app closes,
      // the exact same message can be retried later.
      // --------------------------------------------------------

      _pendingMessages[messageId] = newMessage;

      _decryptedTexts[messageId] = text;

      await _messageService.addMessage(newMessage);

      messageStored = true;

      // --------------------------------------------------------
      // SHOW MESSAGE IMMEDIATELY
      // --------------------------------------------------------

      if (mounted && !_disposed) {
        setState(() {
          _messages.insert(0, newMessage);
        });
      }

      // --------------------------------------------------------
      // NOT CONNECTED YET
      //
      // The message is already saved as pending, so queue it instead of
      // refusing to send. The outbox flushes it the moment the channel
      // opens.
      // --------------------------------------------------------

      if (!_isP2PActive) {
        debugPrint("[Message] $messageId queued until P2P is open.");

        return;
      }

      // --------------------------------------------------------
      // SEND
      // --------------------------------------------------------

      final sendSucceeded = await _sendPayload({
        "id": messageId,
        "conversationId": widget.conversation.id,
        "sender": senderId,
        "receiver": receiverId,
        "text": encrypted,
        "signature": signature,
        "senderSigningPublicKey": senderPubKeyBase64,
        "timestamp": timestampMs,
      });

      // --------------------------------------------------------
      // SEND FAILED
      // --------------------------------------------------------

      if (!sendSucceeded) {
        debugPrint(
          "[Message] $messageId not sent. "
          "Keeping it as pending.",
        );

        return;
      }

      debugPrint(
        "[Message] $messageId sent. "
        "Waiting for ACK...",
      );

      // A small confirmation tap, separate from the incoming-message impact.
      HapticFeedback.selectionClick();
    } catch (e, stack) {
      debugPrint(
        "[ChatPage] Send message failed: "
        "$e\n$stack",
      );

      // The input was cleared as soon as Send was tapped, so a failure before
      // the message was stored threw the user's text away with no trace. Put
      // it back instead, so they can retry without retyping it.
      if (!messageStored &&
          mounted &&
          !_disposed &&
          _messageController.text.isEmpty) {
        _messageController.text = text;

        _messageController.selection = TextSelection.collapsed(
          offset: text.length,
        );
      }
    }
  }

  // ============================================================
  // SEND ACK
  // ============================================================

  Future<void> _sendAck(String messageId, String status) async {
    try {
      final password = SessionService.instance.password;

      if (password == null) {
        debugPrint("[ACK] Cannot sign ACK: identity locked.");
        return;
      }

      final signingKeyPair = await _accountService.getSigningKeyPair(password);

      final senderPublicKey = await signingKeyPair.extractPublicKey();

      final senderPubKeyBase64 = base64Encode(senderPublicKey.bytes);

      // EXACT payload that gets signed.
      final payloadToSign = <String, dynamic>{
        "type": "ack",
        "messageId": messageId,
        "conversationId": widget.conversation.id,
        "sender": _currentUsername,
        "receiver": widget.conversation.username,
        "status": status,
      };

      final signature = await _signatureService.signMessage(
        privateKey: signingKeyPair,
        payloadData: payloadToSign,
      );

      final sent = await _sendPayload({
        "type": "ack",
        "messageId": messageId,
        "conversationId": widget.conversation.id,
        "sender": _currentUsername,
        "receiver": widget.conversation.username,
        "status": status,
        "senderSigningPublicKey": senderPubKeyBase64,
        "signature": signature,
      }, showConnectionError: false);

      if (sent) {
        debugPrint("[ACK] Sent ACK for $messageId");
      } else {
        debugPrint("[ACK] Could not send ACK for $messageId.");
      }
    } catch (e, stack) {
      debugPrint(
        "[ACK] Failed to create/send ACK: "
        "$e\n$stack",
      );
    }
  }

  // ============================================================
  // HANDLE INCOMING ACK
  // ============================================================

  Future<void> _handleIncomingAck(
    String messageId,
    String statusStr,
    Map<String, dynamic> payload,
  ) async {
    // We only accept delivered ACKs.
    if (statusStr != "delivered") {
      debugPrint(
        "[ACK] Ignoring unsupported ACK status: "
        "$statusStr",
      );
      return;
    }

    final pending = _pendingMessages[messageId];

    if (pending == null) {
      debugPrint("[ACK] No pending message for $messageId");
      return;
    }

    final conversationId = payload["conversationId"]?.toString();

    final sender = payload["sender"]?.toString();

    final receiver = payload["receiver"]?.toString();

    final signature = payload["signature"]?.toString() ?? "";

    final signingPublicKey =
        payload["senderSigningPublicKey"]?.toString() ?? "";

    // ------------------------------------------------------------
    // BASIC ACK VALIDATION
    // ------------------------------------------------------------

    if (conversationId != widget.conversation.id) {
      debugPrint("[Security] ACK has wrong conversation ID.");
      return;
    }

    // The ACK sender must be the person we sent the message to.
    if (sender != widget.conversation.username) {
      debugPrint("[Security] ACK came from unexpected sender.");
      return;
    }

    // The ACK receiver must be us.
    if (receiver != _currentUsername) {
      debugPrint("[Security] ACK is not addressed to us.");
      return;
    }

    if (signature.isEmpty || signingPublicKey.isEmpty) {
      debugPrint("[Security] ACK is missing signature/key.");
      return;
    }

    // ------------------------------------------------------------
    // TRUSTED SIGNING KEY CHECK
    // ------------------------------------------------------------

    if (signingPublicKey != widget.conversation.publicSigningKey) {
      debugPrint("[Security] ACK signing key mismatch.");
      return;
    }

    // ------------------------------------------------------------
    // VERIFY ACK SIGNATURE
    // ------------------------------------------------------------

    final verificationPayload = <String, dynamic>{
      "type": "ack",
      "messageId": messageId,
      "conversationId": conversationId,
      "sender": sender,
      "receiver": receiver,
      "status": statusStr,
    };

    bool isSignatureValid = false;

    try {
      final publicKeyBytes = base64Decode(widget.conversation.publicSigningKey);

      final senderPublicKey = SimplePublicKey(
        publicKeyBytes,
        type: KeyPairType.ed25519,
      );

      isSignatureValid = await _signatureService.verifyMessage(
        base64Signature: signature,
        payloadData: verificationPayload,
        senderPublicKey: senderPublicKey,
      );
    } catch (e) {
      debugPrint(
        "[Security] ACK signature verification error: "
        "$e",
      );

      isSignatureValid = false;
    }

    if (!isSignatureValid) {
      debugPrint("[Security] Rejected forged ACK.");
      return;
    }

    // ------------------------------------------------------------
    // VALID SIGNED ACK
    // ------------------------------------------------------------

    debugPrint(
      "[ACK] Valid signed delivery ACK "
      "for $messageId.",
    );

    // ------------------------------------------------------------
    // UPDATE PERSISTED MESSAGE
    // ------------------------------------------------------------
    //
    // IMPORTANT:
    //
    // Do NOT use addMessage() here.
    //
    // The message already exists in storage as pending.
    // updateMessage() changes that exact message to delivered.
    // ------------------------------------------------------------

    final updatedMessage = pending.copyWith(status: MessageStatus.delivered);

    try {
      await _messageService.updateMessage(updatedMessage);

      /*
       * Only remove it from the in-memory outbox AFTER the
       * persistent update succeeded.
       */
      _pendingMessages.remove(messageId);

      if (!mounted || _disposed) return;

      final index = _messages.indexWhere((message) => message.id == messageId);

      if (index != -1) {
        setState(() {
          _messages[index] = updatedMessage;
        });
      }

      debugPrint("[ACK] Message $messageId is now delivered.");
    } catch (e, stack) {
      /*
       * Keep the message in _pendingMessages if persistence
       * failed. The retry system will continue treating it
       * as pending.
       */
      debugPrint(
        "[ACK] Failed to persist delivered status "
        "for $messageId: $e\n$stack",
      );
    }
  }

  // ============================================================
  // GOSSIP BLACKLIST
  // ============================================================

  Future<void> _syncGossipBlacklist() async {
    try {
      final blacklist = await _messageService.getBlacklist();

      if (blacklist.isEmpty) return;

      await _sendPayload({
        "type": "gossip_blacklist",
        "blacklist": blacklist,
      }, showConnectionError: false);
    } catch (e) {
      debugPrint("[Gossip] Sync failed: $e");
    }
  }

  Future<void> _handleIncomingGossip(dynamic incomingData) async {
    if (incomingData is! List) {
      return;
    }

    final incomingBlacklist = incomingData
        .map((e) => e.toString().toLowerCase())
        .toList();

    for (final blockedUserId in incomingBlacklist) {
      await _messageService.deleteMessagesFromSender(blockedUserId);
    }

    _decryptedTexts.clear();

    if (mounted && !_disposed) {
      setState(() {
        _isLoading = true;
        _messages = [];
      });
    }

    await _loadMessages();
  }

  // ============================================================
  // LOAD OLDER MESSAGES
  // ============================================================

  void _handleScroll() {
    if (!_scrollController.hasClients) {
      return;
    }

    // Because the ListView is reversed, position 0 is the newest
    // message and maxScrollExtent is the oldest.
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      unawaited(_loadOlderMessages());
    }

    // Track whether the user is looking at the newest message. A small
    // threshold keeps the button from flickering on tiny scroll bounces.
    final bool atBottom = _scrollController.position.pixels < 80;

    if (atBottom != !_showScrollToBottom) {
      if (mounted && !_disposed) {
        setState(() {
          _showScrollToBottom = !atBottom;
        });
      }
    }
  }

  Future<void> _loadOlderMessages() async {
    if (_isLoadingOlderMessages || !_hasMoreMessages || _disposed || !mounted) {
      return;
    }

    _isLoadingOlderMessages = true;

    try {
      final olderMessages = await _messageService.getMessagesPage(
        widget.conversation.id,
        limit: _pageSize,
        offset: _loadedMessageCount,
      );

      if (_disposed || !mounted) {
        return;
      }

      olderMessages.sort((a, b) => b.timestamp.compareTo(a.timestamp));

      if (olderMessages.isEmpty) {
        _hasMoreMessages = false;
        return;
      }

      final existingIds = _messages.map((message) => message.id).toSet();

      final newMessages = olderMessages
          .where((message) => !existingIds.contains(message.id))
          .toList();

      /*
       * Also restore any pending messages discovered
       * while loading older pages.
       */
      for (final message in olderMessages) {
        if (message.outgoing && message.status == MessageStatus.pending) {
          _pendingMessages[message.id] = message;
        }
      }

      setState(() {
        _messages.addAll(newMessages);

        _loadedMessageCount += olderMessages.length;

        _hasMoreMessages = olderMessages.length == _pageSize;
      });

      // Decrypt newly loaded messages in background.
      _startBackgroundDecryption(newMessages);
    } catch (e, stack) {
      debugPrint(
        "[Messages] Loading older messages failed: "
        "$e\n$stack",
      );
    } finally {
      _isLoadingOlderMessages = false;
    }
  }

  // ============================================================
  // SCROLL
  // ============================================================

  void _scrollToBottom() {
    if (!_scrollController.hasClients) {
      return;
    }

    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
    );
  }

  // ============================================================
  // DISPOSE
  // ============================================================

  @override
  void dispose() {
    _disposed = true;

    _signalingSubscription?.cancel();

    _connectionTimeoutTimer?.cancel();
    _connectionTimeoutTimer = null;

    _autoReconnectTimer?.cancel();
    _autoReconnectTimer = null;

    _rebuildTimer?.cancel();
    _rebuildTimer = null;

    _pendingRetryTimer?.cancel();
    _pendingRetryTimer = null;

    _isPendingRetryRunning = false;

    _webrtc.onMessage = null;
    _webrtc.onIceCandidate = null;
    _webrtc.onDataChannelState = null;
    _webrtc.onConnectionFailed = null;

    unawaited(_webrtc.dispose());

    /*
     * Remove plaintext from memory.
     */
    _decryptedTexts.clear();

    _decryptingMessageIds.clear();

    /*
     * This only clears the in-memory copy.
     *
     * Pending messages themselves remain safely persisted
     * inside MessageService/Hive.
     */
    _pendingMessages.clear();

    _cachedSharedKey = null;
    _sharedKeyDerivation = null;

    _scrollController.dispose();

    _messageController.dispose();

    super.dispose();
  }

  // ============================================================
  // UI
  // ============================================================

  /// The six handshake steps, as labelled on screen.
  List<String> _handshakeStepLabels(AppLocalizations l10n) => <String>[
    l10n.handshakeStepIdentity,
    l10n.handshakeStepPeer,
    l10n.handshakeStepOffer,
    l10n.handshakeStepAnswer,
    l10n.handshakeStepIce,
    l10n.handshakeStepSecure,
  ];

  /// Turns the diagnostic trace text into localized text for the panel.
  String _localizedTraceDetail(AppLocalizations l10n, String detail) {
    if (detail == "peer connection ready") return l10n.tracePeerReady;
    if (detail == "DATA CHANNEL OPEN") return l10n.traceChannelOpen;
    if (detail == "handshake failed, rebuilding") {
      return l10n.traceHandshakeFailed;
    }
    if (detail == "offer received") return l10n.traceOfferReceived;
    if (detail == "answer sent") return l10n.traceAnswerSent;
    if (detail == "answer received and being applied") {
      return l10n.traceAnswerApplying;
    }
    if (detail == "answer applied") return l10n.traceAnswerApplied;
    if (detail == "candidate received") return l10n.traceCandidateReceived;
    if (detail.startsWith("offer sent to ")) {
      return l10n.traceOfferSent(detail.substring("offer sent to ".length));
    }
    if (detail.startsWith("identity=")) return l10n.traceIdentityReady;
    return detail;
  }

  /// Draws the direct-connection progress that [_trace] records.
  ///
  /// Six numbered steps stand in for the whole handshake, so a glance at the
  /// chat says both how private the transport is (direct, no relay) and which
  /// step the two devices have reached.
  Widget _buildHandshakePanel(AppLocalizations l10n) {
    // With the channel open there is nothing left for the six steps to
    // report, so the panel folds back into one line and the chat keeps its
    // space. It only expands again for a new attempt or after a failure.
    if (_isP2PActive) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        color: Colors.green.withValues(alpha: 0.10),
        child: Row(
          children: [
            const Icon(Icons.verified_user, size: 14, color: Colors.green),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                l10n.directP2pEncrypted,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: Colors.green,
                ),
              ),
            ),
          ],
        ),
      );
    }

    final failed = _connectionFailed;

    final accent = failed ? Colors.red : Colors.orange;

    final detail = failed
        ? l10n.connectionFailedDetails
        : _localizedTraceDetail(
            l10n,
            _traceDetails[_highestStep] ?? l10n.connectingP2p,
          );

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
      color: accent.withValues(alpha: 0.10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.shield_outlined, size: 14, color: accent),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  failed
                      ? l10n.directP2pStoppedAtStep(_highestStep)
                      : l10n.directP2pStepOf(_highestStep, 6),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: accent,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: List.generate(_handshakeStepLabels(l10n).length, (index) {
              final number = index + 1;
              final reached = number <= _highestStep;
              final isStop = failed && number == _highestStep;

              final color = isStop
                  ? Colors.red
                  : reached
                  ? Colors.green
                  : Colors.grey.shade600;

              return Expanded(
                child: Column(
                  children: [
                    Container(
                      width: 22,
                      height: 22,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: reached || isStop
                            ? color.withValues(alpha: 0.20)
                            : Colors.transparent,
                        border: Border.all(color: color, width: 1.2),
                      ),
                      child: Center(
                        child: reached
                            ? Icon(
                                isStop ? Icons.close : Icons.check,
                                size: 13,
                                color: color,
                              )
                            : Text(
                                "$number",
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                  color: color,
                                ),
                              ),
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      _handshakeStepLabels(l10n)[index],
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 8, color: color),
                    ),
                  ],
                ),
              );
            }),
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(2),
            child: LinearProgressIndicator(
              value: _highestStep / 6,
              minHeight: 2,
              backgroundColor: Colors.white12,
              valueColor: AlwaysStoppedAnimation<Color>(accent),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            detail,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 9,
              fontFamily: "monospace",
              color: Colors.grey.shade400,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.conversation.username,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    _isP2PActive ? Icons.lock : Icons.lock_outline,
                    size: 16,
                    color: _isP2PActive
                        ? Colors.green
                        : _connectionFailed
                        ? Colors.red
                        : Colors.orange,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    _isP2PActive
                        ? l10n.p2p
                        : _connectionFailed
                        ? l10n.connectionFailed
                        : l10n.connecting,
                    style: const TextStyle(fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // ====================================================
          // CONNECTION STATUS
          // ====================================================
          _buildHandshakePanel(l10n),

          if (_connectionFailed)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 4),
              color: Colors.red.withValues(alpha: 0.15),
              child: Center(
                child: TextButton(
                  onPressed: _retryConnection,
                  child: Text(l10n.retry),
                ),
              ),
            ),

          // ====================================================
          // MESSAGES
          // ====================================================
          Expanded(
            child: Stack(
              children: [
                _isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : _messages.isEmpty
                    ? Center(child: Text(l10n.noMessagesYet))
                    : ListView.builder(
                    controller: _scrollController,
                    reverse: true,
                    padding: const EdgeInsets.all(12),
                    itemCount: _messages.length,
                    itemBuilder: (context, index) {
                      final message = _messages[index];

                      final decryptedText = _decryptedTexts[message.id];

                      return Align(
                        alignment: message.outgoing
                            ? Alignment.centerRight
                            : Alignment.centerLeft,
                        child: Container(
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: message.outgoing
                                ? Colors.blueAccent
                                : Colors.grey.shade800,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // ------------------------------------------
                              // TEXT
                              // ------------------------------------------
                              if (decryptedText != null)
                                Text(
                                  decryptedText,
                                  style: const TextStyle(color: Colors.white),
                                )
                              else if (_failedDecryptions.contains(message.id))
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(
                                      Icons.lock_outline,
                                      size: 14,
                                      color: Colors.white70,
                                    ),
                                    const SizedBox(width: 4),
                                    Flexible(
                                      child: Text(
                                        l10n.decryptionError,
                                        style: const TextStyle(
                                          color: Colors.white70,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                  ],
                                )
                              else
                                const SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                ),

                              // ------------------------------------------
                              // STATUS
                              // ------------------------------------------
                              if (message.outgoing) ...[
                                const SizedBox(height: 2),
                                Icon(
                                  message.status == MessageStatus.read
                                      ? Icons.done_all
                                      : message.status ==
                                            MessageStatus.delivered
                                      ? Icons.done_all
                                      : Icons.done,
                                  size: 14,
                                  color: message.status == MessageStatus.read
                                      ? Colors.lightBlueAccent
                                      : Colors.white70,
                                ),
                              ],
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                if (_showScrollToBottom)
                  Positioned(
                    right: 12,
                    bottom: 12,
                    child: FloatingActionButton.small(
                      heroTag: 'scrollToBottom',
                      onPressed: _scrollToBottom,
                      child: const Icon(Icons.keyboard_arrow_down),
                    ),
                  ),
              ],
            ),
          ),

          // ====================================================
          // INPUT
          // ====================================================
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: InputDecoration(
                        hintText: l10n.typeMessage,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                      onSubmitted: (_) => _sendMessage(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    icon: const Icon(Icons.send),
                    onPressed: _sendMessage,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
