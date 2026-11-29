import 'package:flutter/material.dart';
import 'package:carelink/l10n/app_localizations.dart';

import '../../../../core/localization/locale_controller.dart';
import '../../../auth/services/auth_service.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final AuthService _auth = AuthService();

  bool _pushEnabled = true;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  // Reads the saved settings from the users document
  Future<void> _loadSettings() async {
    try {
      final profile = await _auth.getUserProfile();
      final settings = profile?['settings'];
      if (settings is Map && settings['pushNotifications'] is bool) {
        _pushEnabled = settings['pushNotifications'] as bool;
      }
    } catch (_) {
      // Keep the default value if the profile cannot be read
    }
    if (!mounted) return;
    setState(() => _loading = false);
  }

  // Updates the switch immediately and saves it to Firestore
  Future<void> _setPush(bool value) async {
    final previous = _pushEnabled;
    setState(() => _pushEnabled = value);

    try {
      await _auth.updateUserProfile({
        'settings': {'pushNotifications': value},
      });
    } catch (e) {
      debugPrint('Saving setting failed: $e');
      if (!mounted) return;
      setState(() => _pushEnabled = previous);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.profileBatch37)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settings), centerTitle: true),
      body: ListView(
        children: [
          const SizedBox(height: 10),

          SwitchListTile(
            title: Text(l10n.pushNotifications),
            subtitle: Text(l10n.receiveNotifications),
            value: _pushEnabled,
            onChanged: _loading ? null : _setPush,
          ),

          const Divider(),

          ListTile(
            leading: const Icon(Icons.lock_outline),
            title: Text(l10n.privacySecurity),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              showDialog(
                context: context,
                builder: (dialogContext) => AlertDialog(
                  title: Text(l10n.privacySecurity),
                  content: Text(l10n.privacyMessage),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(dialogContext),
                      child: Text(l10n.close),
                    ),
                  ],
                ),
              );
            },
          ),

          ValueListenableBuilder<Locale>(
            valueListenable: LocaleController.currentLocale,
            builder: (context, locale, child) {
              final languageNames = {
                'en': 'English',
                'si': 'සිංහල',
                'ta': 'தமிழ்',
              };

              return ListTile(
                leading: const Icon(Icons.language),
                title: Text(l10n.language),
                subtitle: Text(languageNames[locale.languageCode] ?? 'English'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (dialogContext) => AlertDialog(
                      title: Text(l10n.selectLanguage),
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ListTile(
                            title: const Text('English'),
                            onTap: () async {
                              await LocaleController.setLanguage('en');
                              if (dialogContext.mounted) {
                                Navigator.pop(dialogContext);
                              }
                            },
                          ),
                          ListTile(
                            title: const Text('සිංහල'),
                            onTap: () async {
                              await LocaleController.setLanguage('si');
                              if (dialogContext.mounted) {
                                Navigator.pop(dialogContext);
                              }
                            },
                          ),
                          ListTile(
                            title: const Text('தமிழ்'),
                            onTap: () async {
                              await LocaleController.setLanguage('ta');
                              if (dialogContext.mounted) {
                                Navigator.pop(dialogContext);
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),

          ListTile(
            leading: const Icon(Icons.info_outline),
            title: Text(l10n.aboutCareLink),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              showDialog(
                context: context,
                builder: (dialogContext) => AlertDialog(
                  title: Text(l10n.aboutCareLink),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.volunteer_activism, size: 55),
                      const SizedBox(height: 16),
                      Text(
                        l10n.careLinkDescription,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        l10n.appVersion,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(dialogContext),
                      child: Text(l10n.close),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}