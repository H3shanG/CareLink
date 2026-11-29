import 'package:cloud_firestore/cloud_firestore.dart';

import '../../auth/services/auth_service.dart';
import '../presentation/medicine_order_store.dart';

class MedicineOrderRepository {
  final CollectionReference<Map<String, dynamic>> _col =
      FirebaseFirestore.instance.collection('medicine_orders');

  Future<void> saveOrder(MedicineOrder order) async {
    final uid = AuthService.requireUserId();

    await _col.doc('$uid-${order.id}').set({
      'userId': uid,
      'orderId': order.id,
      'medicine': order.medicine,
      'pharmacy': order.pharmacy,
      'quantity': order.quantity,
      'total': order.total,
      'address': order.address,
      'phone': order.phone,
      'status': order.status,
      'placedAt': Timestamp.fromDate(order.placedAt),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<List<MedicineOrder>> loadMyOrders() async {
    final uid = AuthService.currentUserId;
    if (uid == null) return [];

    final snap = await _col.where('userId', isEqualTo: uid).get();
    final orders = snap.docs.map((d) {
      final m = d.data();
      return MedicineOrder(
        id: m['orderId'] as String? ?? d.id,
        medicine: m['medicine'] as String? ?? '',
        pharmacy: m['pharmacy'] as String? ?? '',
        quantity: (m['quantity'] as num?)?.toInt() ?? 1,
        total: (m['total'] as num?)?.toInt() ?? 0,
        address: m['address'] as String? ?? '',
        phone: m['phone'] as String? ?? '',
        placedAt: (m['placedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
        status: m['status'] as String? ?? 'Placed',
      );
    }).toList();

    orders.sort((a, b) => b.placedAt.compareTo(a.placedAt));
    return orders;
  }
}