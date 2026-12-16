import 'package:carelink/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../models/pharmacy.dart';
import 'medicine_order_store.dart';
import 'medicine_orders_screen.dart';

const Color _kGreen = Color(0xFF2E9E5B);

/// Medicine search results + ordering (Member 5).
class MedicineSearchScreen extends StatefulWidget {
  final String initialQuery;
  final String? pharmacyName;

  const MedicineSearchScreen({
    super.key,
    this.initialQuery = '',
    this.pharmacyName,
  });

  @override
  State<MedicineSearchScreen> createState() => _MedicineSearchScreenState();
}

class _MedicineSearchScreenState extends State<MedicineSearchScreen> {
  late final TextEditingController _ctrl =
      TextEditingController(text: widget.initialQuery);

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  List<Medicine> get _results {
    final q = _ctrl.text.trim().toLowerCase();
    return sampleMedicines.where((m) {
      final nameOk = q.isEmpty || m.name.toLowerCase().contains(q);
      final pharmacyOk =
          widget.pharmacyName == null || m.pharmacy == widget.pharmacyName;
      return nameOk && pharmacyOk;
    }).toList();
  }

  void _openOrders() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const MedicineOrdersScreen()),
    );
  }

  Future<void> _order(Medicine medicine) async {
    final order = await showModalBottomSheet<MedicineOrder>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => _OrderSheet(medicine: medicine),
    );
    if (order != null && mounted) {
         ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context)!.pharmacyMessage5(order.id),
          ),
          duration: const Duration(seconds: 4),
          persist: false,
          action: SnackBarAction(
            label: AppLocalizations.of(context)!.pharmacyBatch6,
            onPressed: _openOrders,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final results = _results;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        foregroundColor: AppColors.textPrimary,
        centerTitle: true,
        title: Text(widget.pharmacyName ?? AppLocalizations.of(context)!.pharmacyBatch7,
            style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary)),
        actions: [
          IconButton(
            tooltip: AppLocalizations.of(context)!.pharmacyBatch4,
            onPressed: _openOrders,
            icon: const Icon(Icons.receipt_long),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
        child: Column(
          children: [
            TextField(
              controller: _ctrl,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: AppLocalizations.of(context)!.pharmacyBatch8,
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
            const SizedBox(height: 10),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(AppLocalizations.of(context)!.pharmacyMessage2(results.length),
                  style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
            ),
            const SizedBox(height: 6),
            Expanded(
              child: results.isEmpty
                  ? Center(child: Text(AppLocalizations.of(context)!.pharmacyBatch9))
                  : ListView.builder(
                      padding: const EdgeInsets.only(bottom: 16),
                      itemCount: results.length,
                      itemBuilder: (_, i) => _MedicineCard(
                        medicine: results[i],
                        onOrder: () => _order(results[i]),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MedicineCard extends StatelessWidget {
  final Medicine medicine;
  final VoidCallback onOrder;

  const _MedicineCard({required this.medicine, required this.onOrder});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE8EDF3)),
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: const Color(0xFFE8F1FB),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(Icons.medication, color: AppColors.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(medicine.name,
                    style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary)),
                Text(medicine.strength,
                    style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                const SizedBox(height: 3),
                Text(medicine.pharmacy,
                    style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                const SizedBox(height: 3),
                Text(medicine.inStock ? AppLocalizations.of(context)!.pharmacyBatch10 : AppLocalizations.of(context)!.pharmacyBatch11,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: medicine.inStock ? _kGreen : const Color(0xFFE53935),
                    )),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('Rs. ${medicine.price}',
                  style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary)),
              const SizedBox(height: 6),
              ElevatedButton(
                onPressed: medicine.inStock ? onOrder : null,
                style: ElevatedButton.styleFrom(
                  minimumSize: Size.zero,
                  backgroundColor: _kGreen,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: Text(AppLocalizations.of(context)!.pharmacyBatch12),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _OrderSheet extends StatefulWidget {
  final Medicine medicine;
  const _OrderSheet({required this.medicine});

  @override
  State<_OrderSheet> createState() => _OrderSheetState();
}

class _OrderSheetState extends State<_OrderSheet> {
  final _formKey = GlobalKey<FormState>();
  final _addressCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  int _qty = 1;

  @override
  void dispose() {
    _addressCtrl.dispose();
    _phoneCtrl.dispose();
    super.dispose();
  }

  void _confirm() {
    if (!_formKey.currentState!.validate()) return;
    final order = MedicineOrderStore.place(
      medicine: widget.medicine,
      quantity: _qty,
      address: _addressCtrl.text.trim(),
      phone: _phoneCtrl.text.trim(),
    );
    Navigator.pop(context, order);
  }

  InputDecoration _decoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final m = widget.medicine;

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(AppLocalizations.of(context)!.pharmacyMessage6(m.name),
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary)),
              Text('${m.strength}  •  ${m.pharmacy}',
                  style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(AppLocalizations.of(context)!.pharmacyBatch13, style: const TextStyle(fontWeight: FontWeight.w600)),
                  Row(
                    children: [
                      IconButton(
                        onPressed: _qty > 1 ? () => setState(() => _qty--) : null,
                        icon: const Icon(Icons.remove_circle_outline),
                      ),
                      Text('$_qty',
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      IconButton(
                        onPressed: _qty < 10 ? () => setState(() => _qty++) : null,
                        icon: const Icon(Icons.add_circle_outline),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 6),
              TextFormField(
                controller: _addressCtrl,
                decoration: _decoration(AppLocalizations.of(context)!.pharmacyBatch14, Icons.home_outlined),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? AppLocalizations.of(context)!.pharmacyBatch15 : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _phoneCtrl,
                keyboardType: TextInputType.phone,
                decoration: _decoration(AppLocalizations.of(context)!.pharmacyBatch16, Icons.phone),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return AppLocalizations.of(context)!.pharmacyBatch17;
                  if (v.trim().length < 10) return AppLocalizations.of(context)!.pharmacyBatch18;
                  return null;
                },
              ),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(AppLocalizations.of(context)!.pharmacyBatch19, style: const TextStyle(fontWeight: FontWeight.w600)),
                  Text('Rs. ${m.price * _qty}',
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary)),
                ],
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: _confirm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _kGreen,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Text(AppLocalizations.of(context)!.pharmacyBatch20,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
