import 'package:carelink/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'pediatric_medicine_request_store.dart';

class PediatricMedicineScreen extends StatelessWidget {
  const PediatricMedicineScreen({super.key});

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
              title: Text(AppLocalizations.of(context)!.pediatricFinal38),
              backgroundColor: const Color(0xFFF3E8FF),
            ),
            body: Center(
              child: Text(AppLocalizations.of(context)!.pediatricFinal39),
            ),
          );
        }

        return _PediatricMedicineForm(key: ValueKey(snapshot.data!.uid));
      },
    );
  }
}

class _PediatricMedicineForm extends StatefulWidget {
  const _PediatricMedicineForm({super.key});

  @override
  State<_PediatricMedicineForm> createState() => _PediatricMedicineFormState();
}

class _PediatricMedicineFormState extends State<_PediatricMedicineForm> {
  final _formKey = GlobalKey<FormState>();

  // Firebase backend store
  final PediatricMedicineRequestStore _store = PediatricMedicineRequestStore();

  late final Stream<QuerySnapshot<Map<String, dynamic>>> _requestsStream;

  Map<String, String>? _editingRequest;

  bool _isBusy = false;

  // Text controllers
  final _childNameController = TextEditingController();
  final _medicineController = TextEditingController();
  final _notesController = TextEditingController();

  // ==========================================
  // INITIALIZE FIREBASE STREAM
  // ==========================================

  @override
  void initState() {
    super.initState();

    _requestsStream = _store.getRequests();
  }

  @override
  void dispose() {
    _childNameController.dispose();
    _medicineController.dispose();
    _notesController.dispose();

    super.dispose();
  }

  // ==========================================
  // CANCEL EDITING
  // ==========================================

  void _cancelEditing() {
    setState(() {
      _editingRequest = null;

      _childNameController.clear();
      _medicineController.clear();
      _notesController.clear();
    });
  }

  // ==========================================
  // EDIT EXISTING REQUEST
  // ==========================================

  void _editRequest(Map<String, String> request) {
    if (_isBusy) return;

    setState(() {
      _editingRequest = request;

      _childNameController.text = request['childName'] ?? '';

      _medicineController.text = request['medicine'] ?? '';

      _notesController.text = request['notes'] ?? '';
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
  // CREATE OR UPDATE MEDICINE REQUEST
  // ==========================================

  Future<void> _submitRequest() async {
    if (_isBusy) return;

    if (!_formKey.currentState!.validate()) {
      return;
    }

    final childName = _childNameController.text.trim();

    final medicine = _medicineController.text.trim();

    final notes = _notesController.text.trim();

    if (childName.length > 100 ||
        medicine.length > 200 ||
        notes.length > 2000) {
      _showMessage(AppLocalizations.of(context)!.pediatricFinal40);

      return;
    }

    final requestId = _editingRequest?['id'];
    final isEditing = requestId != null;

    setState(() {
      _isBusy = true;
    });

    try {
      if (requestId != null) {
        // Update existing request

        await _store.updateRequest(
          requestId: requestId,
          childName: childName,
          medicine: medicine,
          notes: notes,
        );
      } else {
        // Create new request

        await _store.addRequest(
          childName: childName,
          medicine: medicine,
          notes: notes,
        );
      }

      if (!mounted) return;

      _cancelEditing();

      _showMessage(
        isEditing
            ? AppLocalizations.of(context)!.pediatricFinal41
            : AppLocalizations.of(context)!.pediatricFinal42,
      );
    } on FirebaseException catch (e) {
      if (!mounted) return;

      debugPrint('Firestore save error: ${e.code}');

      _showMessage(
        e.code == 'permission-denied'
            ? AppLocalizations.of(context)!.pediatricFinal5
            : AppLocalizations.of(context)!.pediatricFinal43,
      );
    } catch (_) {
      if (!mounted) return;

      _showMessage(AppLocalizations.of(context)!.pediatricFinal8);
    } finally {
      if (mounted) {
        setState(() {
          _isBusy = false;
        });
      }
    }
  }

  // ==========================================
  // DELETE MEDICINE REQUEST
  // ==========================================

  Future<void> _deleteRequest(String requestId) async {
    if (_isBusy) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(AppLocalizations.of(context)!.pediatricFinal44),

        content: Text(
          AppLocalizations.of(context)!.pediatricFinal45,
        ),

        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext, false);
            },
            child: Text(AppLocalizations.of(context)!.childCareBatch13),
          ),

          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext, true);
            },
            child: Text(AppLocalizations.of(context)!.childCareBatch14, style: const TextStyle(color: Colors.red)),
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
      await _store.deleteRequest(requestId);

      if (!mounted) return;

      if (_editingRequest?['id'] == requestId) {
        _cancelEditing();
      }

      _showMessage(AppLocalizations.of(context)!.pediatricFinal46);
    } on FirebaseException catch (e) {
      if (!mounted) return;

      debugPrint('Firestore delete error: ${e.code}');

      _showMessage(
        e.code == 'permission-denied'
            ? AppLocalizations.of(context)!.pediatricFinal12
            : AppLocalizations.of(context)!.pediatricFinal47,
      );
    } catch (_) {
      if (!mounted) return;

      _showMessage(AppLocalizations.of(context)!.pediatricFinal47);
    } finally {
      if (mounted) {
        setState(() {
          _isBusy = false;
        });
      }
    }
  }

  // ==========================================
  // DISPLAY REQUEST HISTORY FROM FIREBASE
  // ==========================================

  Widget _buildRequestHistory() {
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
            AppLocalizations.of(context)!.pediatricFinal48,
            style: const TextStyle(color: Colors.red),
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
          return Text(AppLocalizations.of(context)!.pediatricFinal49);
        }

        // Display request cards

        return Column(
          children: requests.map((doc) {
            final data = doc.data();

            final createdAt = data['createdAt'];

            final date = createdAt is Timestamp
                ? createdAt.toDate().toString().substring(0, 16)
                : AppLocalizations.of(context)!.pediatricFinal25;

            final request = <String, String>{
              'id': doc.id,

              'childName': data['childName']?.toString() ?? '',

              'medicine': data['medicine']?.toString() ?? '',

              'notes': data['notes']?.toString() ?? '',

              'status': data['status']?.toString() ?? 'Pending',

              'date': date,
            };

            return Card(
              margin: const EdgeInsets.only(bottom: 12),

              child: ListTile(
                leading: const Icon(
                  Icons.medication_outlined,
                  color: Colors.purple,
                ),

                title: Text(request['medicine'] ?? ''),

                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text('${AppLocalizations.of(context)!.pediatricFinal26}: ${request['childName']}'),

                    Text('${AppLocalizations.of(context)!.pediatricFinal50}: ${request['notes']}'),

                    Text('${AppLocalizations.of(context)!.pediatricFinal29}: ${_pediatricStatus(context, request['status'] ?? 'Pending')}'),

                    Text('${AppLocalizations.of(context)!.pediatricFinal51}: ${request['date']}'),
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
                              _editRequest(request);
                            },
                    ),

                    // Delete button
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),

                      onPressed: _isBusy
                          ? null
                          : () {
                              _deleteRequest(doc.id);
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
        title: Text(AppLocalizations.of(context)!.pediatricFinal38),
        backgroundColor: const Color(0xFFF3E8FF),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Form(
          key: _formKey,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,

            children: [
              const Icon(
                Icons.medication_outlined,
                size: 65,
                color: Colors.purple,
              ),

              const SizedBox(height: 12),

              Text(
                AppLocalizations.of(context)!.pediatricFinal52,

                textAlign: TextAlign.center,

                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 25),

              // CHILD NAME FIELD
              TextFormField(
                controller: _childNameController,
                enabled: !_isBusy,

                decoration: InputDecoration(
                  labelText: AppLocalizations.of(context)!.childCareBatch25,
                  border: const OutlineInputBorder(),

                  prefixIcon: Icon(Icons.child_care),
                ),

                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return AppLocalizations.of(context)!.pediatricFinal53;
                  }

                  if (value.trim().length > 100) {
                    return AppLocalizations.of(context)!.pediatricFinal54;
                  }

                  return null;
                },
              ),

              const SizedBox(height: 16),

              // MEDICINE NAME FIELD
              TextFormField(
                controller: _medicineController,
                enabled: !_isBusy,

                decoration: InputDecoration(
                  labelText: AppLocalizations.of(context)!.pediatricFinal55,
                  border: const OutlineInputBorder(),

                  prefixIcon: Icon(Icons.medication),
                ),

                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return AppLocalizations.of(context)!.pediatricFinal56;
                  }

                  if (value.trim().length > 200) {
                    return AppLocalizations.of(context)!.pediatricFinal57;
                  }

                  return null;
                },
              ),

              const SizedBox(height: 16),

              // PRESCRIPTION NOTES FIELD
              TextFormField(
                controller: _notesController,
                enabled: !_isBusy,
                maxLines: 3,

                decoration: InputDecoration(
                  labelText: AppLocalizations.of(context)!.pediatricFinal58,

                  hintText: AppLocalizations.of(context)!.pediatricFinal59,

                  border: const OutlineInputBorder(),
                ),

                validator: (value) {
                  if ((value?.trim().length ?? 0) > 2000) {
                    return AppLocalizations.of(context)!.pediatricFinal60;
                  }

                  return null;
                },
              ),

              const SizedBox(height: 24),

              // SUBMIT REQUEST BUTTON
              ElevatedButton.icon(
                onPressed: _isBusy ? null : _submitRequest,

                icon: _isBusy
                    ? const SizedBox(
                        width: 18,
                        height: 18,

                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.send),

                label: Text(
                  _editingRequest == null ? AppLocalizations.of(context)!.childCareBatch33 : AppLocalizations.of(context)!.babyRecordFinal42,
                ),

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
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

                  label: Text(AppLocalizations.of(context)!.babyRecordFinal43),
                ),
              ],

              const SizedBox(height: 20),

              const Divider(),

              const SizedBox(height: 12),

              // REQUEST HISTORY TITLE
              Text(
                AppLocalizations.of(context)!.pediatricFinal61,

                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 12),

              // FIREBASE REQUEST HISTORY
              _buildRequestHistory(),

              // DISCLAIMER
              Text(
                AppLocalizations.of(context)!.pediatricFinal62,

                textAlign: TextAlign.center,

                style: const TextStyle(color: Colors.black54, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

String _pediatricStatus(BuildContext context, String status) {
  final l10n = AppLocalizations.of(context)!;
  switch (status) {
    case 'Pending': return l10n.childCareBatch36;
    case 'In Progress': return l10n.childCareBatch37;
    case 'Completed': return l10n.childCareBatch38;
    case 'Confirmed': return l10n.bookingBatch39;
    case 'Cancelled': return l10n.bookingBatch15;
    default: return status;
  }
}
