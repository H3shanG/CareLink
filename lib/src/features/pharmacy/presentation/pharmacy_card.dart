import 'package:carelink/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/utils/launcher_helper.dart';
import '../../../models/pharmacy.dart';

const Color _kGreen = Color(0xFF2E9E5B);

/// Pharmacy card used by PharmacyListScreen and AllPharmaciesScreen.
class PharmacyCard extends StatelessWidget {
  final Pharmacy pharmacy;
  final VoidCallback onOrder;

  const PharmacyCard({
    super.key,
    required this.pharmacy,
    required this.onOrder,
  });

  Widget _placeholder() {
    return Container(
      width: 64,
      height: 64,
      color: const Color(0xFFE8F5EE),
      child: const Icon(Icons.local_pharmacy, color: _kGreen, size: 32),
    );
  }

  @override
  Widget build(BuildContext context) {
    final statusColor = pharmacy.isOpen ? _kGreen : const Color(0xFFE53935);
    final path = pharmacy.imagePath;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE8EDF3)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0F000000),
            blurRadius: 8,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: path == null
                ? _placeholder()
                : Image.asset(
                    path,
                    width: 64,
                    height: 64,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => _placeholder(),
                  ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  pharmacy.name,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 3),

                Wrap(
                  spacing: 4,
                  runSpacing: 3,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    if (pharmacy.distanceKm != null)
                      Text(
                        '${pharmacy.distanceKm} km',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    Text(
                      pharmacy.open24h
                          ? AppLocalizations.of(context)!.pharmacyBatch34
                          : pharmacy.openNow
                          ? AppLocalizations.of(context)!.pharmacyBatch35
                          : AppLocalizations.of(context)!.pharmacyBatch36,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: statusColor,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 3),
                Row(
                  children: [
                    const Icon(Icons.star, size: 14, color: Color(0xFFFFB300)),
                    const SizedBox(width: 3),
                    Text(
                      '${pharmacy.rating} (${pharmacy.reviews})',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              ElevatedButton(
                onPressed: pharmacy.isOpen ? onOrder : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _kGreen,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  // Theme-eke minimumSize (infinite width) nisa Row eka athule
                  // button eka break wenna puluwan, eka nawaththanna:
                  minimumSize: Size.zero,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 8,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(
                  AppLocalizations.of(context)!.pharmacyBatch12,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
              const SizedBox(height: 4),
              InkWell(
                onTap: () => callNumber(context, pharmacy.phone),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 4,
                    horizontal: 2,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.call, size: 14, color: AppColors.primary),
                      const SizedBox(width: 4),
                      Text(
                        AppLocalizations.of(context)!.pharmacyBatch21,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
