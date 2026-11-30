import 'package:carelink/l10n/app_localizations.dart';
import 'package:carelink/src/core/localization/booking_labels.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../data/booking_repository.dart';

class MyBookingsScreen extends StatelessWidget {
  const MyBookingsScreen({super.key});

  Future<void> _cancelBooking(BuildContext context, String docId) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(AppLocalizations.of(context)!.bookingBatch17),
        content: Text(AppLocalizations.of(context)!.bookingBatch18),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(AppLocalizations.of(context)!.bookingBatch19),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(
              AppLocalizations.of(context)!.bookingBatch20,
              style: const TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );

    if (confirmed != true || !context.mounted) return;

    try {
      await BookingRepository().cancelBooking(docId);

      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.bookingBatch23)),
      );
    } catch (_) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.bookingBatch24)),
      );
    }
  }

  String _formatDate(BuildContext context, dynamic value) {
    if (value is! Timestamp) {
      return AppLocalizations.of(context)!.bookingBatch25;
    }

    final date = value.toDate();

    return MaterialLocalizations.of(context).formatCompactDate(date);
  }

  String _formatTime(BuildContext context, dynamic minutes) {
    if (minutes is! int) {
      return AppLocalizations.of(context)!.bookingBatch26;
    }

    final hour = minutes ~/ 60;
    final minute = minutes % 60;
    return TimeOfDay(hour: hour, minute: minute).format(context);
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.bookingBatch27),
        centerTitle: true,
      ),
      body: user == null
          ? Center(child: Text(AppLocalizations.of(context)!.bookingBatch28))
          : StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
              stream: FirebaseFirestore.instance
                  .collection('bookings')
                  .where('userId', isEqualTo: user.uid)
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return Center(
                    child: Text(AppLocalizations.of(context)!.bookingBatch29),
                  );
                }

                final bookings = snapshot.data?.docs ?? [];

                if (bookings.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.calendar_month_outlined,
                            size: 60,
                            color: Colors.grey,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            AppLocalizations.of(context)!.bookingBatch30,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            AppLocalizations.of(context)!.bookingBatch31,
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: bookings.length,
                  itemBuilder: (context, index) {
                    final data = bookings[index].data();
                    final status = (data['status'] ?? 'pending').toString();

                    return Card(
                      margin: const EdgeInsets.only(bottom: 14),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(
                                  Icons.medical_services_outlined,
                                  color: Colors.blue,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    bookingLabel(
                                      context,
                                      (data['service'] ?? 'Care Service')
                                          .toString(),
                                    ),
                                    style: const TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                Chip(
                                  label: Text(
                                    bookingLabel(context, status),
                                    style: const TextStyle(fontSize: 10),
                                  ),
                                ),
                              ],
                            ),
                            const Divider(height: 24),
                            _detail(
                              AppLocalizations.of(context)!.bookingBatch10,
                              data['caregiverName'] ??
                                  AppLocalizations.of(context)!.bookingBatch33,
                            ),
                            _detail(
                              AppLocalizations.of(context)!.bookingBatch34,
                              _formatDate(context, data['date']),
                            ),
                            _detail(
                              AppLocalizations.of(context)!.bookingBatch35,
                              _formatTime(context, data['startMinutes']),
                            ),
                            _detail(
                              AppLocalizations.of(context)!.bookingBatch36,
                              _formatTime(context, data['endMinutes']),
                            ),
                            _detail(
                              AppLocalizations.of(context)!.bookingBatch12,
                              data['address'] ??
                                  AppLocalizations.of(context)!.bookingBatch33,
                            ),
                            _detail(
                              AppLocalizations.of(context)!.bookingBatch37,
                              'Rs. ${data['total'] ?? 0}',
                            ),
                            _detail(
                              AppLocalizations.of(context)!.bookingBatch8,
                              data['bookingCode'] ??
                                  AppLocalizations.of(context)!.bookingBatch33,
                            ),

                            if (status == 'pending' ||
                                status == 'confirmed') ...[
                              const SizedBox(height: 16),
                              SizedBox(
                                width: double.infinity,
                                child: OutlinedButton(
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: Colors.red,
                                    side: const BorderSide(color: Colors.red),
                                  ),
                                  onPressed: () => _cancelBooking(
                                    context,
                                    bookings[index].id,
                                  ),
                                  child: Text(
                                    AppLocalizations.of(context)!
                                        .bookingBatch16,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }

  Widget _detail(String label, dynamic value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 105,
            child: Text(label, style: const TextStyle(color: Colors.grey)),
          ),
          Expanded(child: Text(value.toString())),
        ],
      ),
    );
  }
}
