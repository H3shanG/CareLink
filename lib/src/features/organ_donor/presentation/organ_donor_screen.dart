import 'package:carelink/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

import '../data/organ_donor_repository.dart';

class OrganDonorScreen extends StatefulWidget {
  const OrganDonorScreen({super.key});

  @override
  State<OrganDonorScreen> createState() => _OrganDonorScreenState();
}

class _OrganDonorScreenState extends State<OrganDonorScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();

  String? _selectedGender;
  final List<String> _selectedOrgans = [];
  bool _hasGivenConsent = false;

  final _repo = OrganDonorRepository();
  bool _submitting = false;

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.donationBatch51),
        centerTitle: true,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Icon(Icons.volunteer_activism, size: 70, color: Colors.red),
            const SizedBox(height: 16),

            Text(
              AppLocalizations.of(context)!.donationBatch52,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            Text(
              AppLocalizations.of(context)!.donationBatch53,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),

            Text(
              AppLocalizations.of(context)!.donationBatch54,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: AppLocalizations.of(context)!.donationBatch55,
                hintText: AppLocalizations.of(context)!.donationBatch56,
                border: const OutlineInputBorder(),
                prefixIcon: const Icon(Icons.person),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return AppLocalizations.of(context)!.donationBatch57;
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _ageController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: AppLocalizations.of(context)!.donationBatch58,
                hintText: AppLocalizations.of(context)!.donationBatch59,
                border: const OutlineInputBorder(),
                prefixIcon: Icon(Icons.calendar_today),
              ),
              validator: (value) {
                final age = int.tryParse(value ?? '');
                if (age == null || age < 18 || age > 120) {
                  return AppLocalizations.of(context)!.donationBatch60;
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: AppLocalizations.of(context)!.donationBatch61,
                hintText: AppLocalizations.of(context)!.donationBatch62,
                border: const OutlineInputBorder(),
                prefixIcon: const Icon(Icons.phone),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return AppLocalizations.of(context)!.donationBatch63;
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _addressController,
              maxLines: 2,
              decoration: InputDecoration(
                labelText: AppLocalizations.of(context)!.donationBatch64,
                hintText: AppLocalizations.of(context)!.donationBatch65,
                border: const OutlineInputBorder(),
                prefixIcon: const Icon(Icons.home),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return AppLocalizations.of(context)!.donationBatch66;
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            DropdownButtonFormField<String>(
              decoration: InputDecoration(
                labelText: AppLocalizations.of(context)!.donationBatch67,
                border: const OutlineInputBorder(),
                prefixIcon: Icon(Icons.person_outline),
              ),
              initialValue: _selectedGender,
              items: ['Male', 'Female', 'Other']
                  .map(
                    (gender) =>
                        DropdownMenuItem(value: gender, child: Text(switch (gender) { 'Male' => AppLocalizations.of(context)!.donationBatch68, 'Female' => AppLocalizations.of(context)!.donationBatch69, 'Other' => AppLocalizations.of(context)!.donationBatch70, _ => gender })),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  _selectedGender = value;
                });
              },
              validator: (value) {
                if (value == null) {
                  return AppLocalizations.of(context)!.donationBatch71;
                }
                return null;
              },
            ),
            const SizedBox(height: 24),

            Text(
              AppLocalizations.of(context)!.donationBatch72,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            Text(
              AppLocalizations.of(context)!.donationBatch73,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            ...[
              'Kidneys',
              'Liver',
              'Heart',
              'Lungs',
              'Pancreas',
              'Corneas',
            ].map((organ) {
              return CheckboxListTile(
                title: Text(switch (organ) { 'Kidneys' => AppLocalizations.of(context)!.donationBatch74, 'Liver' => AppLocalizations.of(context)!.donationBatch75, 'Heart' => AppLocalizations.of(context)!.donationBatch76, 'Lungs' => AppLocalizations.of(context)!.donationBatch77, 'Pancreas' => AppLocalizations.of(context)!.donationBatch78, 'Corneas' => AppLocalizations.of(context)!.donationBatch79, _ => organ }),
                value: _selectedOrgans.contains(organ),
                onChanged: (selected) {
                  setState(() {
                    if (selected == true) {
                      _selectedOrgans.add(organ);
                    } else {
                      _selectedOrgans.remove(organ);
                    }
                  });
                },
              );
            }),

            const SizedBox(height: 16),

            CheckboxListTile(
              title: Text(
                AppLocalizations.of(context)!.donationBatch80,
              ),
              value: _hasGivenConsent,
              onChanged: (value) {
                setState(() {
                  _hasGivenConsent = value ?? false;
                });
              },
              controlAffinity: ListTileControlAffinity.leading,
            ),
            const SizedBox(height: 20),

            SizedBox(
              height: 50,
              child: ElevatedButton(
                onPressed: _submitting ? null : _registerDonor,
                child: _submitting
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(
                        AppLocalizations.of(context)!.donationBatch81,
                        style: const TextStyle(fontSize: 16),
                      ),
              ),
            ),
            const SizedBox(height: 20),

            Text(
              AppLocalizations.of(context)!.donationBatch82,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _registerDonor() async {
    if (_submitting) return;
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_selectedOrgans.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.donationBatch83)),
      );
      return;
    }

    if (!_hasGivenConsent) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.donationBatch84)),
      );
      return;
    }

    setState(() => _submitting = true);
    try {
      await _repo
          .saveMyRegistration(
            fullName: _nameController.text.trim(),
            age: int.parse(_ageController.text.trim()),
            phone: _phoneController.text.trim(),
            address: _addressController.text.trim(),
            gender: _selectedGender!,
            organs: List<String>.from(_selectedOrgans),
            consentGiven: _hasGivenConsent,
          )
          .timeout(const Duration(seconds: 15));
    } catch (e) {
      debugPrint('Organ donor registration failed: $e');
      if (!mounted) return;
      setState(() => _submitting = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.donationBatch85),
        ),
      );
      return;
    }

    if (!mounted) return;
    setState(() => _submitting = false);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(AppLocalizations.of(context)!.donationBatch86),
          content: Text(
            AppLocalizations.of(context)!.donationBatch96(_nameController.text.trim()),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text(AppLocalizations.of(context)!.donationBatch87),
            ),
          ],
        );
      },
    );
  }
}