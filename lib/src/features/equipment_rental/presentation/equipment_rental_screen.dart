import 'package:carelink/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

import '../data/equipment_rental_repository.dart';

class EquipmentRentalScreen extends StatelessWidget {
  const EquipmentRentalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.rentalBatch1),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            AppLocalizations.of(context)!.rentalBatch2,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          _buildEquipmentCard(
            context,
            icon: Icons.accessible,
            name: 'Wheelchair',
            description: AppLocalizations.of(context)!.rentalBatch7,
            price: 'Rs. 1,000 / day',
          ),

          _buildEquipmentCard(
            context,
            icon: Icons.airline_seat_flat,
            name: 'Hospital Bed',
            description: AppLocalizations.of(context)!.rentalBatch8,
            price: 'Rs. 2,500 / day',
          ),

          _buildEquipmentCard(
            context,
            icon: Icons.monitor_heart,
            name: 'Oxygen Concentrator',
            description: AppLocalizations.of(context)!.rentalBatch9,
            price: 'Rs. 3,000 / day',
          ),

          _buildEquipmentCard(
            context,
            icon: Icons.health_and_safety,
            name: 'Blood Pressure Monitor',
            description: AppLocalizations.of(context)!.rentalBatch10,
            price: 'Rs. 500 / day',
          ),
        ],
      ),
    );
  }

  Widget _buildEquipmentCard(
    BuildContext context, {
    required IconData icon,
    required String name,
    required String description,
    required String price,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 40, color: Colors.blue),
            const SizedBox(height: 10),
            Text(
              _equipmentLabel(context, name),
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(description),
            const SizedBox(height: 10),
            Text(
              _priceLabel(context, price),
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => _openRentSheet(context, name, price),
                child: Text(AppLocalizations.of(context)!.rentalBatch11),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openRentSheet(BuildContext context, String name, String price) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => _RentSheet(equipment: name, price: price),
    );
  }
}

class _RentSheet extends StatefulWidget {
  final String equipment;
  final String price;
  const _RentSheet({required this.equipment, required this.price});

  @override
  State<_RentSheet> createState() => _RentSheetState();
}

class _RentSheetState extends State<_RentSheet> {
  final _formKey = GlobalKey<FormState>();
  final _addressCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _repo = EquipmentRentalRepository();
  int _duration = 1;
  bool _submitting = false;

  @override
  void dispose() {
    _addressCtrl.dispose();
    _phoneCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_submitting) return;
    if (!_formKey.currentState!.validate()) return;

    setState(() => _submitting = true);
    try {
      await _repo
          .createRental(
            equipment: widget.equipment,
            price: widget.price,
            duration: _duration,
            address: _addressCtrl.text.trim(),
            phone: _phoneCtrl.text.trim(),
          )
          .timeout(const Duration(seconds: 15));
    } catch (e) {
      debugPrint('Equipment rental failed: $e');
      if (!mounted) return;
      setState(() => _submitting = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.rentalBatch18),
        ),
      );
      return;
    }

    if (!mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    final message = AppLocalizations.of(context)!.rentalBatch64(_equipmentLabel(context, widget.equipment));
    Navigator.pop(context);
    messenger.showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppLocalizations.of(context)!.rentalBatch63(_equipmentLabel(context, widget.equipment)),
                style:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(_priceLabel(context, widget.price),
                  style: const TextStyle(color: Colors.green)),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(child: Text(AppLocalizations.of(context)!.rentalBatch12)),
                  IconButton(
                    onPressed:
                        _duration > 1 ? () => setState(() => _duration--) : null,
                    icon: const Icon(Icons.remove_circle_outline),
                  ),
                  Text('$_duration',
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w600)),
                  IconButton(
                    onPressed:
                        _duration < 30 ? () => setState(() => _duration++) : null,
                    icon: const Icon(Icons.add_circle_outline),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _addressCtrl,
                decoration: InputDecoration(
                  labelText: AppLocalizations.of(context)!.rentalBatch13,
                  border: OutlineInputBorder(),
                ),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? AppLocalizations.of(context)!.rentalBatch15
                    : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _phoneCtrl,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: AppLocalizations.of(context)!.rentalBatch14,
                  border: OutlineInputBorder(),
                ),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? AppLocalizations.of(context)!.rentalBatch16
                    : null,
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: _submitting ? null : _submit,
                  child: _submitting
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(AppLocalizations.of(context)!.rentalBatch17),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
String _equipmentLabel(BuildContext context, String value) => switch (value) {
  'Wheelchair' => AppLocalizations.of(context)!.rentalBatch3,
  'Hospital Bed' => AppLocalizations.of(context)!.rentalBatch4,
  'Oxygen Concentrator' => AppLocalizations.of(context)!.rentalBatch5,
  'Blood Pressure Monitor' => AppLocalizations.of(context)!.rentalBatch6,
  _ => value,
};

String _priceLabel(BuildContext context, String value) {
  final match = RegExp(r"^Rs\. ([0-9,]+) / day$").firstMatch(value);
  return match == null ? value : AppLocalizations.of(context)!.rentalBatch65(match.group(1)!);
}
