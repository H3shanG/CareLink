import 'package:carelink/l10n/app_localizations.dart';

// Match service names in every supported language, not just the active locale.
final _searchLocales = AppLocalizations.supportedLocales
    .map(lookupAppLocalizations)
    .toList(growable: false);

String _normalize(String value) => value
    .replaceAll(RegExp(r'[\u200c\u200d]'), '')
    .replaceAll(RegExp(r'\s+'), ' ')
    .trim()
    .toLowerCase();

bool matchesServiceSearch(
  String query,
  String Function(AppLocalizations) label,
) {
  final normalized = _normalize(query);
  return normalized.isEmpty || _searchLocales.any(
    (locale) => _normalize(label(locale)).contains(normalized),
  );
}
