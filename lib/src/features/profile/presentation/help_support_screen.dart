import 'package:carelink/l10n/app_localizations.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../../auth/services/auth_service.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  // Opens the message form and confirms when the message was sent
  static Future<void> _openMessageSheet(BuildContext context) async {
    final sent = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (_) => const _MessageSheet(),
    );
    if (sent == true && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.profileBatch48)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.profileBatch8), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            AppLocalizations.of(context)!.profileBatch49,
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(AppLocalizations.of(context)!.profileBatch50),
          const SizedBox(height: 20),

          Text(
            AppLocalizations.of(context)!.profileBatch51,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),

          _faq(
            AppLocalizations.of(context)!.profileBatch52,
            AppLocalizations.of(context)!.profileBatch53,
          ),
          _faq(
            AppLocalizations.of(context)!.profileBatch54,
            AppLocalizations.of(context)!.profileBatch55,
          ),
          _faq(
            AppLocalizations.of(context)!.profileBatch56,
            AppLocalizations.of(context)!.profileBatch57,
          ),
          _faq(
            AppLocalizations.of(context)!.profileBatch58,
            AppLocalizations.of(context)!.profileBatch59,
          ),
          _faq(
            AppLocalizations.of(context)!.profileBatch60,
            AppLocalizations.of(context)!.profileBatch61,
          ),

          const SizedBox(height: 24),
          const Divider(),
          const SizedBox(height: 12),

          Text(
            AppLocalizations.of(context)!.profileBatch62,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          ListTile(
            leading: const Icon(Icons.email_outlined),
            title: Text(AppLocalizations.of(context)!.profileBatch63),
            subtitle: Text(AppLocalizations.of(context)!.profileBatch64),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () => _openMessageSheet(context),
          ),
          ListTile(
            leading: Icon(Icons.info_outline),
            title: Text(AppLocalizations.of(context)!.aboutCareLink),
            subtitle: Text(
              AppLocalizations.of(context)!.profileBatch66,
            ),
          ),
        ],
      ),
    );
  }

  static Widget _faq(String question, String answer) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ExpansionTile(
        title: Text(
          question,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Text(answer),
          ),
        ],
      ),
    );
  }
}

class _MessageSheet extends StatefulWidget {
  const _MessageSheet();

  @override
  State<_MessageSheet> createState() => _MessageSheetState();
}

class _MessageSheetState extends State<_MessageSheet> {
  final _subjectCtrl = TextEditingController();
  final _messageCtrl = TextEditingController();
  bool _sending = false;
  String? _error;

  @override
  void dispose() {
    _subjectCtrl.dispose();
    _messageCtrl.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    if (_sending) return;

    final subject = _subjectCtrl.text.trim();
    final message = _messageCtrl.text.trim();
    if (subject.isEmpty || message.isEmpty) {
      setState(() => _error = AppLocalizations.of(context)!.profileBatch67);
      return;
    }

    setState(() {
      _sending = true;
      _error = null;
    });

    try {
      final userId = AuthService.requireUserId();

      // Saves the message to Firestore (collection: support_tickets)
      await FirebaseFirestore.instance.collection('support_tickets').add({
        'userId': userId,
        'type': 'support_ticket',
        'title': subject,
        'subject': subject,
        'message': message,
        'status': 'open',
        'createdAt': FieldValue.serverTimestamp(),
      }).timeout(const Duration(seconds: 15));

      if (!mounted) return;
      Navigator.pop(context, true);
    } catch (e) {
      debugPrint('Sending support message failed: $e');
      if (!mounted) return;
      setState(() {
        _sending = false;
        _error = AppLocalizations.of(context)!.profileBatch68;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(20, 8, 20, 20 + bottomInset),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppLocalizations.of(context)!.profileBatch63,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _subjectCtrl,
              decoration: InputDecoration(labelText: AppLocalizations.of(context)!.profileBatch69),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _messageCtrl,
              maxLines: 4,
              decoration: InputDecoration(labelText: AppLocalizations.of(context)!.profileBatch70),
            ),
            if (_error != null) ...[
              const SizedBox(height: 8),
              Text(_error!, style: const TextStyle(color: Color(0xFFE53935))),
            ],
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _sending ? null : _send,
                child: _sending
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : Text(AppLocalizations.of(context)!.profileBatch71),
              ),
            ),
          ],
        ),
      ),
    );
  }
}