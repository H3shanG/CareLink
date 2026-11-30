import 'package:cloud_firestore/cloud_firestore.dart';

import '../../auth/services/auth_service.dart';

class MessageRepository {
  final CollectionReference<Map<String, dynamic>> _col =
      FirebaseFirestore.instance.collection('messages');

  Future<void> saveMessage(String conversation, String text) async {
    final uid = AuthService.requireUserId();
    await _col.add({
      'userId': uid,
      'conversation': conversation,
      'text': text,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  /// All of the signed-in user's messages, grouped by conversation,
  /// oldest first.
  Future<Map<String, List<String>>> loadMyMessages() async {
    final uid = AuthService.currentUserId;
    if (uid == null) return {};

    final snap = await _col.where('userId', isEqualTo: uid).get();
    final docs = snap.docs.toList()
      ..sort((a, b) {
        final ta = (a.data()['createdAt'] as Timestamp?)?.toDate();
        final tb = (b.data()['createdAt'] as Timestamp?)?.toDate();
        if (ta == null || tb == null) return 0;
        return ta.compareTo(tb);
      });

    final result = <String, List<String>>{};
    for (final d in docs) {
      final m = d.data();
      final conv = m['conversation'] as String? ?? '';
      final text = m['text'] as String? ?? '';
      result.putIfAbsent(conv, () => []).add(text);
    }
    return result;
  }
}