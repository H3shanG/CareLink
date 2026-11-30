import 'package:flutter/material.dart';
import 'package:carelink/l10n/app_localizations.dart';

import '../constants/app_colors.dart';
import '../routes/route_names.dart';

/// Adult | Child toggle shown at the top of both home screens.
/// [isAdult] = true on AdultHomeScreen, false on ChildHomeScreen.
class CareModeSwitcher extends StatelessWidget {
  final bool isAdult;

  const CareModeSwitcher({super.key, required this.isAdult});

  void _switchTo(BuildContext context, String routeName) {
    // pushReplacementNamed: back button eka eduwama parana mode ekata yanne naha
    Navigator.pushReplacementNamed(context, routeName);
  }

  Widget _segment(
    BuildContext context, {
    required String label,
    required IconData icon,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: selected ? null : onTap,
        behavior: HitTestBehavior.opaque,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: selected ? AppColors.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon,
                  size: 16,
                  color: selected ? Colors.white : AppColors.textSecondary),
              const SizedBox(width: 6),
              Flexible(child: Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: selected ? Colors.white : AppColors.textSecondary,
                ),
              )),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFEFF3F8),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          _segment(
            context,
            label: l10n.homeAdult,
            icon: Icons.person,
            selected: isAdult,
            onTap: () => _switchTo(context, RouteNames.adultHome),
          ),
          _segment(
            context,
            label: l10n.homeChild,
            icon: Icons.child_care,
            selected: !isAdult,
            onTap: () => _switchTo(context, RouteNames.childHome),
          ),
        ],
      ),
    );
  }
}
