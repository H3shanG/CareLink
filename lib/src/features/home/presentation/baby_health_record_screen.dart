import 'package:carelink/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'baby_health_record_store.dart';

class BabyHealthRecordScreen extends StatelessWidget {
  const BabyHealthRecordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.hasError) {
          return Scaffold(
            body: Center(child: Text(l10n.babyRecordFinal1)),
          );
        }

        final user = snapshot.data;

        if (user == null) {
          return Scaffold(
            appBar: AppBar(title: Text(l10n.babyRecordFinal2)),
            body: Center(
              child: Text(l10n.babyRecordFinal3),
            ),
          );
        }

        return _BabyHealthRecordForm(key: ValueKey(user.uid));
      },
    );
  }
}

class _BabyHealthRecordForm extends StatefulWidget {
  const _BabyHealthRecordForm({super.key});

  @override
  State<_BabyHealthRecordForm> createState() => _BabyHealthRecordFormState();
}

class _BabyHealthRecordFormState extends State<_BabyHealthRecordForm> {
  AppLocalizations get l10n => AppLocalizations.of(context)!;
  // Form key
  final _formKey = GlobalKey<FormState>();

  // Text controllers
  final _nameController = TextEditingController();
  final _weightController = TextEditingController();
  final _heightController = TextEditingController();

  // Firebase backend service
  final BabyHealthRecordStore _store = BabyHealthRecordStore();

  late final Stream<QuerySnapshot<Map<String, dynamic>>> _recordsStream;

  // Form variables
  DateTime? _dateOfBirth;
  String _bloodGroup = 'Unknown';

  // Editing and loading states
  String? _editingRecordId;
  bool _isSaving = false;
  bool _isDeleting = false;

  static const List<String> _bloodGroups = [
    'Unknown',
    'A+',
    'A-',
    'B+',
    'B-',
    'AB+',
    'AB-',
    'O+',
    'O-',
  ];

  bool get _isBusy => _isSaving || _isDeleting;

  @override
  void initState() {
    super.initState();

    // Listen to Firebase records
    _recordsStream = _store.getRecords();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _weightController.dispose();
    _heightController.dispose();

    super.dispose();
  }

  // ==========================================
  // SHOW MESSAGE
  // ==========================================

  void _showMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  // ==========================================
  // FORMAT DATE
  // ==========================================

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  // ==========================================
  // SELECT DATE OF BIRTH
  // ==========================================

  Future<void> _selectDate() async {
    final now = DateTime.now();

    final pickedDate = await showDatePicker(
      context: context,
      initialDate: _dateOfBirth ?? now,
      firstDate: DateTime(2000),
      lastDate: now,
    );

    if (!mounted || pickedDate == null) return;

    setState(() {
      _dateOfBirth = pickedDate;
    });
  }

  // ==========================================
  // CLEAR FORM
  // ==========================================

  void _clearForm() {
    _formKey.currentState?.reset();

    setState(() {
      _editingRecordId = null;

      _nameController.clear();
      _weightController.clear();
      _heightController.clear();

      _dateOfBirth = null;
      _bloodGroup = 'Unknown';
    });
  }

  // ==========================================
  // CANCEL EDITING
  // ==========================================

  void _cancelEditing() {
    _clearForm();
  }

  // ==========================================
  // EDIT EXISTING RECORD
  // ==========================================

  void _editRecord(String recordId, Map<String, dynamic> record) {
    final dob = record['dob'];
    final bloodGroup = record['bloodGroup']?.toString() ?? 'Unknown';

    _formKey.currentState?.reset();

    setState(() {
      _editingRecordId = recordId;

      _nameController.text = record['name']?.toString() ?? '';

      _weightController.text = record['weight']?.toString() ?? '';

      _heightController.text = record['height']?.toString() ?? '';

      _bloodGroup = _bloodGroups.contains(bloodGroup) ? bloodGroup : 'Unknown';

      _dateOfBirth = dob is Timestamp ? dob.toDate() : null;
    });

    _showMessage(l10n.babyRecordFinal4);
  }

  // ==========================================
  // CREATE OR UPDATE RECORD
  // ==========================================

  Future<void> _saveProfile() async {
    if (_isBusy) return;

    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_dateOfBirth == null) {
      _showMessage(l10n.babyRecordFinal5);
      return;
    }

    final weight = double.tryParse(_weightController.text.trim());

    final height = double.tryParse(_heightController.text.trim());

    if (weight == null ||
        height == null ||
        !weight.isFinite ||
        !height.isFinite ||
        weight <= 0 ||
        weight > 300 ||
        height <= 0 ||
        height > 250) {
      _showMessage(l10n.babyRecordFinal6);
      return;
    }

    final name = _nameController.text.trim();
    final dob = _dateOfBirth!;
    final bloodGroup = _bloodGroup;
    final recordId = _editingRecordId;

    final isEditing = recordId != null;

    setState(() {
      _isSaving = true;
    });

    try {
      if (isEditing) {
        // UPDATE existing Firebase document

        await _store.updateRecord(
          recordId: recordId,
          name: name,
          dob: dob,
          bloodGroup: bloodGroup,
          weight: weight,
          height: height,
        );
      } else {
        // CREATE new Firebase document

        await _store.addRecord(
          name: name,
          dob: dob,
          bloodGroup: bloodGroup,
          weight: weight,
          height: height,
        );
      }

      if (!mounted) return;

      _clearForm();

      _showMessage(
        isEditing
            ? l10n.babyRecordFinal7
            : l10n.babyRecordFinal8,
      );
    } on FirebaseException catch (e) {
      if (!mounted) return;

      debugPrint('Firestore save error: ${e.code}');

      if (e.code == 'permission-denied') {
        _showMessage(l10n.babyRecordFinal9);
      } else {
        _showMessage(l10n.babyRecordFinal10);
      }
    } catch (_) {
      if (!mounted) return;

      _showMessage(l10n.babyRecordFinal11);
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  // ==========================================
  // DELETE RECORD
  // ==========================================

  Future<void> _deleteRecord(String recordId) async {
    if (_isBusy) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(l10n.babyRecordFinal12),
          content: Text(
            l10n.babyRecordFinal13,
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: Text(l10n.babyRecordFinal14),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: Text(l10n.babyRecordFinal15, style: const TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !mounted || _isBusy) {
      return;
    }

    setState(() {
      _isDeleting = true;
    });

    try {
      await _store.deleteRecord(recordId);

      if (!mounted) return;

      if (_editingRecordId == recordId) {
        _clearForm();
      }

      _showMessage(l10n.babyRecordFinal16);
    } on FirebaseException catch (e) {
      if (!mounted) return;

      debugPrint('Firestore delete error: ${e.code}');

      _showMessage(
        e.code == 'permission-denied'
            ? l10n.babyRecordFinal17
            : l10n.babyRecordFinal18,
      );
    } catch (_) {
      if (!mounted) return;

      _showMessage(l10n.babyRecordFinal18);
    } finally {
      if (mounted) {
        setState(() {
          _isDeleting = false;
        });
      }
    }
  }

  // ==========================================
  // DISPLAY FIREBASE RECORDS
  // ==========================================

  Widget _buildRecordHistory() {
    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: _recordsStream,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          final error = snapshot.error;

          if (error is FirebaseException) {
            debugPrint('Firestore read error: ${error.code}');
          }

          return Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              l10n.babyRecordFinal19,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.red),
            ),
          );
        }

        if (snapshot.connectionState == ConnectionState.waiting &&
            !snapshot.hasData) {
          return const Padding(
            padding: EdgeInsets.all(20),
            child: Center(child: CircularProgressIndicator()),
          );
        }

        final records = snapshot.data?.docs.toList() ?? [];

        // Sort newest records first
        records.sort((a, b) {
          final aTime = a.data()['updatedAt'];
          final bTime = b.data()['updatedAt'];

          final aDate = aTime is Timestamp
              ? aTime.toDate()
              : DateTime.fromMillisecondsSinceEpoch(0);

          final bDate = bTime is Timestamp
              ? bTime.toDate()
              : DateTime.fromMillisecondsSinceEpoch(0);

          return bDate.compareTo(aDate);
        });

        if (records.isEmpty) {
          return Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const Icon(Icons.folder_open, size: 50, color: Colors.black54),
                const SizedBox(height: 10),
                Text(
                  l10n.babyRecordFinal20,
                  style: const TextStyle(color: Colors.black54),
                ),
              ],
            ),
          );
        }

        return Column(
          children: records.map((doc) {
            final record = doc.data();

            final dob = record['dob'];
            final updatedAt = record['updatedAt'];

            final dobText = dob is Timestamp
                ? _formatDate(dob.toDate())
                : l10n.babyRecordFinal21;

            final recordedText = updatedAt is Timestamp
                ? updatedAt.toDate().toString().substring(0, 16)
                : l10n.babyRecordFinal22;

            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xFFEAF8F4),
                    child: Icon(Icons.child_care, color: Colors.teal),
                  ),
                  title: Text(
                    record['name']?.toString() ?? l10n.babyRecordFinal21,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 8),

                      Text('${l10n.babyRecordFinal23}: $dobText'),

                      Text(
                        '${l10n.babyRecordFinal24}: ${record['bloodGroup'] == null || record['bloodGroup'] == 'Unknown' ? l10n.babyRecordFinal21 : record['bloodGroup']}',
                      ),

                      Text(
                        '${l10n.babyRecordFinal25}: '
                        '${record['weight'] ?? '-'} kg',
                      ),

                      Text(
                        '${l10n.babyRecordFinal26}: '
                        '${record['height'] ?? '-'} cm',
                      ),

                      const SizedBox(height: 5),

                      Text(
                        '${l10n.babyRecordFinal27}: $recordedText',
                        style: const TextStyle(
                          fontSize: 11,
                          color: Colors.black54,
                        ),
                      ),

                      if (doc.metadata.hasPendingWrites)
                        Text(
                          l10n.babyRecordFinal28,
                          style: const TextStyle(color: Colors.orange, fontSize: 11),
                        ),
                    ],
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // EDIT BUTTON

                      IconButton(
                        tooltip: l10n.babyRecordFinal29,
                        icon: const Icon(Icons.edit, color: Colors.blue),
                        onPressed: _isBusy
                            ? null
                            : () {
                                _editRecord(doc.id, record);
                              },
                      ),

                      // DELETE BUTTON
                      IconButton(
                        tooltip: l10n.babyRecordFinal30,
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: _isBusy
                            ? null
                            : () {
                                _deleteRecord(doc.id);
                              },
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }

  // ==========================================
  // BUILD USER INTERFACE
  // ==========================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.babyRecordFinal2),
        backgroundColor: const Color(0xFFEAF8F4),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,

          children: [
            // BABY ICON

            const Icon(Icons.child_care, size: 65, color: Colors.teal),

            const SizedBox(height: 12),

            // PAGE TITLE
            Text(
              _editingRecordId == null ? l10n.babyRecordFinal31 : l10n.babyRecordFinal32,

              textAlign: TextAlign.center,

              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 24),

            // BABY PROFILE FORM
            Form(
              key: _formKey,

              child: Column(
                children: [
                  // BABY NAME

                  TextFormField(
                    controller: _nameController,

                    enabled: !_isBusy,

                    maxLength: 100,

                    decoration: InputDecoration(
                      labelText: l10n.babyRecordFinal33,
                      prefixIcon: const Icon(Icons.person),
                      border: const OutlineInputBorder(),
                    ),

                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return l10n.babyRecordFinal34;
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 16),

                  // DATE OF BIRTH
                  SizedBox(
                    width: double.infinity,

                    child: OutlinedButton.icon(
                      onPressed: _isBusy ? null : _selectDate,

                      icon: const Icon(Icons.calendar_month),

                      label: Text(
                        _dateOfBirth == null
                            ? l10n.babyRecordFinal35
                            : '${l10n.babyRecordFinal36}: ${_formatDate(_dateOfBirth!)}',
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // BLOOD GROUP
                  DropdownButtonFormField<String>(
                    key: ValueKey('$_editingRecordId-$_bloodGroup'),

                    initialValue: _bloodGroup,
                    isExpanded: true,

                    decoration: InputDecoration(
                      labelText: l10n.babyRecordFinal24,
                      prefixIcon: const Icon(Icons.bloodtype),
                      border: const OutlineInputBorder(),
                    ),

                    items: _bloodGroups.map((group) {
                      return DropdownMenuItem<String>(
                        value: group,
                        child: Text(group == 'Unknown' ? l10n.babyRecordFinal21 : group),
                      );
                    }).toList(),

                    onChanged: _isBusy
                        ? null
                        : (value) {
                            if (value != null) {
                              setState(() {
                                _bloodGroup = value;
                              });
                            }
                          },
                  ),

                  const SizedBox(height: 16),

                  // WEIGHT
                  TextFormField(
                    controller: _weightController,

                    enabled: !_isBusy,

                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),

                    decoration: InputDecoration(
                      labelText: l10n.babyRecordFinal37,
                      prefixIcon: const Icon(Icons.monitor_weight),
                      border: const OutlineInputBorder(),
                    ),

                    validator: (value) {
                      final number = double.tryParse(value?.trim() ?? '');

                      if (number == null ||
                          !number.isFinite ||
                          number <= 0 ||
                          number > 300) {
                        return l10n.babyRecordFinal38;
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 16),

                  // HEIGHT
                  TextFormField(
                    controller: _heightController,

                    enabled: !_isBusy,

                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),

                    decoration: InputDecoration(
                      labelText: l10n.babyRecordFinal39,
                      prefixIcon: const Icon(Icons.height),
                      border: const OutlineInputBorder(),
                    ),

                    validator: (value) {
                      final number = double.tryParse(value?.trim() ?? '');

                      if (number == null ||
                          !number.isFinite ||
                          number <= 0 ||
                          number > 250) {
                        return l10n.babyRecordFinal40;
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 20),

                  // SAVE BUTTON
                  SizedBox(
                    width: double.infinity,
                    height: 50,

                    child: ElevatedButton(
                      onPressed: _isBusy ? null : _saveProfile,

                      child: _isSaving
                          ? const SizedBox(
                              width: 22,
                              height: 22,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Text(
                              _editingRecordId == null
                                  ? l10n.babyRecordFinal41
                                  : l10n.babyRecordFinal42,
                            ),
                    ),
                  ),

                  // CANCEL EDITING BUTTON
                  if (_editingRecordId != null) ...[
                    const SizedBox(height: 10),

                    TextButton.icon(
                      onPressed: _isBusy ? null : _cancelEditing,

                      icon: const Icon(Icons.close),

                      label: Text(l10n.babyRecordFinal43),
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 30),

            const Divider(),

            const SizedBox(height: 10),

            // RECORD HISTORY TITLE
            Text(
              l10n.babyRecordFinal44,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            if (_isDeleting) const LinearProgressIndicator(),

            // REAL-TIME FIREBASE RECORDS
            _buildRecordHistory(),

            const SizedBox(height: 16),

            Text(
              l10n.babyRecordFinal45,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }
}
