import 'package:carelink/src/core/localization/booking_labels.dart';
import 'package:carelink/l10n/app_localizations.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../../caregiver/data/caregiver_model.dart';

class SavedProvidersScreen extends StatelessWidget {
  const SavedProvidersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.profileBatch5), centerTitle: true),
      body: user == null
          ? Center(child: Text(AppLocalizations.of(context)!.profileBatch30))
          : StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
              stream: FirebaseFirestore.instance
                  .collection('saved_providers')
                  .where('userId', isEqualTo: user.uid)
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return Center(
                    child: Text(AppLocalizations.of(context)!.profileBatch31),
                  );
                }

                final savedDocs = snapshot.data?.docs ?? [];

                if (savedDocs.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.favorite_border,
                            size: 60,
                            color: Colors.grey,
                          ),
                          SizedBox(height: 12),
                          Text(
                            AppLocalizations.of(context)!.profileBatch32,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            AppLocalizations.of(context)!.profileBatch33,
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: savedDocs.length,
                  itemBuilder: (context, index) {
                    final savedData = savedDocs[index].data();
                    final caregiverId =
                        savedData['caregiverId']?.toString() ?? '';

                    return FutureBuilder<
                      DocumentSnapshot<Map<String, dynamic>>
                    >(
                      future: FirebaseFirestore.instance
                          .collection('caregivers')
                          .doc(caregiverId)
                          .get(),
                      builder: (context, caregiverSnapshot) {
                        if (caregiverSnapshot.connectionState ==
                            ConnectionState.waiting) {
                          return Card(
                            child: ListTile(
                              leading: CircularProgressIndicator(),
                              title: Text(AppLocalizations.of(context)!.profileBatch34),
                            ),
                          );
                        }

                        if (!caregiverSnapshot.hasData ||
                            !caregiverSnapshot.data!.exists) {
                          return const SizedBox.shrink();
                        }

                        final caregiver = Caregiver.fromMap(
                          caregiverSnapshot.data!.id,
                          caregiverSnapshot.data!.data()!,
                        );

                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          child: ListTile(
                            leading: const CircleAvatar(
                              child: Icon(Icons.person),
                            ),
                            title: Text(
                              caregiver.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Text(
                              '${bookingLabel(context, caregiver.role)}\n'
                              '${AppLocalizations.of(context)!.profileBatch74}: ${caregiver.rating}  •  '
                              'Rs. ${caregiver.pricePerHour} (${AppLocalizations.of(context)!.profileBatch75})',
                            ),
                            isThreeLine: true,
                            trailing: IconButton(
                              icon: const Icon(
                                Icons.favorite,
                                color: Colors.red,
                              ),
                              tooltip: AppLocalizations.of(context)!.profileBatch35,
                              onPressed: () async {
                                await FirebaseFirestore.instance
                                    .collection('saved_providers')
                                    .doc(savedDocs[index].id)
                                    .delete();

                                if (context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        AppLocalizations.of(context)!.profileBatch36,
                                      ),
                                    ),
                                  );
                                }
                              },
                            ),
                          ),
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
