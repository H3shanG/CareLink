import 'package:cloud_firestore/cloud_firestore.dart';

import '../../auth/services/auth_service.dart';

class Ambulance {
  final String driverName;
  final String driverPhone;
  final String vehicleNo;
  final double rating;
  final int reviews;
  final int etaMinutes;

  const Ambulance({
    required this.driverName,
    required this.driverPhone,
    required this.vehicleNo,
    required this.rating,
    required this.reviews,
    required this.etaMinutes,
  });

  // Same values the screen showed before (used as the default / seed)
  static const demo = Ambulance(
    driverName: 'Chamal Silva',
    driverPhone: '0771234567',
    vehicleNo: 'WP ABC 1234',
    rating: 4.8,
    reviews: 210,
    etaMinutes: 5,
  );

  factory Ambulance.fromMap(Map<String, dynamic> m) => Ambulance(
        driverName: m['driverName'] as String? ?? demo.driverName,
        driverPhone: m['driverPhone'] as String? ?? demo.driverPhone,
        vehicleNo: m['vehicleNo'] as String? ?? demo.vehicleNo,
        rating: (m['rating'] as num?)?.toDouble() ?? demo.rating,
        reviews: (m['reviews'] as num?)?.toInt() ?? demo.reviews,
        etaMinutes: (m['etaMinutes'] as num?)?.toInt() ?? demo.etaMinutes,
      );

  Map<String, dynamic> toMap() => {
        'driverName': driverName,
        'driverPhone': driverPhone,
        'vehicleNo': vehicleNo,
        'rating': rating,
        'reviews': reviews,
        'etaMinutes': etaMinutes,
        'isAvailable': true,
      };
}

class AmbulanceRepository {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _ambulances =>
      _db.collection('ambulances');

  CollectionReference<Map<String, dynamic>> get _requests =>
      _db.collection('emergency_transport_requests');

  /// First available ambulance. If the collection is empty, the demo
  /// ambulance is saved once and returned.
  Future<Ambulance> loadAmbulance() async {
    final snap = await _ambulances.limit(1).get();
    if (snap.docs.isNotEmpty) {
      return Ambulance.fromMap(snap.docs.first.data());
    }
    await _ambulances.add(Ambulance.demo.toMap());
    return Ambulance.demo;
  }

  /// Saves an ambulance request for the signed-in user.
  Future<void> requestAmbulance(Ambulance ambulance) async {
    final uid = AuthService.requireUserId();
    await _requests.add({
      'userId': uid,
      'driverName': ambulance.driverName,
      'driverPhone': ambulance.driverPhone,
      'vehicleNo': ambulance.vehicleNo,
      'etaMinutes': ambulance.etaMinutes,
      'status': 'Pending',
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }
}