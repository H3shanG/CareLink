import 'package:flutter/material.dart';
import 'package:carelink/l10n/app_localizations.dart';

String bookingLabel(BuildContext context, String value) {
  final l10n = AppLocalizations.of(context)!;
  return switch (value.toLowerCase()) {
    'all' => l10n.bookingBatch66,
    'nurse' => l10n.bookingBatch67,
    'home care' => l10n.bookingBatch68,
    'elder care' => l10n.bookingBatch69,
    'home care nurse' => l10n.bookingBatch70,
    'patient care' => l10n.bookingBatch71,
    'post-surgery care' => l10n.bookingBatch72,
    'registered nurse' => l10n.bookingBatch73,
    'care service' => l10n.bookingBatch32,
    'pending' => l10n.bookingBatch38,
    'confirmed' => l10n.bookingBatch39,
    'cancelled' => l10n.bookingBatch15,
    'caregiver' => l10n.bookingBatch10,
    'post-surgery' => l10n.bookingBatch72,
    'home visit' => l10n.cleanupHomeVisit,
    'child care' => l10n.cleanupChildCare,
    'sinhala' => l10n.cleanupSinhala,
    'tamil' => l10n.cleanupTamil,
    'english' => l10n.cleanupEnglish,
    _ => value,
  };
}
