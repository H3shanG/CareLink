import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:geolocator/geolocator.dart';

import '../../../models/pharmacy.dart';

class PharmacyRepository {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _pharmacies =>
      _db.collection('pharmacies');
  CollectionReference<Map<String, dynamic>> get _medicines =>
      _db.collection('medicines');

  // Live list of all pharmacies
  Stream<List<Pharmacy>> watchPharmacies() {
    return _pharmacies.snapshots().map(
          (snap) =>
              snap.docs.map((d) => Pharmacy.fromMap(d.id, d.data())).toList(),
        );
  }

  // Live list of all medicines
  Stream<List<Medicine>> watchMedicines() {
    return _medicines.snapshots().map(
          (snap) =>
              snap.docs.map((d) => Medicine.fromMap(d.id, d.data())).toList(),
        );
  }

  // Replaces the stored distance with a real one when the device location is known
  static List<Pharmacy> withDistance(List<Pharmacy> list, Position? position) {
    if (position == null) return list;

    return list.map((p) {
      final lat = p.latitude;
      final lng = p.longitude;
      if (lat == null || lng == null) return p;

      final meters = Geolocator.distanceBetween(
        position.latitude,
        position.longitude,
        lat,
        lng,
      );
      return p.copyWith(
        distanceKm: double.parse((meters / 1000).toStringAsFixed(1)),
      );
    }).toList();
  }

  // Uploads the demo pharmacies and medicines. Safe to run twice because the
  // document ids are fixed, so nothing gets duplicated.
  Future<void> seedDemoData() async {
    final batch = _db.batch();

    for (final p in samplePharmacies) {
      batch.set(_pharmacies.doc(_slug(p.name)), p.toMap());
    }
    for (final m in sampleMedicines) {
      batch.set(
        _medicines.doc('${_slug(m.name)}-${_slug(m.pharmacy)}'),
        m.toMap(),
      );
    }

    await batch.commit();
  }

  static String _slug(String text) {
    return text
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), '-')
        .replaceAll(RegExp(r'^-+|-+$'), '');
  }
}