import 'package:carelink/l10n/app_localizations.dart';
import 'package:carelink/src/core/localization/booking_labels.dart';
import 'package:flutter/material.dart';
import '../data/caregiver_model.dart';
import 'caregiver_booking_screen.dart';

class CaregiverProfileScreen extends StatelessWidget {
  final Caregiver caregiver;
  const CaregiverProfileScreen({super.key, required this.caregiver});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.bookingBatch58), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: CircleAvatar(
              radius: 52,
              backgroundColor: scheme.primaryContainer,
              child: Icon(Icons.person, size: 60, color: scheme.primary),
            ),
          ),
          const SizedBox(height: 12),
          Center(
            child: Text(caregiver.name,
                style: const TextStyle(
                    fontSize: 22, fontWeight: FontWeight.bold)),
          ),
          Center(
            child: Text(bookingLabel(context, caregiver.role),
                style: const TextStyle(color: Colors.grey)),
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.star, color: Colors.amber, size: 18),
              Text(' ${caregiver.rating} (${caregiver.reviews} ${AppLocalizations.of(context)!.bookingBatch74})'),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              _InfoBox(
                  label: AppLocalizations.of(context)!.bookingBatch59,
                  value: '${caregiver.experienceYears} ${AppLocalizations.of(context)!.bookingBatch75}'),
              const SizedBox(width: 12),
              _InfoBox(label: AppLocalizations.of(context)!.bookingBatch60, value: caregiver.distance),
              const SizedBox(width: 12),
              _InfoBox(
                  label: AppLocalizations.of(context)!.bookingBatch61, value: 'Rs. ${caregiver.pricePerHour}/${AppLocalizations.of(context)!.bookingBatch77}'),
            ],
          ),
          const SizedBox(height: 20),
          Text(AppLocalizations.of(context)!.bookingBatch62,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Text(caregiver.about),
          const SizedBox(height: 16),
          Text(AppLocalizations.of(context)!.bookingBatch63,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Wrap(
            spacing: 6,
            children:
                caregiver.tags.map((t) => Chip(label: Text(bookingLabel(context, t)))).toList(),
          ),
          const SizedBox(height: 16),
          Text(AppLocalizations.of(context)!.bookingBatch64,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Text(caregiver.languages.map((language) => bookingLabel(context, language)).join(', ')),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SizedBox(
            height: 50,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        CaregiverBookingScreen(caregiver: caregiver),
                  ),
                );
              },
              child: Text(AppLocalizations.of(context)!.bookingBatch65),
            ),
          ),
        ),
      ),
    );
  }
}

class _InfoBox extends StatelessWidget {
  final String label;
  final String value;
  const _InfoBox({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(value,
                style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 2),
            Text(label, textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 12, color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}