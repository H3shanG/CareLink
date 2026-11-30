import 'package:flutter/foundation.dart';

import '../../auth/services/auth_service.dart';
import 'message_repository.dart';

/// Keeps messages in memory for the UI and mirrors every sent message
/// to Firestore (collection: messages) in the background.
class MessageStore {
  static final Map<String, List<String>> _messages = {};
  static final MessageRepository _repo = MessageRepository();

  static List<String> getMessages(String conversation) {
    return _messages.putIfAbsent(conversation, () => []);
  }

  static void sendMessage(
    String conversation,
    String message,
  ) {
    getMessages(conversation).add(message);

    if (AuthService.currentUserId != null) {
      _repo.saveMessage(conversation, message).catchError((Object e) {
        debugPrint('Saving message failed: $e');
      });
    }
  }

  /// Replaces the in-memory messages with the signed-in user's saved ones.
  static Future<void> loadFromFirestore() async {
    try {
      final saved = await _repo.loadMyMessages();
      _messages
        ..clear()
        ..addAll(saved);
    } catch (e) {
      debugPrint('Loading messages failed: $e');
    }
  }
}