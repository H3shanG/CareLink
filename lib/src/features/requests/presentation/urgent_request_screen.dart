import 'package:carelink/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import '../data/urgent_request_store.dart';

class UrgentRequestScreen extends StatefulWidget {
  const UrgentRequestScreen({super.key});

  @override
  State<UrgentRequestScreen> createState() =>
      _UrgentRequestScreenState();
}

class _UrgentRequestScreenState
    extends State<UrgentRequestScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _locationController = TextEditingController();
  final _detailsController = TextEditingController();

  String? _selectedService;

  final List<String> _services = [
    'Emergency Transport',
    'Urgent Caregiver',
    'Blood Donation',
    'Medicine & Pharmacy',
    'Medical Equipment',
  ];

void _submitRequest() {
  final form = _formKey.currentState;
  final service = _selectedService;

  if (form == null || !form.validate() || service == null) {
    return;
  }

  UrgentRequestStore.addRequest({
    'service': service,
    'patientName': _nameController.text.trim(),
    'phone': _phoneController.text.trim(),
    'location': _locationController.text.trim(),
    'details': _detailsController.text.trim(),
    'status': 'Demo Only',
    'date': DateTime.now().toString(),
  });

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        AppLocalizations.of(context)!.requestsBatch20,
      ),
      backgroundColor: Colors.green,
    ),
  );

  Navigator.pop(context);
}



  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _locationController.dispose();
    _detailsController.dispose();
    super.dispose();
  }

  Widget _buildField(
    TextEditingController controller,
    String label,
    IconData icon, {
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
    bool required = true,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      validator: (value) {
        if (required &&
            (value == null || value.trim().isEmpty)) {
          return AppLocalizations.of(context)!.requestsBatch21;
        }
        if (keyboardType == TextInputType.phone && value != null &&
            !RegExp(r'^(?:0[0-9]{9}|\+94[0-9]{9})$').hasMatch(value.trim().replaceAll(RegExp(r'[ -]'), ''))) {
          return AppLocalizations.of(context)!.cleanupPhone;
        }
        return null;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.requestsBatch22),
        backgroundColor: const Color(0xFFFFE7EA),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Icon(
                Icons.emergency,
                color: Colors.red,
                size: 60,
              ),

              const SizedBox(height: 12),

              Text(
                AppLocalizations.of(context)!.requestsBatch23,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 16),

              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  AppLocalizations.of(context)!.requestsBatch24,
                  style: TextStyle(color: Colors.red),
                ),
              ),

              const SizedBox(height: 24),

              DropdownButtonFormField<String>(
                initialValue: _selectedService,
                isExpanded: true,
                decoration: InputDecoration(
                  labelText: AppLocalizations.of(context)!.requestsBatch25,
                  prefixIcon: const Icon(Icons.medical_services),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                items: _services.map((service) {
                  return DropdownMenuItem(
                    value: service,
                    child: Text(switch (service) { 'Emergency Transport' => AppLocalizations.of(context)!.emergencyBatch1, 'Urgent Caregiver' => AppLocalizations.of(context)!.requestsBatch19, 'Blood Donation' => AppLocalizations.of(context)!.donationBatch15, 'Medicine & Pharmacy' => AppLocalizations.of(context)!.pharmacyBatch23, 'Medical Equipment' => AppLocalizations.of(context)!.homeEquipment, _ => service }),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedService = value;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return AppLocalizations.of(context)!.requestsBatch26;
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              _buildField(
                _nameController,
                AppLocalizations.of(context)!.requestsBatch27,
                Icons.person_outline,
              ),

              const SizedBox(height: 16),

              _buildField(
                _phoneController,
                AppLocalizations.of(context)!.emergencyBatch33,
                Icons.phone_outlined,
                keyboardType: TextInputType.phone,
              ),

              const SizedBox(height: 16),

              _buildField(
                _locationController,
                AppLocalizations.of(context)!.requestsBatch16,
                Icons.location_on_outlined,
              ),

              const SizedBox(height: 16),

              _buildField(
                _detailsController,
                AppLocalizations.of(context)!.requestsBatch28,
                Icons.description_outlined,
                maxLines: 4,
                required: false,
              ),

              const SizedBox(height: 24),

              ElevatedButton(
                onPressed: _submitRequest,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE53935),
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 52),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  AppLocalizations.of(context)!.childCareBatch33,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
