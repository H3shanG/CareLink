import 'package:carelink/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

import '../data/urgent_request_store.dart';

class MyRequestsScreen extends StatefulWidget {
  const MyRequestsScreen({super.key});

  @override
  State<MyRequestsScreen> createState() => _MyRequestsScreenState();
}

class _MyRequestsScreenState extends State<MyRequestsScreen> {
  @override
  void initState() {
    super.initState();
    UrgentRequestStore.loadFromFirestore().then((_) {
      if (mounted) setState(() {});
    });
  }

  void _cancelRequest(Map<String, String> request) {
    setState(() {
      UrgentRequestStore.updateStatus(request, 'Cancelled');
    });

    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(AppLocalizations.of(context)!.requestsBatch10)));
  }

  Future<void> _deleteRequest(Map<String, String> request) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(AppLocalizations.of(context)!.childCareBatch11),
        content: Text(AppLocalizations.of(context)!.childCareBatch12),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(AppLocalizations.of(context)!.bookingBatch19),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(AppLocalizations.of(context)!.childCareBatch14, style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      setState(() {
        UrgentRequestStore.remove(request);
      });

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(AppLocalizations.of(context)!.requestsBatch11)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final requests = UrgentRequestStore.requests;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.homeRequests),
        backgroundColor: Colors.white,
      ),
      body: requests.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.receipt_long_outlined,
                    size: 80,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 16),
                  Text(
                    AppLocalizations.of(context)!.requestsBatch12,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: Text(AppLocalizations.of(context)!.requestsBatch13, textAlign: TextAlign.center)),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: requests.length,
              itemBuilder: (context, index) {
                final request = requests[requests.length - 1 - index];

                return Card(
                  color: Colors.white,
                  margin: const EdgeInsets.only(bottom: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              Icons.medical_services,
                              color: Colors.blue,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                (switch ((request['service'] ?? '')) { 'Emergency Transport' => AppLocalizations.of(context)!.emergencyBatch1, 'Urgent Caregiver' => AppLocalizations.of(context)!.requestsBatch19, 'Blood Donation' => AppLocalizations.of(context)!.donationBatch15, 'Medicine & Pharmacy' => AppLocalizations.of(context)!.pharmacyBatch23, 'Medical Equipment' => AppLocalizations.of(context)!.homeEquipment, _ => (request['service'] ?? '') }),
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const Divider(height: 24),

                        Text('${AppLocalizations.of(context)!.requestsBatch14}: ${request['patientName']}'),
                        const SizedBox(height: 8),

                        Text('${AppLocalizations.of(context)!.requestsBatch15}: ${request['phone']}'),
                        const SizedBox(height: 8),

                        Text('${AppLocalizations.of(context)!.requestsBatch16}: ${request['location']}'),
                        const SizedBox(height: 8),

                        Text('${AppLocalizations.of(context)!.requestsBatch17}: ${request['details']}'),
                        const SizedBox(height: 12),

                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.orange.shade100,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            (switch ((request['status'] ?? 'Demo Only')) { 'Demo Only' => AppLocalizations.of(context)!.requestsBatch18, 'Cancelled' => AppLocalizations.of(context)!.bookingBatch15, _ => (request['status'] ?? 'Demo Only') }),
                            style: TextStyle(
                              color: Colors.orange.shade900,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            if (request['status'] != 'Cancelled')
                              OutlinedButton(
                                style: OutlinedButton.styleFrom(
                                  minimumSize: const Size(100, 44),
                                ),
                                onPressed: () => _cancelRequest(request),
                                child: Text(AppLocalizations.of(context)!.childCareBatch13),
                              ),

                            const SizedBox(width: 10),

                            IconButton(
                              onPressed: () => _deleteRequest(request),
                              icon: const Icon(
                                Icons.delete_outline,
                                color: Colors.red,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}