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
        const SnackBar(content: Text('Message sent. Thank you!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Help & Support'), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'How can we help you?',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text('Find answers to common questions about CareLink.'),
          const SizedBox(height: 20),

          const Text(
            'Frequently Asked Questions',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),

          _faq(
            'How do I book a caregiver?',
            'Open Caregiver / Nurse Booking, select a caregiver, '
                'and follow the booking steps.',
          ),
          _faq(
            'Where can I see my bookings?',
            'Open Profile and select My Bookings to view your bookings.',
          ),
          _faq(
            'How do I save a caregiver?',
            'Tap the heart icon beside a caregiver. You can find '
                'saved caregivers under Profile → Saved Providers.',
          ),
          _faq(
            'Where can I view my health records?',
            'Open Profile and select My Health Records.',
          ),
          _faq(
            'How do I change my profile details?',
            'Open Profile → My Profile, update your details, '
                'and tap Save Changes.',
          ),

          const SizedBox(height: 24),
          const Divider(),
          const SizedBox(height: 12),

          const Text(
            'Contact Support',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          ListTile(
            leading: const Icon(Icons.email_outlined),
            title: const Text('Send us a message'),
            subtitle: const Text('Tell us about a problem or a question.'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () => _openMessageSheet(context),
          ),
          const ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('About CareLink'),
            subtitle: Text(
              'CareLink helps users access care services '
              'and manage their care-related information.',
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
      setState(() => _error = 'Please enter a subject and a message');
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
        _error = 'Could not send the message. Please try again.';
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
            const Text(
              'Send us a message',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _subjectCtrl,
              decoration: const InputDecoration(labelText: 'Subject'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _messageCtrl,
              maxLines: 4,
              decoration: const InputDecoration(labelText: 'Message'),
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
                    : const Text('Send'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}