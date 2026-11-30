import 'package:carelink/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'child_care_request_store.dart';

class SickChildCareScreen extends StatelessWidget {
  const SickChildCareScreen({super.key});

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
              title: Text(AppLocalizations.of(context)!.childCareBatch1),
              backgroundColor: const Color(0xFFFFE4EC),
            ),
            body: Center(
              child: Text(AppLocalizations.of(context)!.childCareBatch2),
            ),
          );
        }

        return _SickChildCareForm(key: ValueKey(snapshot.data!.uid));
      },
    );
  }
}

class _SickChildCareForm extends StatefulWidget {
  const _SickChildCareForm({super.key});

  @override
  State<_SickChildCareForm> createState() => _SickChildCareFormState();
}

class _SickChildCareFormState extends State<_SickChildCareForm> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  final _symptomsController = TextEditingController();

  // Firebase backend store
  final ChildCareRequestStore _store = ChildCareRequestStore();

  late final Stream<QuerySnapshot<Map<String, dynamic>>> _requestsStream;

  // Loading state
  bool _isBusy = false;

  static const List<String> _statuses = ['Pending', 'In Progress', 'Completed'];

  @override
  void initState() {
    super.initState();

    // Listen to requests from Firebase
    _requestsStream = _store.getRequests();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    _symptomsController.dispose();
    super.dispose();
  }

  // ==========================================
  // DISPLAY MESSAGE
  // ==========================================

  void _showMessage(String message, {bool isError = false}) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : Colors.green,
      ),
    );
  }

  // ==========================================
  // CREATE CHILD CARE REQUEST
  // ==========================================

  Future<void> _submitRequest() async {
    if (_isBusy) return;

    if (!_formKey.currentState!.validate()) {
      return;
    }

    final name = _nameController.text.trim();
    final age = int.tryParse(_ageController.text.trim());
    final symptoms = _symptomsController.text.trim();

    if (age == null || age < 0 || age > 17) {
      _showMessage(
        AppLocalizations.of(context)!.childCareBatch3,
        isError: true,
      );
      return;
    }

    setState(() {
      _isBusy = true;
    });

    try {
      await _store.addRequest(name: name, age: age, symptoms: symptoms);

      if (!mounted) return;

      _nameController.clear();
      _ageController.clear();
      _symptomsController.clear();

      _showMessage(AppLocalizations.of(context)!.childCareBatch4);
    } on FirebaseException catch (e) {
      if (!mounted) return;
      debugPrint('Firestore create error: ${e.code}');

      _showMessage(
        e.code == 'permission-denied'
            ? AppLocalizations.of(context)!.childCareBatch5
            : AppLocalizations.of(context)!.childCareBatch6,
        isError: true,
      );
    } catch (_) {
      if (!mounted) return;
      _showMessage(
        AppLocalizations.of(context)!.childCareBatch7,
        isError: true,
      );
    } finally {
      if (mounted) {
        setState(() {
          _isBusy = false;
        });
      }
    }
  }

  // ==========================================
  // UPDATE REQUEST STATUS
  // ==========================================

  Future<void> _updateStatus(String requestId, String newStatus) async {
    if (_isBusy) return;

    setState(() {
      _isBusy = true;
    });

    try {
      await _store.updateStatus(requestId: requestId, status: newStatus);
      if (!mounted) return;

      _showMessage(AppLocalizations.of(context)!.childCareBatch8);
    } on FirebaseException catch (e) {
      if (!mounted) return;
      debugPrint('Firestore update error: ${e.code}');

      _showMessage(
        e.code == 'permission-denied'
            ? AppLocalizations.of(context)!.childCareBatch9
            : AppLocalizations.of(context)!.childCareBatch10,
        isError: true,
      );
    } catch (_) {
      if (!mounted) return;
      _showMessage(
        AppLocalizations.of(context)!.childCareBatch10,
        isError: true,
      );
    } finally {
      if (mounted) {
        setState(() {
          _isBusy = false;
        });
      }
    }
  }

  // ==========================================
  // DELETE CHILD CARE REQUEST
  // ==========================================

  Future<void> _deleteRequest(String requestId) async {
    if (_isBusy) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(AppLocalizations.of(dialogContext)!.childCareBatch11),
          content: Text(AppLocalizations.of(dialogContext)!.childCareBatch12),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: Text(AppLocalizations.of(dialogContext)!.childCareBatch13),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: Text(
                AppLocalizations.of(dialogContext)!.childCareBatch14,
                style: const TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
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

      _showMessage(AppLocalizations.of(context)!.childCareBatch15);
    } on FirebaseException catch (e) {
      if (!mounted) return;
      debugPrint('Firestore delete error: ${e.code}');

      _showMessage(
        e.code == 'permission-denied'
            ? AppLocalizations.of(context)!.childCareBatch9
            : AppLocalizations.of(context)!.childCareBatch16,
        isError: true,
      );
    } catch (_) {
      if (!mounted) return;
      _showMessage(
        AppLocalizations.of(context)!.childCareBatch16,
        isError: true,
      );
    } finally {
      if (mounted) {
        setState(() {
          _isBusy = false;
        });
      }
    }
  }

  // ==========================================
  // READ REQUEST HISTORY FROM FIREBASE
  // ==========================================

  Widget _buildRequestHistory() {
    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: _requestsStream,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          final error = snapshot.error;

          if (error is FirebaseException) {
            debugPrint('Firestore read error: ${error.code}');
          }

          return Text(
            AppLocalizations.of(context)!.childCareBatch17,
            style: const TextStyle(color: Colors.red),
          );
        }

        if (snapshot.connectionState == ConnectionState.waiting &&
            !snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        final requests = snapshot.data?.docs.toList() ?? [];

        // Display newest requests first
        requests.sort((a, b) {
          final aTime = a.data()['createdAt'];
          final bTime = b.data()['createdAt'];

          if (aTime is Timestamp && bTime is Timestamp) {
            return bTime.compareTo(aTime);
          }

          if (aTime is Timestamp) return 1;
          if (bTime is Timestamp) return -1;

          return 0;
        });

        if (requests.isEmpty) {
          return Text(AppLocalizations.of(context)!.childCareBatch18);
        }

        return Column(
          children: requests.map((doc) {
            final request = doc.data();

            final savedStatus = request['status']?.toString();

            final status = _statuses.contains(savedStatus)
                ? savedStatus!
                : 'Pending';

            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: const Icon(Icons.child_care, color: Colors.pink),

                title: Text(request['name']?.toString() ?? ''),

                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${AppLocalizations.of(context)!.childCareBatch19} ${request['age']}',
                    ),

                    Text(
                      '${AppLocalizations.of(context)!.childCareBatch20} ${request['symptoms']}',
                    ),

                    const SizedBox(height: 8),

                    DropdownButton<String>(
                      value: status,
                      isExpanded: true,
                      underline: const SizedBox(),

                      items: _statuses.map((value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(
                            switch (value) {
                              'Pending' => AppLocalizations.of(
                                context,
                              )!.childCareBatch36,
                              'In Progress' => AppLocalizations.of(
                                context,
                              )!.childCareBatch37,
                              'Completed' => AppLocalizations.of(
                                context,
                              )!.childCareBatch38,
                              _ => value,
                            },
                            style: TextStyle(
                              color: value == 'Completed'
                                  ? Colors.green
                                  : value == 'In Progress'
                                  ? Colors.blue
                                  : Colors.orange,
                            ),
                          ),
                        );
                      }).toList(),

                      onChanged: _isBusy
                          ? null
                          : (newStatus) {
                              if (newStatus != null && newStatus != status) {
                                _updateStatus(doc.id, newStatus);
                              }
                            },
                    ),

                    if (doc.metadata.hasPendingWrites)
                      Text(
                        AppLocalizations.of(context)!.childCareBatch21,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                  ],
                ),

                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline, color: Colors.red),
                  tooltip: AppLocalizations.of(context)!.childCareBatch22,
                  onPressed: _isBusy ? null : () => _deleteRequest(doc.id),
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }

  // ==========================================
  // EXISTING USER INTERFACE
  // ==========================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.childCareBatch1),
        backgroundColor: const Color(0xFFFFE4EC),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Form(
          key: _formKey,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Text(
                AppLocalizations.of(context)!.childCareBatch23,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Text(AppLocalizations.of(context)!.childCareBatch24),

              const SizedBox(height: 25),

              // CHILD NAME
              TextFormField(
                controller: _nameController,
                enabled: !_isBusy,

                decoration: InputDecoration(
                  labelText: AppLocalizations.of(context)!.childCareBatch25,
                  prefixIcon: const Icon(Icons.child_care),
                  border: const OutlineInputBorder(),
                ),

                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return AppLocalizations.of(context)!.childCareBatch26;
                  }

                  if (value.trim().length > 100) {
                    return AppLocalizations.of(context)!.childCareBatch27;
                  }

                  return null;
                },
              ),

              const SizedBox(height: 20),

              // CHILD AGE
              TextFormField(
                controller: _ageController,
                enabled: !_isBusy,
                keyboardType: TextInputType.number,

                decoration: InputDecoration(
                  labelText: AppLocalizations.of(context)!.childCareBatch28,
                  prefixIcon: const Icon(Icons.cake_outlined),
                  border: const OutlineInputBorder(),
                ),

                validator: (value) {
                  final age = int.tryParse(value?.trim() ?? '');

                  if (age == null || age < 0 || age > 17) {
                    return AppLocalizations.of(context)!.childCareBatch29;
                  }

                  return null;
                },
              ),

              const SizedBox(height: 20),

              // SYMPTOMS
              TextFormField(
                controller: _symptomsController,
                enabled: !_isBusy,
                maxLines: 4,

                decoration: InputDecoration(
                  labelText: AppLocalizations.of(context)!.childCareBatch30,
                  alignLabelWithHint: true,
                  prefixIcon: const Icon(Icons.medical_information_outlined),
                  border: const OutlineInputBorder(),
                ),

                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return AppLocalizations.of(context)!.childCareBatch31;
                  }

                  if (value.trim().length > 2000) {
                    return AppLocalizations.of(context)!.childCareBatch32;
                  }

                  return null;
                },
              ),

              const SizedBox(height: 30),

              // SUBMIT REQUEST BUTTON
              SizedBox(
                width: double.infinity,

                child: ElevatedButton(
                  onPressed: _isBusy ? null : _submitRequest,

                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF6B8A),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.all(16),
                  ),

                  child: _isBusy
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(AppLocalizations.of(context)!.childCareBatch33),
                ),
              ),

              const SizedBox(height: 12),

              Text(
                AppLocalizations.of(context)!.childCareBatch34,
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),

              // REQUEST HISTORY
              const SizedBox(height: 30),

              Text(
                AppLocalizations.of(context)!.childCareBatch35,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              _buildRequestHistory(),
            ],
          ),
        ),
      ),
    );
  }
}
