import 'package:carelink/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'emergency_transport_request_store.dart';

class EmergencyTransportScreen extends StatelessWidget {
  const EmergencyTransportScreen({super.key});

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
              title: Text(AppLocalizations.of(context)!.emergencyBatch1),
              backgroundColor: const Color(0xFFFFE7EA),
            ),
            body: Center(
              child: Text(AppLocalizations.of(context)!.emergencyBatch2),
            ),
          );
        }

        return _EmergencyTransportContent(
          key: ValueKey(snapshot.data!.uid),
          userId: snapshot.data!.uid,
        );
      },
    );
  }
}

class _EmergencyTransportContent extends StatefulWidget {
  final String userId;

  const _EmergencyTransportContent({super.key, required this.userId});

  @override
  State<_EmergencyTransportContent> createState() =>
      _EmergencyTransportContentState();
}

class _EmergencyTransportContentState
    extends State<_EmergencyTransportContent> {
  final _formKey = GlobalKey<FormState>();

  final EmergencyTransportRequestStore _store =
      EmergencyTransportRequestStore();

  late final Stream<QuerySnapshot<Map<String, dynamic>>> _requestsStream;

  final _locationController = TextEditingController();
  final _contactController = TextEditingController();
  final _detailsController = TextEditingController();

  String? _editingRequestId;

  bool _isBusy = false;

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
    _locationController.dispose();
    _contactController.dispose();
    _detailsController.dispose();

    super.dispose();
  }

  // ==========================================
  // CHECK LOGGED-IN USER
  // ==========================================

  bool get _isCurrentUser =>
      FirebaseAuth.instance.currentUser?.uid == widget.userId;

  // ==========================================
  // DISPLAY MESSAGES
  // ==========================================

  void _showMessage(String message) {
    if (!mounted || !_isCurrentUser) return;

    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  // ==========================================
  // CLEAR FORM
  // ==========================================

  void _clearForm() {
    _locationController.clear();
    _contactController.clear();
    _detailsController.clear();

    setState(() {
      _editingRequestId = null;
    });

    _formKey.currentState?.reset();
  }

  // ==========================================
  // EDIT EXISTING REQUEST
  // ==========================================

  void _editRequest(QueryDocumentSnapshot<Map<String, dynamic>> doc) {
    if (_isBusy || !_isCurrentUser) return;

    final request = doc.data();

    setState(() {
      _editingRequestId = doc.id;

      _locationController.text = request['location']?.toString() ?? '';

      _contactController.text = request['contact']?.toString() ?? '';

      _detailsController.text = request['details']?.toString() ?? '';
    });
  }

  // ==========================================
  // CREATE OR UPDATE FIREBASE REQUEST
  // ==========================================

  Future<void> _submitRequest() async {
    if (_isBusy || !_isCurrentUser) return;

    if (!_formKey.currentState!.validate()) return;

    FocusScope.of(context).unfocus();

    final requestId = _editingRequestId;

    final location = _locationController.text.trim();
    final contact = _contactController.text.trim();
    final details = _detailsController.text.trim();

    setState(() {
      _isBusy = true;
    });

    try {
      if (requestId != null) {
        await _store.updateRequest(
          requestId: requestId,
          location: location,
          contact: contact,
          details: details,
        );
      } else {
        await _store.addRequest(
          location: location,
          contact: contact,
          details: details,
        );
      }

      if (!mounted || !_isCurrentUser) return;

      _clearForm();

      _showMessage(
        requestId != null
            ? AppLocalizations.of(context)!.emergencyBatch3
            : AppLocalizations.of(context)!.emergencyBatch4,
      );
    } on FirebaseException catch (e) {
      debugPrint('Emergency transport Firebase error: ${e.code}');

      _showMessage(
        e.code == 'permission-denied'
            ? AppLocalizations.of(context)!.emergencyBatch5
            : AppLocalizations.of(context)!.emergencyBatch6,
      );
    } on ArgumentError catch (e) {
      _showMessage(
        e.message?.toString() ?? AppLocalizations.of(context)!.emergencyBatch7,
      );
    } on StateError catch (e) {
      _showMessage(e.message);
    } catch (_) {
      _showMessage(AppLocalizations.of(context)!.emergencyBatch8);
    } finally {
      if (mounted) {
        setState(() {
          _isBusy = false;
        });
      }
    }
  }

  // ==========================================
  // DELETE FIREBASE REQUEST
  // ==========================================

  Future<void> _deleteRequest(String requestId) async {
    if (_isBusy || !_isCurrentUser) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(AppLocalizations.of(context)!.emergencyBatch9),
          content: Text(AppLocalizations.of(context)!.emergencyBatch10),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: Text(AppLocalizations.of(context)!.emergencyBatch11),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: Text(
                AppLocalizations.of(context)!.emergencyBatch12,
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );

    if (!mounted || confirmed != true || _isBusy || !_isCurrentUser) {
      return;
    }

    setState(() {
      _isBusy = true;
    });

    try {
      await _store.deleteRequest(requestId);

      if (!mounted || !_isCurrentUser) return;

      if (_editingRequestId == requestId) {
        _clearForm();
      }

      _showMessage(AppLocalizations.of(context)!.emergencyBatch13);
    } on FirebaseException catch (e) {
      debugPrint('Emergency transport delete error: ${e.code}');

      _showMessage(
        e.code == 'permission-denied'
            ? AppLocalizations.of(context)!.emergencyBatch14
            : AppLocalizations.of(context)!.emergencyBatch15,
      );
    } on StateError catch (e) {
      _showMessage(e.message);
    } catch (_) {
      _showMessage(AppLocalizations.of(context)!.emergencyBatch16);
    } finally {
      if (mounted) {
        setState(() {
          _isBusy = false;
        });
      }
    }
  }

  // ==========================================
  // FORMAT FIRESTORE TIMESTAMP
  // ==========================================

  String _formatDate(dynamic value) {
    if (value is Timestamp) {
      return value.toDate().toLocal().toString().substring(0, 16);
    }

    return AppLocalizations.of(context)!.emergencyBatch17;
  }

  // ==========================================
  // VALIDATE CONTACT NUMBER
  // ==========================================

  String? _validateContact(String? value) {
    final contact = value?.trim() ?? '';

    if (contact.isEmpty) {
      return AppLocalizations.of(context)!.emergencyBatch18;
    }

    final validPhone = RegExp(r'^\+?[0-9][0-9\s-]*$').hasMatch(contact);

    final digitCount = contact.replaceAll(RegExp(r'[^0-9]'), '').length;

    if (!validPhone ||
        digitCount < 7 ||
        digitCount > 15 ||
        contact.length > 30) {
      return AppLocalizations.of(context)!.emergencyBatch19;
    }

    return null;
  }

  // ==========================================
  // FIREBASE REQUEST HISTORY
  // ==========================================

  Widget _buildRequestHistory() {
    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: _requestsStream,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          final error = snapshot.error;

          if (error is FirebaseException) {
            debugPrint('Emergency request history error: ${error.code}');
          }

          return Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              AppLocalizations.of(context)!.emergencyBatch20,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.red),
            ),
          );
        }

        if (snapshot.connectionState == ConnectionState.waiting &&
            !snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        final requests = snapshot.data?.docs.where((doc) => doc.data().containsKey('location') && doc.data().containsKey('contact')).toList() ?? [];

        // Sort newest requests first.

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

        if (requests.isEmpty) {
          return const SizedBox.shrink();
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              AppLocalizations.of(context)!.emergencyBatch21,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            ...requests.map((doc) {
              final request = doc.data();

              return Card(
                child: ListTile(
                  leading: const Icon(Icons.history, color: Colors.red),

                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.blue),
                        tooltip: AppLocalizations.of(context)!.emergencyBatch22,
                        onPressed: _isBusy
                            ? null
                            : () {
                                _editRequest(doc);
                              },
                      ),

                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        tooltip: AppLocalizations.of(context)!.emergencyBatch9,
                        onPressed: _isBusy
                            ? null
                            : () {
                                _deleteRequest(doc.id);
                              },
                      ),
                    ],
                  ),

                  title: Text(
                    '${AppLocalizations.of(context)!.emergencyBatch23} ${request['location'] ?? ''}',
                  ),

                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${AppLocalizations.of(context)!.emergencyBatch24} ${request['contact'] ?? ''}',
                      ),

                      Text(
                        '${AppLocalizations.of(context)!.emergencyBatch25} ${request['details'] ?? ''}',
                      ),

                      Text(
                        '${AppLocalizations.of(context)!.emergencyBatch26} '
                        '${_formatDate(request['createdAt'])}',
                      ),

                      Text(AppLocalizations.of(context)!.emergencyBatch27),
                    ],
                  ),
                ),
              );
            }),
          ],
        );
      },
    );
  }

  // ==========================================
  // ORIGINAL FRONTEND DESIGN
  // ==========================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.emergencyBatch1),
        backgroundColor: const Color(0xFFFFE7EA),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Form(
          key: _formKey,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,

            children: [
              const Icon(Icons.emergency, size: 65, color: Colors.red),

              const SizedBox(height: 12),

              Text(
                AppLocalizations.of(context)!.emergencyBatch28,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 12),

              Text(
                AppLocalizations.of(context)!.emergencyBatch29,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 24),

              // PICKUP LOCATION
              TextFormField(
                controller: _locationController,
                enabled: !_isBusy,

                decoration: InputDecoration(
                  labelText: AppLocalizations.of(context)!.emergencyBatch30,
                  prefixIcon: Icon(Icons.location_on),
                  border: OutlineInputBorder(),
                ),

                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return AppLocalizations.of(context)!.emergencyBatch31;
                  }

                  if (value.trim().length > 500) {
                    return AppLocalizations.of(context)!.emergencyBatch32;
                  }

                  return null;
                },
              ),

              const SizedBox(height: 16),

              // CONTACT NUMBER
              TextFormField(
                controller: _contactController,
                enabled: !_isBusy,
                keyboardType: TextInputType.phone,

                decoration: InputDecoration(
                  labelText: AppLocalizations.of(context)!.emergencyBatch33,
                  prefixIcon: Icon(Icons.phone),
                  border: OutlineInputBorder(),
                ),

                validator: _validateContact,
              ),

              const SizedBox(height: 16),

              // EMERGENCY DETAILS
              TextFormField(
                controller: _detailsController,
                enabled: !_isBusy,
                maxLines: 3,

                decoration: InputDecoration(
                  labelText: AppLocalizations.of(context)!.emergencyBatch34,
                  prefixIcon: Icon(Icons.description),
                  border: OutlineInputBorder(),
                ),

                validator: (value) {
                  if ((value?.trim().length ?? 0) > 2000) {
                    return AppLocalizations.of(context)!.emergencyBatch35;
                  }

                  return null;
                },
              ),

              const SizedBox(height: 24),

              // SUBMIT OR UPDATE REQUEST
              ElevatedButton.icon(
                onPressed: _isBusy ? null : _submitRequest,

                icon: const Icon(Icons.send),

                label: Text(
                  _isBusy
                      ? AppLocalizations.of(context)!.emergencyBatch36
                      : _editingRequestId == null
                      ? AppLocalizations.of(context)!.emergencyBatch37
                      : AppLocalizations.of(context)!.emergencyBatch38,
                ),

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(16),
                ),
              ),

              // CANCEL EDITING
              if (_editingRequestId != null)
                TextButton(
                  onPressed: _isBusy ? null : _clearForm,
                  child: Text(AppLocalizations.of(context)!.emergencyBatch39),
                ),

              if (_isBusy)
                const Padding(
                  padding: EdgeInsets.only(top: 12),
                  child: LinearProgressIndicator(color: Colors.red),
                ),

              const SizedBox(height: 24),

              // FIREBASE REQUEST HISTORY
              _buildRequestHistory(),
            ],
          ),
        ),
      ),
    );
  }
}
