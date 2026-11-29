import 'package:cloud_firestore/cloud_firestore.dart';

import '../../auth/services/auth_service.dart';

class UrgentRequestRepository {
  final CollectionReference<Map<String, dynamic>> _col =
      FirebaseFirestore.instance.collection('urgent_requests');

  // Saves an urgent request and returns the new document id
  Future<String> saveRequest(Map<String, String> request) async {
    final uid = AuthService.requireUserId();

    final doc = await _col.add({
      'userId': uid,
      'service': request['service'] ?? '',
      'patientName': request['patientName'] ?? '',
      'phone': request['phone'] ?? '',
      'location': request['location'] ?? '',
      'details': request['details'] ?? '',
      'status': request['status'] ?? 'Demo Only',
      'createdAt': FieldValue.serverTimestamp(),
    });
    return doc.id;
  }

  // Only the signed-in user's own requests (oldest first, like the UI list)
  Future<List<Map<String, String>>> loadMyRequests() async {
    final uid = AuthService.currentUserId;
    if (uid == null) return [];

    final snap = await _col.where('userId', isEqualTo: uid).get();
    final docs = snap.docs.toList()
      ..sort((a, b) {
        final ta = (a.data()['createdAt'] as Timestamp?)?.toDate();
        final tb = (b.data()['createdAt'] as Timestamp?)?.toDate();
        if (ta == null || tb == null) return 0;
        return ta.compareTo(tb);
      });

    return docs.map((d) {
      final m = d.data();
      final created = (m['createdAt'] as Timestamp?)?.toDate();
      return <String, String>{
        'id': d.id,
        'service': m['service'] as String? ?? '',
        'patientName': m['patientName'] as String? ?? '',
        'phone': m['phone'] as String? ?? '',
        'location': m['location'] as String? ?? '',
        'details': m['details'] as String? ?? '',
        'status': m['status'] as String? ?? '',
        'date': (created ?? DateTime.now()).toString(),
      };
    }).toList();
  }

  Future<void> updateStatus(String id, String status) {
    return _col.doc(id).update({
      'status': status,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> deleteRequest(String id) {
    return _col.doc(id).delete();
  }
}