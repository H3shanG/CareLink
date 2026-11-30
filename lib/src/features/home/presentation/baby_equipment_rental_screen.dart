import 'package:carelink/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'baby_equipment_rental_store.dart';

class BabyEquipmentRentalScreen extends StatelessWidget {
  const BabyEquipmentRentalScreen({super.key});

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
            appBar: AppBar(
              title: Text(AppLocalizations.of(context)!.rentalBatch19),
              backgroundColor: const Color(0xFFE3F2FD),
            ),
            body: Center(
              child: Text(AppLocalizations.of(context)!.rentalBatch20),
            ),
          );
        }

        return _BabyEquipmentRentalForm(key: ValueKey(snapshot.data!.uid));
      },
    );
  }
}

class _BabyEquipmentRentalForm extends StatefulWidget {
  const _BabyEquipmentRentalForm({super.key});

  @override
  State<_BabyEquipmentRentalForm> createState() =>
      _BabyEquipmentRentalFormState();
}

class _BabyEquipmentRentalFormState extends State<_BabyEquipmentRentalForm> {
  final _formKey = GlobalKey<FormState>();

  // Firebase backend store
  final BabyEquipmentRentalStore _store = BabyEquipmentRentalStore();

  late final Stream<QuerySnapshot<Map<String, dynamic>>> _requestsStream;

  Map<String, String>? _editingRequest;

  bool _isBusy = false;

  // Text controllers
  final _durationController = TextEditingController();
  final _addressController = TextEditingController();

  String _selectedEquipment = 'Baby Stroller';

  final List<String> _equipmentList = BabyEquipmentRentalStore.equipmentList;

  // ==========================================
  // INITIALIZE FIREBASE STREAM
  // ==========================================

  @override
  void initState() {
    super.initState();

    _requestsStream = _store.getRentals();
  }

  @override
  void dispose() {
    _durationController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  // ==========================================
  // CANCEL EDITING
  // ==========================================

  void _cancelEditing() {
    setState(() {
      _editingRequest = null;
      _selectedEquipment = 'Baby Stroller';

      _durationController.clear();
      _addressController.clear();
    });
  }

  // ==========================================
  // EDIT RENTAL REQUEST
  // ==========================================

  void _editRental(Map<String, String> request) {
    if (_isBusy) return;

    setState(() {
      _editingRequest = request;

      final equipment = request['equipment'];

      _selectedEquipment = _equipmentList.contains(equipment)
          ? equipment!
          : 'Baby Stroller';

      _durationController.text = request['duration'] ?? '';

      _addressController.text = request['address'] ?? '';
    });
  }

  // ==========================================
  // DISPLAY MESSAGES
  // ==========================================

  void _showMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  // ==========================================
  // CREATE OR UPDATE RENTAL REQUEST
  // ==========================================

  Future<void> _submitRental() async {
    if (_isBusy) return;

    if (!_formKey.currentState!.validate()) {
      return;
    }

    final equipment = _selectedEquipment;

    final duration = int.tryParse(_durationController.text.trim());

    final address = _addressController.text.trim();

    if (duration == null || duration <= 0) {
      _showMessage(AppLocalizations.of(context)!.rentalBatch27);
      return;
    }

    if (address.isEmpty || address.length > 500) {
      _showMessage(AppLocalizations.of(context)!.rentalBatch28);
      return;
    }

    final requestId = _editingRequest?['id'];
    final isEditing = requestId != null;

    setState(() {
      _isBusy = true;
    });

    try {
      if (requestId != null) {
        // Update existing rental request

        await _store.updateRental(
          requestId: requestId,
          equipment: equipment,
          duration: duration,
          address: address,
        );
      } else {
        // Create new rental request

        await _store.addRental(
          equipment: equipment,
          duration: duration,
          address: address,
        );
      }

      if (!mounted) return;

      _cancelEditing();

      _showMessage(
        isEditing
            ? AppLocalizations.of(context)!.rentalBatch29
            : AppLocalizations.of(context)!.rentalBatch30,
      );
    } on FirebaseException catch (e) {
      if (!mounted) return;

      debugPrint('Firestore save error: ${e.code}');

      _showMessage(
        e.code == 'permission-denied'
            ? AppLocalizations.of(context)!.rentalBatch31
            : AppLocalizations.of(context)!.rentalBatch32,
      );
    } catch (_) {
      if (!mounted) return;

      _showMessage(AppLocalizations.of(context)!.rentalBatch33);
    } finally {
      if (mounted) {
        setState(() {
          _isBusy = false;
        });
      }
    }
  }

  // ==========================================
  // DELETE RENTAL REQUEST
  // ==========================================

  Future<void> _deleteRental(String requestId) async {
    if (_isBusy) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(AppLocalizations.of(context)!.rentalBatch34),

        content: Text(
          AppLocalizations.of(context)!.rentalBatch35,
        ),

        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext, false);
            },
            child: Text(AppLocalizations.of(context)!.rentalBatch36),
          ),

          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext, true);
            },
            child: Text(AppLocalizations.of(context)!.rentalBatch37, style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted || _isBusy) {
      return;
    }

    setState(() {
      _isBusy = true;
    });

    try {
      await _store.deleteRental(requestId);

      if (!mounted) return;

      if (_editingRequest?['id'] == requestId) {
        _cancelEditing();
      }

      _showMessage(AppLocalizations.of(context)!.rentalBatch38);
    } on FirebaseException catch (e) {
      if (!mounted) return;

      debugPrint('Firestore delete error: ${e.code}');

      _showMessage(
        e.code == 'permission-denied'
            ? AppLocalizations.of(context)!.rentalBatch39
            : AppLocalizations.of(context)!.rentalBatch40,
      );
    } catch (_) {
      if (!mounted) return;

      _showMessage(AppLocalizations.of(context)!.rentalBatch40);
    } finally {
      if (mounted) {
        setState(() {
          _isBusy = false;
        });
      }
    }
  }

  // ==========================================
  // DISPLAY RENTAL HISTORY FROM FIREBASE
  // ==========================================

  Widget _buildRentalHistory() {
    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: _requestsStream,

      builder: (context, snapshot) {
        // Handle Firebase errors

        if (snapshot.hasError) {
          final error = snapshot.error;

          if (error is FirebaseException) {
            debugPrint('Firestore read error: ${error.code}');
          }

          return Text(
            AppLocalizations.of(context)!.rentalBatch41,
            style: TextStyle(color: Colors.red),
          );
        }

        // Loading indicator

        if (snapshot.connectionState == ConnectionState.waiting &&
            !snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        final requests = snapshot.data?.docs.toList() ?? [];

        // Sort newest requests first

        requests.sort((a, b) {
          final aTime = a.data()['createdAt'];
          final bTime = b.data()['createdAt'];

          if (aTime is Timestamp && bTime is Timestamp) {
            return bTime.compareTo(aTime);
          }

          if (aTime is Timestamp) return -1;
          if (bTime is Timestamp) return 1;

          return 0;
        });

        // Empty request history

        if (requests.isEmpty) {
          return Text(AppLocalizations.of(context)!.rentalBatch42);
        }

        // Display rental cards

        return Column(
          children: requests.map((doc) {
            final data = doc.data();

            final createdAt = data['createdAt'];

            final date = createdAt is Timestamp
                ? createdAt.toDate().toString().substring(0, 16)
                : AppLocalizations.of(context)!.rentalBatch43;

            final request = <String, String>{
              'id': doc.id,

              'equipment': data['equipment']?.toString() ?? '',

              'duration': data['duration']?.toString() ?? '',

              'address': data['address']?.toString() ?? '',

              'status': data['status']?.toString() ?? 'Pending',

              'date': date,
            };

            return Card(
              margin: const EdgeInsets.only(bottom: 12),

              child: ListTile(
                leading: const Icon(Icons.child_friendly, color: Colors.blue),

                title: Text(_equipmentLabel(context, request['equipment'] ?? '')),

                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text('${AppLocalizations.of(context)!.rentalBatch58}: ${request['duration']} ${AppLocalizations.of(context)!.rentalBatch62}'),

                    Text('${AppLocalizations.of(context)!.rentalBatch59}: ${request['address']}'),

                    Text('${AppLocalizations.of(context)!.rentalBatch60}: ${request['status'] == 'Pending' ? AppLocalizations.of(context)!.rentalBatch44 : request['status']}'),

                    Text('${AppLocalizations.of(context)!.rentalBatch61}: ${request['date']}'),
                  ],
                ),

                trailing: Row(
                  mainAxisSize: MainAxisSize.min,

                  children: [
                    // Edit button

                    IconButton(
                      icon: const Icon(Icons.edit, color: Colors.blue),

                      onPressed: _isBusy
                          ? null
                          : () {
                              _editRental(request);
                            },
                    ),

                    // Delete button
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),

                      onPressed: _isBusy
                          ? null
                          : () {
                              _deleteRental(doc.id);
                            },
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }

  // ==========================================
  // ORIGINAL USER INTERFACE
  // ==========================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.rentalBatch19),
        backgroundColor: const Color(0xFFE3F2FD),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Form(
          key: _formKey,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,

            children: [
              const Icon(Icons.child_friendly, size: 65, color: Colors.blue),

              const SizedBox(height: 12),

              Text(
                AppLocalizations.of(context)!.rentalBatch45,

                textAlign: TextAlign.center,

                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 25),

              // EQUIPMENT DROPDOWN
              DropdownButtonFormField<String>(
                key: ValueKey(_selectedEquipment),

                initialValue: _selectedEquipment,
                isExpanded: true,

                decoration: InputDecoration(
                  labelText: AppLocalizations.of(context)!.rentalBatch46,
                  border: OutlineInputBorder(),

                  prefixIcon: Icon(Icons.shopping_bag_outlined),
                ),

                items: _equipmentList.map((equipment) {
                  return DropdownMenuItem<String>(
                    value: equipment,
                    child: Text(_equipmentLabel(context, equipment)),
                  );
                }).toList(),

                onChanged: _isBusy
                    ? null
                    : (value) {
                        if (value != null) {
                          setState(() {
                            _selectedEquipment = value;
                          });
                        }
                      },
              ),

              const SizedBox(height: 16),

              // RENTAL DURATION FIELD
              TextFormField(
                controller: _durationController,

                enabled: !_isBusy,

                keyboardType: TextInputType.number,

                decoration: InputDecoration(
                  labelText: AppLocalizations.of(context)!.rentalBatch47,
                  hintText: AppLocalizations.of(context)!.rentalBatch48,
                  border: OutlineInputBorder(),

                  prefixIcon: Icon(Icons.calendar_today),
                ),

                validator: (value) {
                  final days = int.tryParse(value?.trim() ?? '');

                  if (days == null || days <= 0) {
                    return AppLocalizations.of(context)!.rentalBatch49;
                  }

                  return null;
                },
              ),

              const SizedBox(height: 16),

              // DELIVERY ADDRESS FIELD
              TextFormField(
                controller: _addressController,

                enabled: !_isBusy,

                maxLines: 3,

                decoration: InputDecoration(
                  labelText: AppLocalizations.of(context)!.rentalBatch50,
                  hintText: AppLocalizations.of(context)!.rentalBatch15,
                  border: OutlineInputBorder(),

                  prefixIcon: Icon(Icons.location_on_outlined),
                ),

                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return AppLocalizations.of(context)!.rentalBatch51;
                  }

                  if (value.trim().length > 500) {
                    return AppLocalizations.of(context)!.rentalBatch52;
                  }

                  return null;
                },
              ),

              const SizedBox(height: 24),

              // SUBMIT RENTAL REQUEST BUTTON
              ElevatedButton.icon(
                onPressed: _isBusy ? null : _submitRental,

                icon: _isBusy
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.send),

                label: Text(
                  _editingRequest == null
                      ? AppLocalizations.of(context)!.rentalBatch53
                      : AppLocalizations.of(context)!.rentalBatch54,
                ),

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(16),
                ),
              ),

              // CANCEL EDITING BUTTON
              if (_editingRequest != null) ...[
                const SizedBox(height: 10),

                TextButton.icon(
                  onPressed: _isBusy ? null : _cancelEditing,

                  icon: const Icon(Icons.close),

                  label: Text(AppLocalizations.of(context)!.rentalBatch55),
                ),
              ],

              const SizedBox(height: 20),

              const Divider(),

              const SizedBox(height: 12),

              // RENTAL HISTORY TITLE
              Text(
                AppLocalizations.of(context)!.rentalBatch56,

                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 12),

              // FIREBASE RENTAL HISTORY
              _buildRentalHistory(),

              const SizedBox(height: 16),

              // DISCLAIMER
              Text(
                AppLocalizations.of(context)!.rentalBatch57,

                textAlign: TextAlign.center,

                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

String _equipmentLabel(BuildContext context, String value) => switch (value) {
  'Baby Stroller' => AppLocalizations.of(context)!.rentalBatch21,
  'Baby Crib' => AppLocalizations.of(context)!.rentalBatch22,
  'Baby Car Seat' => AppLocalizations.of(context)!.rentalBatch23,
  'Baby Walker' => AppLocalizations.of(context)!.rentalBatch24,
  'Baby High Chair' => AppLocalizations.of(context)!.rentalBatch25,
  'Baby Carrier' => AppLocalizations.of(context)!.rentalBatch26,
  _ => value,
};
