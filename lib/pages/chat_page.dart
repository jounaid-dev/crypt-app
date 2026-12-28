import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';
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
import '../services/conversation_service.dart';
import '../services/call_service.dart';
import '../services/safety_number_service.dart';
import 'call_page.dart';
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

  final ImagePicker _imagePicker = ImagePicker();

  /// Upper limits so one message cannot fill the local chat database.
  static const int _maxPhotoBytes = 8 * 1024 * 1024;
  static const Duration _maxVoiceDuration = Duration(minutes: 5);

  final AudioRecorder _recorder = AudioRecorder();

  final AudioPlayer _audioPlayer = AudioPlayer();

  final ConversationService _conversationService = ConversationService();

  StreamSubscription<void>? _audioCompleteSubscription;

  String? _playingMessageId;

  /// Plain-text copy of the voice note currently being played. It is deleted
  /// as soon as playback ends, another note starts, or the chat closes.
  String? _playbackTempPath;

  /// Whether the user confirmed the contact's safety number.
  late bool _isVerified;

  /// Completer used to wait for the peer's verification answer.
  Completer<bool>? _verifyCompleter;

  bool _isRecording = false;
  DateTime? _recordStartedAt;
  Timer? _recordTimer;
  Duration _recordElapsed = Duration.zero;

  String? _replyToId;

  String _searchQuery = '';
  bool _isSearching = false;
  final TextEditingController _searchController = TextEditingController();

  int _disappearingSeconds = 0;
  Timer? _disappearingTimer;

  final Map<String, Uint8List> _imageCache = <String, Uint8List>{};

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

  /// Key derived the old way (raw X25519 output), kept only to decrypt
  /// messages written before the HKDF step was added.
  SecretKey? _cachedLegacySharedKey;
  Future<SecretKey>? _legacyKeyDerivation;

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

    _disappearingSeconds = widget.conversation.disappearingSeconds;

    _isVerified = widget.conversation.verified;

    _scrollController.addListener(_handleScroll);

    _audioCompleteSubscription = _audioPlayer.onPlayerComplete.listen((_) {
      unawaited(_deletePlaybackTempFile());

      if (mounted && !_disposed) {
        setState(() {
          _playingMessageId = null;
        });
      }
    });

    _loadMessages();
    _connect();
    _startAutoReconnect();
    _startDisappearingTimer();
  }

  // ============================================================
  // DISAPPEARING MESSAGES
  // ============================================================

  void _startDisappearingTimer() {
    _disappearingTimer?.cancel();
    _disappearingTimer = Timer.periodic(const Duration(seconds: 10), (_) {
      if (!_disposed && mounted) {
        unawaited(_purgeExpiredMessages());
      }
    });
  }

  Future<void> _purgeExpiredMessages() async {
    final now = DateTime.now();

    try {
      final all = await _messageService.getMessages(widget.conversation.id);

      final expired = all
          .where(
            (m) => m.expiresAt != null && !m.expiresAt!.isAfter(now),
          )
          .toList();

      if (expired.isEmpty) return;

      final expiredIds = expired.map((m) => m.id).toSet();

      for (final message in expired) {
        await _messageService.deleteMessage(message);
        _pendingMessages.remove(message.id);
        _decryptedTexts.remove(message.id);
        _imageCache.remove(message.id);
        _failedDecryptions.remove(message.id);
        _decryptingMessageIds.remove(message.id);
      }

      if (!mounted || _disposed) return;

      setState(() {
        _messages.removeWhere((m) => expiredIds.contains(m.id));
        if (_replyToId != null && expiredIds.contains(_replyToId)) {
          _replyToId = null;
        }
      });
    } catch (e) {
      debugPrint("[Disappearing] Purge failed: $e");
    }
  }

  Future<void> _setDisappearingSeconds(int seconds) async {
    setState(() {
      _disappearingSeconds = seconds;
    });

    try {
      await _conversationService.updateConversation(
        widget.conversation.copyWith(disappearingSeconds: seconds),
      );
    } catch (e) {
      debugPrint("[Disappearing] Could not save timer: $e");
    }
  }

  Future<void> _showDisappearingDialog() async {
    final l10n = AppLocalizations.of(context)!;

    final options = <(int, String)>[
      (0, l10n.disappearingOff),
      (30, l10n.disappearing30s),
      (300, l10n.disappearing5m),
      (3600, l10n.disappearing1h),
      (86400, l10n.disappearing1d),
      (604800, l10n.disappearing7d),
    ];

    final selected = await showDialog<int>(
      context: context,
      builder: (dialogContext) => SimpleDialog(
        title: Text(l10n.disappearingMessages),
        children: options
            .map(
              (option) => SimpleDialogOption(
                onPressed: () => Navigator.of(dialogContext).pop(option.$1),
                child: Row(
                  children: [
                    Icon(
                      _disappearingSeconds == option.$1
                          ? Icons.radio_button_checked
                          : Icons.radio_button_unchecked,
                      size: 18,
                    ),
                    const SizedBox(width: 12),
                    Text(option.$2),
                  ],
                ),
              ),
            )
            .toList(),
      ),
    );

    if (selected != null) {
      await _setDisappearingSeconds(selected);
    }
  }

  // ============================================================
  // MEDIA HELPERS
  // ============================================================

  void _cacheMediaFor(Message message, String decryptedText) {
    if (message.type != MessageType.image) return;

    try {
      final decoded = jsonDecode(decryptedText);
      if (decoded is! Map) return;
      final data = decoded["data"];
      if (data is! String || data.isEmpty) return;
      _imageCache[message.id] = base64Decode(data);
    } catch (_) {}
  }

  Uint8List? _imageBytesFor(Message message) {
    final cached = _imageCache[message.id];
    if (cached != null) return cached;

    final text = _decryptedTexts[message.id];
    if (text == null) return null;

    _cacheMediaFor(message, text);
    return _imageCache[message.id];
  }

  int _voiceDurationMsFor(Message message) {
    final text = _decryptedTexts[message.id];
    if (text == null) return 0;

    try {
      final decoded = jsonDecode(text);
      if (decoded is Map) {
        final value = decoded["durationMs"];
        if (value is num) return value.toInt();
      }
    } catch (_) {}

    return 0;
  }

  Uint8List? _voiceBytesFor(Message message) {
    final text = _decryptedTexts[message.id];
    if (text == null) return null;

    try {
      final decoded = jsonDecode(text);
      if (decoded is Map) {
        final data = decoded["data"];
        if (data is String && data.isNotEmpty) {
          return base64Decode(data);
        }
      }
    } catch (_) {}

    return null;
  }

  String _mediaPreview(Message message, AppLocalizations l10n) {
    switch (message.type) {
      case MessageType.image:
        return l10n.photoMessage;
      case MessageType.voice:
        return l10n.voiceMessage;
      case MessageType.file:
        return l10n.fileMessage;
      case MessageType.text:
        return _decryptedTexts[message.id] ?? '';
    }
  }

  String _formatVoiceDuration(int milliseconds) {
    final seconds = (milliseconds / 1000).round();
    final m = seconds ~/ 60;
    final s = (seconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  List<Message> get _visibleMessages {
    final query = _searchQuery.trim().toLowerCase();
    if (query.isEmpty) return _messages;

    return _messages.where((message) {
      final text = _decryptedTexts[message.id] ?? '';
      if (message.type == MessageType.text) {
        return text.toLowerCase().contains(query);
      }
      if (message.type == MessageType.image) {
        return 'photo image'.contains(query) || text.toLowerCase().contains(query);
      }
      if (message.type == MessageType.voice) {
        return 'voice audio'.contains(query) || text.toLowerCase().contains(query);
      }
      return text.toLowerCase().contains(query);
    }).toList();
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

      unawaited(_purgeExpiredMessages());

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
          _cacheMediaFor(messages[i], text);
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
            _cacheMediaFor(message, text);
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
    } catch (_) {
      // Not the current key. The message may have been written by an older
      // build that used the raw X25519 secret as the AES key, so try that key
      // before treating the message as unreadable.
    }

    try {
      final legacyKey = await _getOrDeriveLegacySharedKey();

      return await _encryptionService.decryptMessage(
        encryptedMessage: message.encryptedText,
        key: legacyKey,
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

  Future<SecretKey> _getOrDeriveLegacySharedKey() async {
    if (_cachedLegacySharedKey != null) {
      return _cachedLegacySharedKey!;
    }

    final derivationInProgress = _legacyKeyDerivation;
    if (derivationInProgress != null) {
      return derivationInProgress;
    }

    final password = SessionService.instance.password;

    if (password == null) {
      throw Exception("Identity locked.");
    }

    final derivation = _keyExchangeService.deriveLegacySharedKey(
      password: password,
      peerPublicKey: widget.conversation.publicEncryptionKey,
    );

    _legacyKeyDerivation = derivation;

    try {
      final sharedKey = await derivation;
      _cachedLegacySharedKey = sharedKey;
      return sharedKey;
    } finally {
      if (identical(_legacyKeyDerivation, derivation)) {
        _legacyKeyDerivation = null;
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

      await _webrtc.sendMessage(encoded);

      return true;
    } catch (e) {
      debugPrint("[Transport] P2P send failed: $e");

      return false;
    }
  }

  Map<String, dynamic> _buildMessagePacket(Message message) {
    return <String, dynamic>{
      "id": message.id,
      "conversationId": message.conversationId,
      "sender": message.sender,
      "receiver": message.receiver,
      "text": message.encryptedText,
      "signature": message.signature,
      "senderSigningPublicKey": message.senderSigningPublicKey,
      "timestamp": message.timestamp.millisecondsSinceEpoch,
      "kind": message.type.name,
      if (message.replyToId != null) "replyToId": message.replyToId,
      if (message.expiresAt != null)
        "expiresAt": message.expiresAt!.millisecondsSinceEpoch,
    };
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
          if (message.expiresAt != null &&
              !message.expiresAt!.isAfter(DateTime.now())) {
            _pendingMessages.remove(message.id);
            await _messageService.deleteMessage(message);
            continue;
          }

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
          final sent = await _sendPayload(
            _buildMessagePacket(message),
            showConnectionError: false,
          );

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

      // Call signaling shares the offer/answer/candidate frame types. It is
      // handled by CallService and must not touch the chat connection.
      if (payload["kind"]?.toString() == "call") {
        return;
      }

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
        await _handleIncomingGossip(payload);
        return;
      }

      if (type == "reaction") {
        await _handleIncomingReaction(payload);
        return;
      }

      if (type == "delete_message") {
        await _handleIncomingDelete(payload);
        return;
      }

      if (type == "verify_keys") {
        await _handleIncomingVerify(payload);
        return;
      }

      if (type == "verify_keys_result") {
        await _handleVerifyResult(payload);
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

      final kind = payload["kind"]?.toString();
      final incomingType = MessageType.values.firstWhere(
        (e) => e.name == kind,
        orElse: () => MessageType.text,
      );

      final incomingReplyTo = payload["replyToId"]?.toString();

      DateTime? incomingExpiresAt;
      final rawExpiresAt = payload["expiresAt"];

      if (rawExpiresAt is int) {
        incomingExpiresAt = DateTime.fromMillisecondsSinceEpoch(rawExpiresAt);
      } else if (_disappearingSeconds > 0) {
        incomingExpiresAt = timestamp.add(
          Duration(seconds: _disappearingSeconds),
        );
      }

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
        type: incomingType,
        status: MessageStatus.delivered,
        replyToId: incomingReplyTo == null || incomingReplyTo.isEmpty
            ? null
            : incomingReplyTo,
        expiresAt: incomingExpiresAt,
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
          _cacheMediaFor(message, text);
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
      final sharedKey = await _getOrDeriveSharedKey();

      final encrypted = await _encryptionService.encryptMessage(
        message: text,
        key: sharedKey,
      );

      messageStored = await _createAndSendMessage(
        encrypted: encrypted,
        type: MessageType.text,
        localDecryptedText: text,
      );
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

  /// Signs, stores, shows and sends one encrypted message of any type.
  Future<bool> _createAndSendMessage({
    required String encrypted,
    required MessageType type,
    required String localDecryptedText,
  }) async {
    final messageId = _uuid.v4();

    final timestampMs = DateTime.now().millisecondsSinceEpoch;

    final senderId = _currentUsername ?? "";

    final receiverId = widget.conversation.username;

    if (senderId.isEmpty) {
      throw Exception("Current username is unavailable.");
    }

    final password = SessionService.instance.password;

    if (password == null) {
      throw Exception("Identity locked.");
    }

    final signingKeyPair = await _accountService.getSigningKeyPair(password);

    final senderPublicKey = await signingKeyPair.extractPublicKey();

    final senderPubKeyBase64 = base64Encode(senderPublicKey.bytes);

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

    final timestamp = DateTime.fromMillisecondsSinceEpoch(timestampMs);

    final expiresAt = _disappearingSeconds > 0
        ? timestamp.add(Duration(seconds: _disappearingSeconds))
        : null;

    final newMessage = Message(
      id: messageId,
      conversationId: widget.conversation.id,
      sender: senderId,
      receiver: receiverId,
      encryptedText: encrypted,
      signature: signature,
      senderSigningPublicKey: senderPubKeyBase64,
      timestamp: timestamp,
      outgoing: true,
      type: type,
      status: MessageStatus.pending,
      replyToId: _replyToId,
      expiresAt: expiresAt,
    );

    _pendingMessages[messageId] = newMessage;

    _decryptedTexts[messageId] = localDecryptedText;

    _cacheMediaFor(newMessage, localDecryptedText);

    await _messageService.addMessage(newMessage);

    if (mounted && !_disposed) {
      setState(() {
        _messages.insert(0, newMessage);
        _replyToId = null;
      });
    }

    if (!_isP2PActive) {
      debugPrint("[Message] $messageId queued until P2P is open.");
      return true;
    }

    final sendSucceeded = await _sendPayload(_buildMessagePacket(newMessage));

    if (!sendSucceeded) {
      debugPrint(
        "[Message] $messageId not sent. Keeping it as pending.",
      );
      return true;
    }

    HapticFeedback.selectionClick();
    return true;
  }

  // ============================================================
  // PHOTO MESSAGES
  // ============================================================

  Future<void> _showPhotoSourceSheet() async {
    final l10n = AppLocalizations.of(context)!;

    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt_outlined),
              title: Text(l10n.camera),
              onTap: () => Navigator.of(sheetContext).pop(ImageSource.camera),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: Text(l10n.gallery),
              onTap: () => Navigator.of(sheetContext).pop(ImageSource.gallery),
            ),
          ],
        ),
      ),
    );

    if (source != null) {
      await _pickAndSendPhoto(source);
    }
  }

  Future<void> _pickAndSendPhoto(ImageSource source) async {
    final l10n = AppLocalizations.of(context)!;

    try {
      final picked = await _imagePicker.pickImage(
        source: source,
        maxWidth: 1280,
        maxHeight: 1280,
        imageQuality: 70,
      );

      if (picked == null) return;

      final bytes = await picked.readAsBytes();

      if (bytes.isEmpty) return;

      if (bytes.length > _maxPhotoBytes) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.mediaTooLarge)),
        );
        return;
      }

      final envelope = jsonEncode({
        'type': 'image',
        'data': base64Encode(bytes),
      });

      final sharedKey = await _getOrDeriveSharedKey();

      final encrypted = await _encryptionService.encryptMessage(
        message: envelope,
        key: sharedKey,
      );

      await _createAndSendMessage(
        encrypted: encrypted,
        type: MessageType.image,
        localDecryptedText: envelope,
      );
    } catch (e) {
      debugPrint("[Photo] Send failed: $e");

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.photoSendFailed)),
      );
    }
  }

  // ============================================================
  // VOICE MESSAGES
  // ============================================================

  Future<void> _toggleVoiceRecording() async {
    if (_isRecording) {
      await _stopVoiceRecordingAndSend();
      return;
    }

    final l10n = AppLocalizations.of(context)!;

    try {
      final hasPermission = await _recorder.hasPermission(request: true);

      if (!hasPermission) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.micPermissionDenied)),
        );
        return;
      }

      final dir = await getTemporaryDirectory();

      final path =
          '${dir.path}/crypt_voice_${DateTime.now().millisecondsSinceEpoch}.m4a';

      await _recorder.start(
        const RecordConfig(
          encoder: AudioEncoder.aacLc,
          bitRate: 64000,
          sampleRate: 44100,
          numChannels: 1,
        ),
        path: path,
      );

      if (!mounted) return;

      setState(() {
        _isRecording = true;
        _recordStartedAt = DateTime.now();
        _recordElapsed = Duration.zero;
      });

      _recordTimer?.cancel();
      _recordTimer = Timer.periodic(const Duration(seconds: 1), (_) {
        if (!mounted || !_isRecording || _recordStartedAt == null) return;

        final elapsedNow = DateTime.now().difference(_recordStartedAt!);

        if (elapsedNow >= _maxVoiceDuration) {
          unawaited(_stopVoiceRecordingAndSend());
          return;
        }

        setState(() {
          _recordElapsed = elapsedNow;
        });
      });
    } catch (e) {
      debugPrint("[Voice] Recording failed: $e");

      if (!mounted) return;

      setState(() {
        _isRecording = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.voiceRecordingFailed)),
      );
    }
  }

  Future<void> _stopVoiceRecordingAndSend() async {
    final l10n = AppLocalizations.of(context)!;

    _recordTimer?.cancel();
    _recordTimer = null;

    final elapsed = _recordStartedAt == null
        ? _recordElapsed
        : DateTime.now().difference(_recordStartedAt!);

    String? path;

    try {
      path = await _recorder.stop();
    } catch (_) {}

    if (mounted) {
      setState(() {
        _isRecording = false;
        _recordElapsed = Duration.zero;
        _recordStartedAt = null;
      });
    }

    if (path == null || path.isEmpty) return;

    final file = File(path);

    try {
      final bytes = await file.readAsBytes();

      if (bytes.isEmpty || elapsed.inMilliseconds < 500) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.voiceTooShort)),
        );
        return;
      }

      final envelope = jsonEncode({
        'type': 'voice',
        'data': base64Encode(bytes),
        'durationMs': elapsed.inMilliseconds,
      });

      final sharedKey = await _getOrDeriveSharedKey();

      final encrypted = await _encryptionService.encryptMessage(
        message: envelope,
        key: sharedKey,
      );

      await _createAndSendMessage(
        encrypted: encrypted,
        type: MessageType.voice,
        localDecryptedText: envelope,
      );
    } catch (e) {
      debugPrint("[Voice] Send failed: $e");

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.voiceRecordingFailed)),
      );
    } finally {
      try {
        if (await file.exists()) await file.delete();
      } catch (_) {}
    }
  }

  Future<void> _deletePlaybackTempFile() async {
    final path = _playbackTempPath;
    _playbackTempPath = null;

    if (path == null || path.isEmpty) return;

    try {
      final file = File(path);
      if (await file.exists()) await file.delete();
    } catch (_) {}
  }

  /// Removes plain-text voice copies this chat may have left in the temporary
  /// folder, for example if the app was closed during playback.
  Future<void> _cleanupLeftoverTempMedia() async {
    await _deletePlaybackTempFile();

    try {
      final dir = await getTemporaryDirectory();

      await for (final entity in dir.list()) {
        if (entity is! File) continue;

        final name = entity.uri.pathSegments.last;

        if (name.startsWith('crypt_play_') ||
            name.startsWith('crypt_voice_')) {
          try {
            await entity.delete();
          } catch (_) {}
        }
      }
    } catch (_) {}
  }

  Future<void> _toggleVoicePlayback(Message message) async {
    final l10n = AppLocalizations.of(context)!;

    if (_playingMessageId == message.id) {
      await _audioPlayer.stop();
      await _deletePlaybackTempFile();

      if (mounted) {
        setState(() {
          _playingMessageId = null;
        });
      }
      return;
    }

    final bytes = _voiceBytesFor(message);

    if (bytes == null || bytes.isEmpty) return;

    try {
      await _audioPlayer.stop();
      await _deletePlaybackTempFile();

      final dir = await getTemporaryDirectory();

      final file = File('${dir.path}/crypt_play_${message.id}.m4a');

      await file.writeAsBytes(bytes, flush: true);

      _playbackTempPath = file.path;

      await _audioPlayer.setSourceDeviceFile(file.path);
      await _audioPlayer.resume();

      if (mounted) {
        setState(() {
          _playingMessageId = message.id;
        });
      }
    } catch (e) {
      await _audioPlayer.stop().catchError((_) {});
      await _deletePlaybackTempFile();

      debugPrint("[Voice] Playback failed: $e");

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.voicePlaybackFailed)),
      );
    }
  }

  // ============================================================
  // SAFETY NUMBER / CONTACT VERIFICATION
  //
  // The signaling server is not trusted, so a person in the middle could try
  // to hand each side different public keys. Comparing the safety number in
  // person confirms both phones hold the same keys. Marking the contact as
  // verified is only a local note after that comparison.
  // ============================================================

  /// Computes the safety number for this conversation on this device.
  Future<String?> _computeSafetyNumber() async {
    final myUsername =
        _currentUsername ?? await _accountService.getUsername() ?? "";
    final mySigningKey =
        await _accountService.getPublicSigningKey() ?? "";
    final myEncryptionKey =
        await _accountService.getPublicEncryptionKey() ?? "";

    if (myUsername.isEmpty ||
        mySigningKey.isEmpty ||
        myEncryptionKey.isEmpty ||
        widget.conversation.publicSigningKey.isEmpty ||
        widget.conversation.publicEncryptionKey.isEmpty) {
      return null;
    }

    return SafetyNumberService.generate(
      myUsername: myUsername,
      mySigningKey: mySigningKey,
      myEncryptionKey: myEncryptionKey,
      peerUsername: widget.conversation.username,
      peerSigningKey: widget.conversation.publicSigningKey,
      peerEncryptionKey: widget.conversation.publicEncryptionKey,
    );
  }

  Future<void> _markVerified(bool value) async {
    await _conversationService.updateConversation(
      widget.conversation.copyWith(verified: value),
    );

    if (mounted && !_disposed) {
      setState(() {
        _isVerified = value;
      });
    }
  }

  Future<void> _showSafetyNumberDialog() async {
    final l10n = AppLocalizations.of(context)!;

    final safetyNumber = await _computeSafetyNumber();

    if (!mounted) return;

    if (safetyNumber == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.safetyNumberUnavailable)),
      );
      return;
    }

    // Already verified: offer to remove the mark.
    if (_isVerified) {
      final remove = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(l10n.safetyNumberTitle),
          content: Text(l10n.safetyNumberVerifiedBadge),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(l10n.safetyNumberMarkUnverified),
            ),
          ],
        ),
      );

      if (remove == true) {
        await _markVerified(false);
      }

      return;
    }

    // Not verified yet. Try an automatic check between the two phones.
    if (!_isP2PActive) {
      await showDialog<void>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(l10n.safetyNumberTitle),
          content: const Text(
            "Connect to the other phone first. The safety check runs "
            "automatically once both phones are online.",
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(l10n.ok),
            ),
          ],
        ),
      );
      return;
    }

    // Show a progress dialog while the two phones compare their keys.
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.safetyNumberTitle),
        content: Row(
          children: const [
            SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(strokeWidth: 2.5),
            ),
            SizedBox(width: 16),
            Expanded(child: Text("Checking security...")),
          ],
        ),
      ),
    );

    _verifyCompleter = Completer<bool>();

    final sent = await _sendPayload(
      <String, dynamic>{
        "type": "verify_keys",
        "safetyNumber": safetyNumber,
      },
      showConnectionError: false,
    );

    bool match = false;

    if (sent) {
      try {
        match = await _verifyCompleter!.future.timeout(
          const Duration(seconds: 10),
        );
      } catch (_) {
        match = false;
      }
    }

    _verifyCompleter = null;

    if (mounted) {
      Navigator.of(context).pop();
    }

    if (!mounted || _disposed) return;

    if (match) {
      await _markVerified(true);

      if (!mounted) return;

      await showDialog<void>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(l10n.safetyNumberTitle),
          content: const Text("Secured and trusted."),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(l10n.ok),
            ),
          ],
        ),
      );
    } else {
      await showDialog<void>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(l10n.safetyNumberTitle),
          content: const Text(
            "Could not verify. Make sure both phones are online and try "
            "again.",
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(l10n.ok),
            ),
          ],
        ),
      );
    }
  }

  // ============================================================
  // CONTACT VERIFICATION HANDSHAKE
  //
  // Both phones compute the same safety number from the same keys. When one
  // phone asks for a check, the other answers with its own number and both
  // mark the contact as trusted only when the two numbers match.
  // ============================================================

  Future<void> _handleIncomingVerify(Map<String, dynamic> payload) async {
    final peerNumber = payload["safetyNumber"]?.toString() ?? "";

    final myNumber = await _computeSafetyNumber();

    if (myNumber == null) return;

    final match = peerNumber == myNumber && peerNumber.isNotEmpty;

    await _sendPayload(
      <String, dynamic>{
        "type": "verify_keys_result",
        "match": match,
      },
      showConnectionError: false,
    );

    if (match) {
      await _markVerified(true);
    }
  }

  Future<void> _handleVerifyResult(Map<String, dynamic> payload) async {
    final match = payload["match"] == true;

    final completer = _verifyCompleter;

    if (completer != null && !completer.isCompleted) {
      completer.complete(match);
    }

    if (match) {
      await _markVerified(true);
    }
  }

  // ============================================================
  // MESSAGE ACTIONS: COPY, REPLY, REACT, DELETE
  // ============================================================

  Future<void> _showMessageActions(Message message) async {
    final l10n = AppLocalizations.of(context)!;

    final action = await showModalBottomSheet<String>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (message.type == MessageType.text)
              ListTile(
                leading: const Icon(Icons.copy),
                title: Text(l10n.copy),
                onTap: () => Navigator.of(sheetContext).pop('copy'),
              ),
            ListTile(
              leading: const Icon(Icons.reply),
              title: Text(l10n.reply),
              onTap: () => Navigator.of(sheetContext).pop('reply'),
            ),
            ListTile(
              leading: const Icon(Icons.emoji_emotions_outlined),
              title: Text(l10n.react),
              onTap: () => Navigator.of(sheetContext).pop('react'),
            ),
            ListTile(
              leading: const Icon(Icons.delete_outline),
              title: Text(l10n.delete),
              onTap: () => Navigator.of(sheetContext).pop('delete'),
            ),
          ],
        ),
      ),
    );

    switch (action) {
      case 'copy':
        final text = _decryptedTexts[message.id];
        if (text != null) {
          await Clipboard.setData(ClipboardData(text: text));
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(l10n.copiedToClipboard)),
            );
          }
        }
        break;
      case 'reply':
        setState(() {
          _replyToId = message.id;
        });
        break;
      case 'react':
        await _showReactionPicker(message);
        break;
      case 'delete':
        await _deleteMessage(message);
        break;
    }
  }

  Future<void> _showReactionPicker(Message message) async {
    const emojis = ['👍', '❤️', '😂', '😮', '😢', '🙏'];

    final emoji = await showDialog<String>(
      context: context,
      builder: (dialogContext) => SimpleDialog(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Wrap(
              spacing: 8,
              children: emojis
                  .map(
                    (e) => IconButton(
                      iconSize: 28,
                      onPressed: () => Navigator.of(dialogContext).pop(e),
                      icon: Text(e),
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
      ),
    );

    if (emoji != null) {
      await _applyReaction(message, emoji);
    }
  }

  // ============================================================
  // SIGNED CONTROL MESSAGES
  //
  // Reactions, deletes and blacklist sync travel over the same data channel
  // as chat messages. Each one is signed with the sender's Ed25519 key and
  // carries a timestamp, so the peer can reject a forged or old copy.
  // ============================================================

  static const int _maxControlAgeMs = 5 * 60 * 1000;
  static const int _maxControlFutureMs = 60 * 1000;

  Future<Map<String, dynamic>> _signControlPayload(
    Map<String, dynamic> fields,
  ) async {
    final password = SessionService.instance.password;

    if (password == null) {
      throw Exception("Identity locked.");
    }

    final signingKeyPair = await _accountService.getSigningKeyPair(password);

    final publicKey = await signingKeyPair.extractPublicKey();

    final signature = await _signatureService.signMessage(
      privateKey: signingKeyPair,
      payloadData: fields,
    );

    return <String, dynamic>{
      ...fields,
      "senderSigningPublicKey": base64Encode(publicKey.bytes),
      "signature": signature,
    };
  }

  bool _isControlTimestampFresh(Object? rawTimestamp) {
    if (rawTimestamp is! int) return false;

    final now = DateTime.now().millisecondsSinceEpoch;
    final age = now - rawTimestamp;

    return age >= -_maxControlFutureMs && age <= _maxControlAgeMs;
  }

  Future<bool> _verifyControlPayload({
    required Map<String, dynamic> payload,
    required Map<String, dynamic> fields,
  }) async {
    final publicKey = payload["senderSigningPublicKey"]?.toString() ?? "";
    final signature = payload["signature"]?.toString() ?? "";

    if (publicKey.isEmpty || signature.isEmpty) return false;

    if (publicKey != widget.conversation.publicSigningKey) return false;

    try {
      return await _signatureService.verifyMessage(
        base64Signature: signature,
        payloadData: fields,
        senderPublicKey: SimplePublicKey(
          base64Decode(publicKey),
          type: KeyPairType.ed25519,
        ),
      );
    } catch (_) {
      return false;
    }
  }

  Future<void> _applyReaction(Message message, String emoji) async {
    final me = _currentUsername;

    if (me == null || me.isEmpty) return;

    final reactions = Map<String, String>.from(message.reactions);

    if (reactions[me] == emoji) {
      reactions.remove(me);
    } else {
      reactions[me] = emoji;
    }

    final updated = message.copyWith(reactions: reactions);

    try {
      await _messageService.updateMessage(updated);

      if (mounted && !_disposed) {
        setState(() {
          final index = _messages.indexWhere((m) => m.id == message.id);
          if (index != -1) _messages[index] = updated;
        });
      }

      final signed = await _signControlPayload(<String, dynamic>{
        "type": "reaction",
        "id": message.id,
        "emoji": reactions[me] ?? "",
        "sender": me,
        "timestamp": DateTime.now().millisecondsSinceEpoch,
      });

      await _sendPayload(signed, showConnectionError: false);
    } catch (e) {
      debugPrint("[Reaction] Failed: $e");
    }
  }

  Future<void> _handleIncomingReaction(Map<String, dynamic> payload) async {
    final id = payload["id"]?.toString();
    final emoji = payload["emoji"]?.toString() ?? "";
    final sender = payload["sender"]?.toString();
    final timestamp = payload["timestamp"];

    if (id == null || id.isEmpty) return;
    if (sender != widget.conversation.username) return;

    if (!_isControlTimestampFresh(timestamp)) {
      debugPrint("[Security] Rejected stale reaction.");
      return;
    }

    final verified = await _verifyControlPayload(
      payload: payload,
      fields: <String, dynamic>{
        "type": "reaction",
        "id": id,
        "emoji": emoji,
        "sender": sender,
        "timestamp": timestamp,
      },
    );

    if (!verified) {
      debugPrint("[Security] Rejected unsigned reaction.");
      return;
    }

    try {
      final all = await _messageService.getMessages(widget.conversation.id);
      final index = all.indexWhere((m) => m.id == id);

      if (index == -1) return;

      final reactions = Map<String, String>.from(all[index].reactions);

      if (emoji.isEmpty) {
        reactions.remove(sender);
      } else {
        reactions[sender!] = emoji;
      }

      final updated = all[index].copyWith(reactions: reactions);

      await _messageService.updateMessage(updated);

      if (mounted && !_disposed) {
        setState(() {
          final uiIndex = _messages.indexWhere((m) => m.id == id);
          if (uiIndex != -1) _messages[uiIndex] = updated;
        });
      }
    } catch (e) {
      debugPrint("[Reaction] Incoming failed: $e");
    }
  }

  Future<void> _deleteMessage(Message message) async {
    try {
      await _messageService.deleteMessage(message);

      _pendingMessages.remove(message.id);
      _decryptedTexts.remove(message.id);
      _imageCache.remove(message.id);
      _failedDecryptions.remove(message.id);

      if (mounted && !_disposed) {
        setState(() {
          _messages.removeWhere((m) => m.id == message.id);
          if (_replyToId == message.id) _replyToId = null;
        });
      }

      final me = _currentUsername ?? "";

      if (me.isNotEmpty) {
        final signed = await _signControlPayload(<String, dynamic>{
          "type": "delete_message",
          "id": message.id,
          "sender": me,
          "timestamp": DateTime.now().millisecondsSinceEpoch,
        });

        await _sendPayload(signed, showConnectionError: false);
      }
    } catch (e) {
      debugPrint("[Delete] Failed: $e");
    }
  }

  Future<void> _handleIncomingDelete(Map<String, dynamic> payload) async {
    final id = payload["id"]?.toString();
    final sender = payload["sender"]?.toString();
    final timestamp = payload["timestamp"];

    if (id == null || id.isEmpty) return;
    if (sender != widget.conversation.username) return;

    if (!_isControlTimestampFresh(timestamp)) {
      debugPrint("[Security] Rejected stale delete request.");
      return;
    }

    final verified = await _verifyControlPayload(
      payload: payload,
      fields: <String, dynamic>{
        "type": "delete_message",
        "id": id,
        "sender": sender,
        "timestamp": timestamp,
      },
    );

    if (!verified) {
      debugPrint("[Security] Rejected unsigned delete request.");
      return;
    }

    try {
      final all = await _messageService.getMessages(widget.conversation.id);
      final index = all.indexWhere((m) => m.id == id);

      if (index == -1) return;

      await _messageService.deleteMessage(all[index]);

      _pendingMessages.remove(id);
      _decryptedTexts.remove(id);
      _imageCache.remove(id);
      _failedDecryptions.remove(id);

      if (mounted && !_disposed) {
        setState(() {
          _messages.removeWhere((m) => m.id == id);
          if (_replyToId == id) _replyToId = null;
        });
      }
    } catch (e) {
      debugPrint("[Delete] Incoming failed: $e");
    }
  }

  // ============================================================
  // VOICE AND VIDEO CALLS
  // ============================================================

  Future<void> _startCall(bool video) async {
    final l10n = AppLocalizations.of(context)!;
    final call = CallService.instance;

    if (call.isActive) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.callInProgress)),
      );
      return;
    }

    try {
      await call.ensureListening();

      await call.startCall(
        username: widget.conversation.username,
        video: video,
      );

      if (!call.isActive || !mounted) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(call.errorMessage ?? l10n.callFailed)),
          );
        }
        return;
      }

      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => CallPage(
            peerUsername: widget.conversation.username,
            isVideo: video,
          ),
        ),
      );

      if (!mounted) return;

      final reason = call.endReason;
      call.clearEndReason();

      if (reason == 'no_answer' || reason == 'declined') {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              reason == 'declined' ? l10n.callDeclined : l10n.callNoAnswer,
            ),
          ),
        );
      }
    } catch (e) {
      debugPrint("[Call] Start failed: $e");

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.callFailed)),
      );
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
      final me = _currentUsername;

      if (me == null || me.isEmpty) return;

      final blacklist = await _messageService.getBlacklist();

      if (blacklist.isEmpty) return;

      final signed = await _signControlPayload(<String, dynamic>{
        "type": "gossip_blacklist",
        "blacklist": blacklist,
        "sender": me,
        "timestamp": DateTime.now().millisecondsSinceEpoch,
      });

      await _sendPayload(signed, showConnectionError: false);
    } catch (e) {
      debugPrint("[Gossip] Sync failed: $e");
    }
  }

  Future<void> _handleIncomingGossip(Map<String, dynamic> payload) async {
    final incomingData = payload["blacklist"];
    final sender = payload["sender"]?.toString();
    final timestamp = payload["timestamp"];

    if (incomingData is! List) {
      return;
    }

    if (sender != widget.conversation.username) {
      debugPrint("[Security] Rejected gossip from unexpected sender.");
      return;
    }

    if (!_isControlTimestampFresh(timestamp)) {
      debugPrint("[Security] Rejected stale gossip.");
      return;
    }

    final verified = await _verifyControlPayload(
      payload: payload,
      fields: <String, dynamic>{
        "type": "gossip_blacklist",
        "blacklist": incomingData,
        "sender": sender,
        "timestamp": timestamp,
      },
    );

    if (!verified) {
      debugPrint("[Security] Rejected unsigned gossip.");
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

    _disappearingTimer?.cancel();
    _disappearingTimer = null;

    _recordTimer?.cancel();
    _recordTimer = null;

    _audioCompleteSubscription?.cancel();
    _audioCompleteSubscription = null;

    unawaited(_audioPlayer.dispose());
    unawaited(_recorder.dispose());

    unawaited(_cleanupLeftoverTempMedia());

    _searchController.dispose();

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
    _cachedLegacySharedKey = null;
    _legacyKeyDerivation = null;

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

  // ============================================================
  // MESSAGE BUBBLE
  // ============================================================

  String _replyPreviewText(String? id, AppLocalizations l10n) {
    if (id == null) return '';

    final index = _messages.indexWhere((m) => m.id == id);

    if (index == -1) return l10n.replyUnavailable;

    final message = _messages[index];
    final preview = _mediaPreview(message, l10n);

    return preview.isEmpty ? l10n.replyUnavailable : preview;
  }

  Widget _buildReactionRow(Message message) {
    final counts = <String, int>{};

    for (final emoji in message.reactions.values) {
      counts[emoji] = (counts[emoji] ?? 0) + 1;
    }

    if (counts.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Wrap(
        spacing: 4,
        runSpacing: 4,
        children: counts.entries
            .map(
              (entry) => Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 6,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: Colors.black26,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  entry.value > 1
                      ? '${entry.key} ${entry.value}'
                      : entry.key,
                  style: const TextStyle(fontSize: 12, color: Colors.white),
                ),
              ),
            )
            .toList(),
      ),
    );
  }

  void _showFullImage(Uint8List bytes) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => Dialog(
        backgroundColor: Colors.black,
        insetPadding: const EdgeInsets.all(8),
        child: Stack(
          children: [
            InteractiveViewer(
              child: Center(
                child: Image.memory(bytes, fit: BoxFit.contain),
              ),
            ),
            Positioned(
              top: 4,
              right: 4,
              child: IconButton(
                icon: const Icon(Icons.close, color: Colors.white),
                onPressed: () => Navigator.of(dialogContext).pop(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMessageBubble(Message message, AppLocalizations l10n) {
    final decryptedText = _decryptedTexts[message.id];
    final isPlaying = _playingMessageId == message.id;
    final imageBytes =
        message.type == MessageType.image ? _imageBytesFor(message) : null;

    return Align(
      alignment:
          message.outgoing ? Alignment.centerRight : Alignment.centerLeft,
      child: GestureDetector(
        onLongPress: () => _showMessageActions(message),
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 4),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          constraints: BoxConstraints(
            maxWidth: MediaQuery.of(context).size.width * 0.78,
          ),
          decoration: BoxDecoration(
            color: message.outgoing ? Colors.blueAccent : Colors.grey.shade800,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (message.replyToId != null)
                Container(
                  margin: const EdgeInsets.only(bottom: 6),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black26,
                    borderRadius: BorderRadius.circular(8),
                    border: const Border(
                      left: BorderSide(color: Colors.white54, width: 2),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.reply,
                        size: 12,
                        color: Colors.white70,
                      ),
                      const SizedBox(width: 4),
                      Flexible(
                        child: Text(
                          _replyPreviewText(message.replyToId, l10n),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 11,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              if (_failedDecryptions.contains(message.id))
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
              else if (decryptedText == null)
                const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              else if (message.type == MessageType.image)
                imageBytes == null
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : GestureDetector(
                        onTap: () => _showFullImage(imageBytes),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.memory(
                            imageBytes,
                            width: 220,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) => const Text(
                              'Photo',
                              style: TextStyle(color: Colors.white70),
                            ),
                          ),
                        ),
                      )
              else if (message.type == MessageType.voice)
                InkWell(
                  onTap: () => _toggleVoicePlayback(message),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        isPlaying ? Icons.stop_circle : Icons.play_circle_fill,
                        color: Colors.white,
                        size: 34,
                      ),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.voiceMessage,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            _formatVoiceDuration(_voiceDurationMsFor(message)),
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                )
              else
                Text(
                  decryptedText,
                  style: const TextStyle(color: Colors.white),
                ),
              _buildReactionRow(message),
              if (message.outgoing) ...[
                const SizedBox(height: 2),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (message.expiresAt != null) ...[
                      const Icon(
                        Icons.timer_outlined,
                        size: 12,
                        color: Colors.white70,
                      ),
                      const SizedBox(width: 3),
                    ],
                    Icon(
                      message.status == MessageStatus.read ||
                              message.status == MessageStatus.delivered
                          ? Icons.done_all
                          : Icons.done,
                      size: 14,
                      color: message.status == MessageStatus.read
                          ? Colors.lightBlueAccent
                          : Colors.white70,
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildReplyBanner(AppLocalizations l10n) {
    if (_replyToId == null) return const SizedBox.shrink();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      color: Colors.black26,
      child: Row(
        children: [
          const Icon(Icons.reply, size: 16),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  l10n.replyingTo,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  _replyPreviewText(_replyToId, l10n),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 12),
                ),
              ],
            ),
          ),
          IconButton(
            visualDensity: VisualDensity.compact,
            icon: const Icon(Icons.close, size: 18),
            onPressed: () {
              setState(() {
                _replyToId = null;
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _buildInputBar(AppLocalizations l10n) {
    return SafeArea(
      top: false,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildReplyBanner(l10n),
          Padding(
            padding: const EdgeInsets.all(8),
            child: _isRecording
                ? Row(
                    children: [
                      const Icon(Icons.fiber_manual_record, color: Colors.red),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          '${l10n.recording} ${_formatVoiceDuration(_recordElapsed.inMilliseconds)}',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                      IconButton(
                        tooltip: l10n.stopRecording,
                        icon: const Icon(Icons.send),
                        onPressed: _toggleVoiceRecording,
                      ),
                    ],
                  )
                : Row(
                    children: [
                      IconButton(
                        tooltip: l10n.photoMessage,
                        icon: const Icon(Icons.photo_camera_outlined),
                        onPressed: _showPhotoSourceSheet,
                      ),
                      IconButton(
                        tooltip: l10n.voiceMessage,
                        icon: const Icon(Icons.mic),
                        onPressed: _toggleVoiceRecording,
                      ),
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
                      const SizedBox(width: 4),
                      IconButton(
                        icon: const Icon(Icons.send),
                        onPressed: _sendMessage,
                      ),
                    ],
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
        title: _isSearching
            ? TextField(
                controller: _searchController,
                autofocus: true,
                decoration: InputDecoration(
                  hintText: l10n.searchMessagesHint,
                  border: InputBorder.none,
                ),
                onChanged: (value) {
                  setState(() {
                    _searchQuery = value;
                  });
                },
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    widget.conversation.username,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        _isP2PActive ? Icons.lock : Icons.lock_outline,
                        size: 12,
                        color: _isP2PActive
                            ? Colors.green
                            : _connectionFailed
                            ? Colors.red
                            : Colors.orange,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        _isP2PActive
                            ? l10n.p2p
                            : _connectionFailed
                            ? l10n.connectionFailed
                            : l10n.connecting,
                        style: const TextStyle(fontSize: 10),
                      ),
                    ],
                  ),
                ],
              ),
        actions: [
          IconButton(
            visualDensity: VisualDensity.compact,
            tooltip: l10n.safetyNumberTitle,
            icon: Icon(
              _isVerified
                  ? Icons.verified_user
                  : Icons.verified_user_outlined,
              color: _isVerified ? Colors.green : null,
            ),
            onPressed: _showSafetyNumberDialog,
          ),
          IconButton(
            visualDensity: VisualDensity.compact,
            tooltip: l10n.searchMessagesHint,
            icon: Icon(_isSearching ? Icons.close : Icons.search),
            onPressed: () {
              setState(() {
                _isSearching = !_isSearching;
                if (!_isSearching) {
                  _searchController.clear();
                  _searchQuery = '';
                }
              });
            },
          ),
          IconButton(
            visualDensity: VisualDensity.compact,
            tooltip: l10n.disappearingMessages,
            icon: Icon(
              _disappearingSeconds > 0
                  ? Icons.timer
                  : Icons.timer_outlined,
            ),
            onPressed: _showDisappearingDialog,
          ),
          IconButton(
            visualDensity: VisualDensity.compact,
            tooltip: l10n.voiceCall,
            icon: const Icon(Icons.call),
            onPressed: () => _startCall(false),
          ),
          IconButton(
            visualDensity: VisualDensity.compact,
            tooltip: l10n.videoCall,
            icon: const Icon(Icons.videocam),
            onPressed: () => _startCall(true),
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
                    : _visibleMessages.isEmpty
                    ? Center(
                        child: Text(
                          _messages.isEmpty
                              ? l10n.noMessagesYet
                              : l10n.noMessagesMatchSearch,
                        ),
                      )
                    : ListView.builder(
                        controller: _scrollController,
                        reverse: true,
                        padding: const EdgeInsets.all(12),
                        itemCount: _visibleMessages.length,
                        itemBuilder: (context, index) {
                          final message = _visibleMessages[index];

                          return _buildMessageBubble(message, l10n);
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
          _buildInputBar(l10n),
        ],
      ),
    );
  }
}
