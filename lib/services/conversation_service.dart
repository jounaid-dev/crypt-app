import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/conversation.dart';
import 'hive_storage_service.dart';

class ConversationService {
  static const String _storageKey = "conversations";

  /// Reads the conversation list from the encrypted local store.
  ///
  /// The list used to live in SharedPreferences as plain text, which left
  /// contact names and message previews readable on a device with root or a
  /// backup copy. It now lives in the same AES-encrypted Hive box as the
  /// messages. A list written by an older build is moved over once and the
  /// plain-text copy is removed.
  Future<List<String>> _readRawEntries() async {
    // Older builds always wrote the list to SharedPreferences, so a non-empty
    // plain-text copy there is the newest data. Move it into encrypted Hive
    // storage and remove the plain-text copy.
    try {
      final prefs = await SharedPreferences.getInstance();
      final legacy = prefs.getStringList(_storageKey) ?? [];

      if (legacy.isNotEmpty) {
        await _writeRawEntries(legacy);
        await _clearPlaintextCopy();

        return legacy;
      }
    } catch (e) {
      debugPrint("[Conversations] Plain-text migration failed: $e");
    }

    final hiveString = HiveStorageService.getString(_storageKey);

    if (hiveString != null && hiveString.isNotEmpty) {
      try {
        final decoded = jsonDecode(hiveString);

        if (decoded is List) {
          return decoded
              .map((entry) => entry is String ? entry : jsonEncode(entry))
              .toList();
        }
      } catch (e) {
        debugPrint("[Conversations] Unreadable encrypted list: $e");
      }
    }

    // The first-start migration in HiveStorageService may have copied the old
    // SharedPreferences entry into Hive as a string list.
    final hiveList = HiveStorageService.getStringList(_storageKey);

    if (hiveList != null && hiveList.isNotEmpty) {
      await _writeRawEntries(hiveList);
      await _clearPlaintextCopy();

      return hiveList;
    }

    return [];
  }

  Future<void> _writeRawEntries(List<String> entries) async {
    await HiveStorageService.setString(_storageKey, jsonEncode(entries));
  }

  Future<void> _clearPlaintextCopy() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      if (prefs.containsKey(_storageKey)) {
        await prefs.remove(_storageKey);
      }
    } catch (_) {}
  }

  Future<List<Conversation>> getConversations() async {
    final data = await _readRawEntries();

    // Decode defensively, one record at a time.
    //
    // A single damaged or older-format entry used to throw out of this method,
    // and every caller (the home list, contact checks, scan) inherited it. On
    // the home page that meant the loading spinner never went away and no
    // chat could be opened again. Skipping the bad record keeps the rest of
    // the conversations usable.
    final conversations = <Conversation>[];

    for (final entry in data) {
      try {
        final decoded = jsonDecode(entry);

        if (decoded is! Map) {
          continue;
        }

        conversations.add(
          Conversation.fromJson(
            Map<String, dynamic>.from(decoded),
          ),
        );
      } catch (e) {
        debugPrint("[Conversations] Skipping unreadable record: $e");
      }
    }

    conversations.sort((a, b) => b.lastMessageAt.compareTo(a.lastMessageAt));

    return conversations;
  }

  // NEW: Find an existing conversation by the peer's public encryption key.
  Future<Conversation?> findConversationByPublicKey(
    String publicEncryptionKey,
  ) async {
    final conversations = await getConversations();

    try {
      return conversations.firstWhere(
        (c) => c.publicEncryptionKey == publicEncryptionKey,
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> saveConversations(List<Conversation> conversations) async {
    await _writeRawEntries(
      conversations.map((e) => jsonEncode(e.toJson())).toList(),
    );

    // Remove any plain-text copy left by an older build.
    await _clearPlaintextCopy();
  }

  Future<bool> addConversation(Conversation conversation) async {
    final conversations = await getConversations();

    final exists = conversations.any(
      (c) => c.publicEncryptionKey == conversation.publicEncryptionKey,
    );

    if (exists) {
      return false;
    }

    conversations.add(conversation);

    await saveConversations(conversations);

    return true;
  }

  Future<void> deleteConversation(String conversationId) async {
    final conversations = await getConversations();

    conversations.removeWhere((c) => c.id == conversationId);

    await saveConversations(conversations);
  }

  Future<bool> updateConversation(Conversation conversation) async {
    final conversations = await getConversations();

    var index = conversations.indexWhere((c) => c.id == conversation.id);

    if (index == -1) {
      // A chat is identified by its pair of public keys. A record written by
      // an older build can carry a different id, and returning false here
      // made a scan look like it had failed when the contact was already
      // stored under its key.
      index = conversations.indexWhere(
        (c) =>
            conversation.publicEncryptionKey.isNotEmpty &&
            c.publicEncryptionKey == conversation.publicEncryptionKey,
      );
    }

    if (index == -1) {
      return false;
    }

    conversations[index] = conversation;

    await saveConversations(conversations);

    return true;
  }

  Future<void> updateLastMessage({
    required String conversationId,
    required String lastMessage,
  }) async {
    final conversations = await getConversations();

    final index = conversations.indexWhere((c) => c.id == conversationId);

    if (index == -1) {
      return;
    }

    final current = conversations[index];

    conversations[index] = current.copyWith(
      lastMessage: lastMessage,
      lastMessageAt: DateTime.now(),
    );

    await saveConversations(conversations);
  }

  Future<void> increaseUnread(String conversationId) async {
    final conversations = await getConversations();

    final index = conversations.indexWhere((c) => c.id == conversationId);

    if (index == -1) {
      return;
    }

    final current = conversations[index];

    conversations[index] = current.copyWith(
      unreadCount: current.unreadCount + 1,
    );

    await saveConversations(conversations);
  }

  Future<void> clearUnread(String conversationId) async {
    final conversations = await getConversations();

    final index = conversations.indexWhere((c) => c.id == conversationId);

    if (index == -1) {
      return;
    }

    final current = conversations[index];

    conversations[index] = current.copyWith(unreadCount: 0);

    await saveConversations(conversations);
  }
}
