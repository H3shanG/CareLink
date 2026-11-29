import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class NotificationService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  CollectionReference<Map<String, dynamic>> get _collection =>
      _db.collection('notifications');

  String get _userId {
    final user = _auth.currentUser;

    if (user == null) {
      throw StateError('You must be logged in.');
    }

    return user.uid;
  }

  // GET USER NOTIFICATIONS
  Stream<QuerySnapshot<Map<String, dynamic>>> getNotifications() {
    return _collection.where('userId', isEqualTo: _userId).snapshots();
  }

  // CREATE PERSONAL NOTIFICATION
  Future<void> addNotification({
    required String title,
    required String message,
    required String type,
  }) async {
    await _collection.add({
      'userId': _userId,
      'title': title,
      'message': message,
      'type': type,
      'isRead': false,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  // MARK ONE NOTIFICATION AS READ
  Future<void> markAsRead(String notificationId) async {
    await _collection.doc(notificationId).update({'isRead': true});
  }

  // MARK ALL NOTIFICATIONS AS READ
  Future<void> markAllAsRead() async {
    final snapshot = await _collection
        .where('userId', isEqualTo: _userId)
        .get();

    for (final doc in snapshot.docs) {
      if (doc.data()['isRead'] != true) {
        await doc.reference.update({'isRead': true});
      }
    }
  }

  // GET UNREAD NOTIFICATION COUNT
  Stream<int> getUnreadCount() {
    return getNotifications().map(
      (snapshot) =>
          snapshot.docs.where((doc) => doc.data()['isRead'] == false).length,
    );
  }
}
