import 'package:carelink/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../models/pharmacy.dart';
import 'medicine_search_screen.dart';
import 'pharmacy_card.dart';

/// "See All" screen: full list of pharmacies with search and filters.
class AllPharmaciesScreen extends StatefulWidget {
  const AllPharmaciesScreen({super.key});

  @override
  State<AllPharmaciesScreen> createState() => _AllPharmaciesScreenState();
}

class _AllPharmaciesScreenState extends State<AllPharmaciesScreen> {
  static const List<String> _filters = ['All', 'Nearby', '24/7', 'Express Delivery'];

  final TextEditingController _searchCtrl = TextEditingController();
  String _filter = 'All';

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  List<Pharmacy> get _filtered {
    Iterable<Pharmacy> list = samplePharmacies;
    switch (_filter) {
      case 'Nearby':
        list = list.where((p) => p.distanceKm != null && p.distanceKm! <= 3);
        break;
      case '24/7':
        list = list.where((p) => p.open24h);
        break;
      case 'Express Delivery':
        list = list.where((p) => p.expressDelivery);
        break;
    }
    final q = _searchCtrl.text.trim().toLowerCase();
    if (q.isNotEmpty) {
      list = list.where((p) => p.name.toLowerCase().contains(q));
    }
    return list.toList();
  }

  void _order(Pharmacy p) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MedicineSearchScreen(initialQuery: '', pharmacyName: p.name),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pharmacies = _filtered;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: AppColors.textPrimary,
        centerTitle: true,
        title: Text(AppLocalizations.of(context)!.pharmacyBatch1,
            style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary)),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _searchCtrl,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: AppLocalizations.of(context)!.pharmacyBatch2,
                prefixIcon: const Icon(Icons.search),
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: Color(0xFFE0E6ED)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(color: AppColors.primary),
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 38,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _filters.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (_, i) {
                  final selected = _filters[i] == _filter;
                  return ChoiceChip(
                    label: Text(switch (_filters[i]) { 'All' => AppLocalizations.of(context)!.pharmacyBatch31, 'Nearby' => AppLocalizations.of(context)!.pharmacyBatch32, 'Express Delivery' => AppLocalizations.of(context)!.pharmacyBatch33, _ => _filters[i] }),
                    selected: selected,
                    showCheckmark: false,
                    selectedColor: AppColors.primary,
                    backgroundColor: const Color(0xFFEFF3F8),
                    side: BorderSide.none,
                    labelStyle: TextStyle(
                      color: selected ? Colors.white : AppColors.textSecondary,
                      fontSize: 13,
                    ),
                    onSelected: (_) => setState(() => _filter = _filters[i]),
                  );
                },
              ),
            ),
            const SizedBox(height: 14),
            Text(AppLocalizations.of(context)!.pharmacyMessage1(pharmacies.length),
                style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
            const SizedBox(height: 10),
            Expanded(
              child: pharmacies.isEmpty
                  ? Center(child: Text(AppLocalizations.of(context)!.pharmacyBatch3))
                  : ListView.builder(
                      padding: const EdgeInsets.only(bottom: 16),
                      itemCount: pharmacies.length,
                      itemBuilder: (_, i) => PharmacyCard(
                        pharmacy: pharmacies[i],
                        onOrder: () => _order(pharmacies[i]),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
