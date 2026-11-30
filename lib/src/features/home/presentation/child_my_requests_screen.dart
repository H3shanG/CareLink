import 'package:carelink/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'child_care_request_store.dart';
import 'baby_equipment_rental_store.dart';
import 'pediatric_medicine_request_store.dart';
import 'pediatrician_appointment_store.dart';
import 'emergency_transport_request_store.dart';

class ChildMyRequestsScreen extends StatelessWidget {
  const ChildMyRequestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.hasError || snapshot.data == null) {
          return Scaffold(
            backgroundColor: const Color(0xFFF9FAFC),
            appBar: AppBar(
              title: Text(AppLocalizations.of(context)!.homeRequests),
              backgroundColor: Colors.white,
            ),
            body: Center(
              child: Text(AppLocalizations.of(context)!.requestsBatch29),
            ),
          );
        }

        return _ChildMyRequestsContent(key: ValueKey(snapshot.data!.uid));
      },
    );
  }
}

class _ChildMyRequestsContent extends StatefulWidget {
  const _ChildMyRequestsContent({super.key});

  @override
  State<_ChildMyRequestsContent> createState() =>
      _ChildMyRequestsContentState();
}

class _ChildMyRequestsContentState extends State<_ChildMyRequestsContent> {
  // ==========================================
  // FIREBASE BACKEND STORES
  // ==========================================

  final ChildCareRequestStore _childCareStore = ChildCareRequestStore();

  final PediatricMedicineRequestStore _medicineStore =
      PediatricMedicineRequestStore();

  final BabyEquipmentRentalStore _rentalStore = BabyEquipmentRentalStore();

  final PediatricianAppointmentStore _appointmentStore =
      PediatricianAppointmentStore();

  final EmergencyTransportRequestStore _emergencyStore =
      EmergencyTransportRequestStore();

  // ==========================================
  // FIREBASE STREAMS
  // ==========================================

  late final Stream<QuerySnapshot<Map<String, dynamic>>> _childCareStream;

  late final Stream<QuerySnapshot<Map<String, dynamic>>> _medicineStream;

  late final Stream<QuerySnapshot<Map<String, dynamic>>> _rentalStream;

  late final Stream<QuerySnapshot<Map<String, dynamic>>> _appointmentStream;

  late final Stream<QuerySnapshot<Map<String, dynamic>>> _emergencyStream;

  // ==========================================
  // INITIALIZE FIREBASE STREAMS
  // ==========================================

  @override
  void initState() {
    super.initState();

    _childCareStream = _childCareStore.getRequests();

    _medicineStream = _medicineStore.getRequests();

    _rentalStream = _rentalStore.getRentals();

    _appointmentStream = _appointmentStore.getAppointments();

    _emergencyStream = _emergencyStore.getRequests();
  }

  // ==========================================
  // FORMAT FIRESTORE VALUES
  // ==========================================

  String _formatValue(dynamic value) {
    if (value is Timestamp) {
      return value.toDate().toLocal().toString().substring(0, 16);
    }

    if (value == null) {
      return AppLocalizations.of(context)!.bookingBatch33;
    }

    return value.toString();
  }

  // ==========================================
  // CONVERT FIRESTORE DOCUMENTS
  // ==========================================

  List<Map<String, String>> _convertDocuments(
    QuerySnapshot<Map<String, dynamic>>? snapshot,
  ) {
    if (snapshot == null) {
      return [];
    }

    final documents = snapshot.docs.toList();

    // Sort newest requests first.

    documents.sort((a, b) {
      final aTime = a.data()['createdAt'];
      final bTime = b.data()['createdAt'];

      if (aTime is Timestamp && bTime is Timestamp) {
        return bTime.compareTo(aTime);
      }

      if (aTime is Timestamp) return -1;
      if (bTime is Timestamp) return 1;

      return 0;
    });

    return documents.map((doc) {
      final data = doc.data();

      final request = <String, String>{};

      for (final entry in data.entries) {
        // Hide internal database fields.

        if (entry.key == 'userId' ||
            entry.key == 'updatedAt' ||
            entry.key == 'doctorId') {
          continue;
        }

        final key = entry.key == 'createdAt' ? 'date' : entry.key;

        request[key] = _formatValue(entry.value);
      }

      return request;
    }).toList();
  }

  // ==========================================
  // FORMAT DISPLAY LABELS
  // ==========================================

  String _formatLabel(String key) {
    switch (key) {
      case 'name':
      case 'childName':
        return AppLocalizations.of(context)!.childCareBatch25;

      case 'age':
        return AppLocalizations.of(context)!.donationBatch58;

      case 'symptoms':
        return AppLocalizations.of(context)!.requestsBatch30;

      case 'medicine':
        return AppLocalizations.of(context)!.requestsBatch31;

      case 'notes':
        return AppLocalizations.of(context)!.requestsBatch32;

      case 'equipment':
        return AppLocalizations.of(context)!.requestsBatch33;

      case 'duration':
        return AppLocalizations.of(context)!.requestsBatch34;

      case 'address':
        return AppLocalizations.of(context)!.rentalBatch59;

      case 'doctor':
        return AppLocalizations.of(context)!.requestsBatch35;

      case 'appointmentAt':
        return AppLocalizations.of(context)!.requestsBatch36;

      case 'appointmentDate':
        return AppLocalizations.of(context)!.requestsBatch37;

      case 'appointmentTime':
        return AppLocalizations.of(context)!.requestsBatch38;

      case 'location':
        return AppLocalizations.of(context)!.emergencyBatch30;

      case 'contact':
        return AppLocalizations.of(context)!.emergencyBatch33;

      case 'details':
        return AppLocalizations.of(context)!.requestsBatch39;

      case 'status':
        return AppLocalizations.of(context)!.rentalBatch60;

      case 'date':
        return AppLocalizations.of(context)!.requestsBatch40;

      default:
        return key;
    }
  }

  // ==========================================
  // EMPTY REQUESTS SCREEN
  // ==========================================

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.assignment_outlined, size: 70, color: Colors.grey),

          SizedBox(height: 16),

          Text(
            AppLocalizations.of(context)!.requestsBatch12,
                    textAlign: TextAlign.center,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          SizedBox(height: 8),

          Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: Text(AppLocalizations.of(context)!.requestsBatch41, textAlign: TextAlign.center)),
        ],
      ),
    );
  }

  // ==========================================
  // REQUEST CARD DESIGN
  // ==========================================

  Widget _buildRequestCard(String groupName, Map<String, String> request) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 12),

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),

      child: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Text(
              switch (groupName) { 'Sick Child Care' => AppLocalizations.of(context)!.childCareBatch1, 'Pediatric Medicine' => AppLocalizations.of(context)!.homePediatricMedicine, 'Baby Equipment Rental' => AppLocalizations.of(context)!.rentalBatch19, 'Pediatrician Appointment' => AppLocalizations.of(context)!.requestsBatch47, 'Emergency Transport' => AppLocalizations.of(context)!.emergencyBatch1, _ => groupName },
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),

            const SizedBox(height: 12),

            for (final entry in request.entries)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),

                child: Text(
                  '${_formatLabel(entry.key)}: '
                  '${entry.key == 'status' ? (switch (entry.value) { 'Pending' => AppLocalizations.of(context)!.childCareBatch36, 'In Progress' => AppLocalizations.of(context)!.childCareBatch37, 'Completed' => AppLocalizations.of(context)!.childCareBatch38, 'Cancelled' => AppLocalizations.of(context)!.bookingBatch15, 'Demo Only' => AppLocalizations.of(context)!.requestsBatch18, _ => entry.value }) : entry.value}',
                ),
              ),

            if (groupName == 'Emergency Transport')
              Padding(
                padding: EdgeInsets.only(top: 8),

                child: Text(
                  AppLocalizations.of(context)!.requestsBatch42,

                  style: TextStyle(color: Colors.red, fontSize: 12),
                ),
              ),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // DISPLAY ALL REQUEST GROUPS
  // ==========================================

  Widget _buildRequests(
    Map<String, List<Map<String, String>>> groups, {
    required List<String> failedGroups,
    required bool isLoading,
  }) {
    final totalRequests = groups.values.fold<int>(
      0,
      (total, requests) => total + requests.length,
    );

    if (totalRequests == 0 && failedGroups.isEmpty && !isLoading) {
      return _buildEmptyState();
    }

    return ListView(
      padding: const EdgeInsets.all(16),

      children: [
        Text(
          isLoading || failedGroups.isNotEmpty
              ? '${AppLocalizations.of(context)!.requestsBatch43}: $totalRequests'
              : '${AppLocalizations.of(context)!.requestsBatch44}: $totalRequests',

          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 16),

        if (isLoading)
          const Padding(
            padding: EdgeInsets.only(bottom: 16),
            child: LinearProgressIndicator(),
          ),

        if (failedGroups.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 16),

            child: Text(
              '${AppLocalizations.of(context)!.requestsBatch45}: ${failedGroups.map((group) => switch (group) { 'Sick Child Care' => AppLocalizations.of(context)!.childCareBatch1, 'Pediatric Medicine' => AppLocalizations.of(context)!.homePediatricMedicine, 'Baby Equipment Rental' => AppLocalizations.of(context)!.rentalBatch19, 'Pediatrician Appointment' => AppLocalizations.of(context)!.requestsBatch47, 'Emergency Transport' => AppLocalizations.of(context)!.emergencyBatch1, _ => group }).join(', ')}. ${AppLocalizations.of(context)!.requestsBatch46}',

              style: const TextStyle(color: Colors.red),
            ),
          ),

        for (final group in groups.entries)
          for (final request in group.value)
            _buildRequestCard(group.key, request),
      ],
    );
  }

  // ==========================================
  // COMBINE ALL FIVE FIREBASE COLLECTIONS
  // ==========================================

  Widget _buildCombinedRequests(
    Map<String, AsyncSnapshot<QuerySnapshot<Map<String, dynamic>>>> snapshots,
  ) {
    final groups = <String, List<Map<String, String>>>{};

    final failedGroups = <String>[];

    bool isLoading = false;

    for (final entry in snapshots.entries) {
      final snapshot = entry.value;

      if (snapshot.hasError) {
        failedGroups.add(entry.key);

        final error = snapshot.error;

        if (error is FirebaseException) {
          debugPrint('${entry.key} Firestore error: ${error.code}');
        }

        continue;
      }

      if (!snapshot.hasData &&
          snapshot.connectionState == ConnectionState.waiting) {
        isLoading = true;
      }

      final records = _convertDocuments(snapshot.data);
      groups[entry.key] = entry.key == 'Emergency Transport'
          ? records.where((record) => record.containsKey('location') && record.containsKey('contact')).toList()
          : records;
    }

    return _buildRequests(
      groups,
      failedGroups: failedGroups,
      isLoading: isLoading,
    );
  }

  // ==========================================
  // MAIN USER INTERFACE
  // ==========================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFC),

      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.homeRequests),
        backgroundColor: Colors.white,
      ),

      // SICK CHILD CARE STREAM
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: _childCareStream,

        builder: (context, childCareSnapshot) {
          // PEDIATRIC MEDICINE STREAM

          return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
            stream: _medicineStream,

            builder: (context, medicineSnapshot) {
              // BABY EQUIPMENT RENTAL STREAM

              return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                stream: _rentalStream,

                builder: (context, rentalSnapshot) {
                  // PEDIATRICIAN APPOINTMENT STREAM

                  return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                    stream: _appointmentStream,

                    builder: (context, appointmentSnapshot) {
                      // EMERGENCY TRANSPORT STREAM

                      return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                        stream: _emergencyStream,

                        builder: (context, emergencySnapshot) {
                          return _buildCombinedRequests({
                            'Sick Child Care': childCareSnapshot,

                            'Pediatric Medicine': medicineSnapshot,

                            'Baby Equipment Rental': rentalSnapshot,

                            'Pediatrician Appointment': appointmentSnapshot,

                            'Emergency Transport': emergencySnapshot,
                          });
                        },
                      );
                    },
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
