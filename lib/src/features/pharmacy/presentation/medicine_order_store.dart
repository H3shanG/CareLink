import 'package:flutter/foundation.dart';

import '../../../models/pharmacy.dart';
import '../../auth/services/auth_service.dart';
import '../data/medicine_order_repository.dart';

class MedicineOrder {
  final String id;
  final String medicine;
  final String pharmacy;
  final int quantity;
  final int total; // Rs.
  final String address;
  final String phone;
  final DateTime placedAt;
  String status;

  MedicineOrder({
    required this.id,
    required this.medicine,
    required this.pharmacy,
    required this.quantity,
    required this.total,
    required this.address,
    required this.phone,
    required this.placedAt,
    this.status = 'Placed',
  });
}

/// Keeps orders in memory for the UI and saves each new order to Firestore
/// (collection: medicine_orders) in the background.
class MedicineOrderStore {
  static final List<MedicineOrder> orders = [];
  static final MedicineOrderRepository _repo = MedicineOrderRepository();

  static MedicineOrder place({
    required Medicine medicine,
    required int quantity,
    required String address,
    required String phone,
  }) {
    final order = MedicineOrder(
      id: 'ORD-${1000 + orders.length + 1}',
      medicine: medicine.name,
      pharmacy: medicine.pharmacy,
      quantity: quantity,
      total: medicine.price * quantity,
      address: address,
      phone: phone,
      placedAt: DateTime.now(),
    );
    orders.insert(0, order);

    if (AuthService.currentUserId != null) {
      _repo.saveOrder(order).catchError((Object e) {
        debugPrint('Saving medicine order failed: $e');
      });
    }
    return order;
  }

  /// Loads the signed-in user's saved orders from Firestore into the list.
  static Future<void> loadFromFirestore() async {
    try {
      final saved = await _repo.loadMyOrders();
      orders
        ..clear()
        ..addAll(saved);
    } catch (e) {
      debugPrint('Loading medicine orders failed: $e');
    }
  }
}