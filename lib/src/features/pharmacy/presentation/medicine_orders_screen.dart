import 'package:carelink/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import 'medicine_order_store.dart';

const Color _kGreen = Color(0xFF2E9E5B);

class MedicineOrdersScreen extends StatefulWidget {
  const MedicineOrdersScreen({super.key});

  @override
  State<MedicineOrdersScreen> createState() => _MedicineOrdersScreenState();
}

class _MedicineOrdersScreenState extends State<MedicineOrdersScreen> {
  @override
  void initState() {
    super.initState();
    MedicineOrderStore.loadFromFirestore().then((_) {
      if (mounted) setState(() {});
    });
  }

  String _two(int n) => n.toString().padLeft(2, '0');

  @override
  Widget build(BuildContext context) {
    final orders = MedicineOrderStore.orders;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: AppColors.textPrimary,
        centerTitle: true,
        title: Text(AppLocalizations.of(context)!.pharmacyBatch4,
            style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary)),
      ),
      body: orders.isEmpty
          ? Center(child: Text(AppLocalizations.of(context)!.pharmacyBatch5))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: orders.length,
              itemBuilder: (_, i) {
                final o = orders[i];
                final d = o.placedAt;
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFFE8EDF3)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(o.id,
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.textPrimary)),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 3),
                            decoration: BoxDecoration(
                              color: const Color(0xFFDDF1E5),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(o.status == 'Placed' ? AppLocalizations.of(context)!.pharmacyBatch37 : o.status,
                                style: const TextStyle(
                                    color: _kGreen,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text('${o.medicine} x ${o.quantity}',
                          style: TextStyle(
                              fontSize: 15, color: AppColors.textPrimary)),
                      Text(o.pharmacy,
                          style: TextStyle(
                              fontSize: 12, color: AppColors.textSecondary)),
                      const SizedBox(height: 6),
                      Text(AppLocalizations.of(context)!.pharmacyMessage3(o.address),
                          style: TextStyle(
                              fontSize: 12, color: AppColors.textSecondary)),
                      Text(AppLocalizations.of(context)!.pharmacyMessage4(o.phone),
                          style: TextStyle(
                              fontSize: 12, color: AppColors.textSecondary)),
                      const SizedBox(height: 6),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                              '${d.year}-${_two(d.month)}-${_two(d.day)}  ${_two(d.hour)}:${_two(d.minute)}',
                              style: TextStyle(
                                  fontSize: 12,
                                  color: AppColors.textSecondary)),
                          Text('Rs. ${o.total}',
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.textPrimary)),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}