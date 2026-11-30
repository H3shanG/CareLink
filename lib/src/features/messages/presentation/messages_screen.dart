import 'package:carelink/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

import '../data/message_store.dart';

import 'chat_screen.dart';

class MessagesScreen extends StatefulWidget {
  const MessagesScreen({super.key});

  @override
  State<MessagesScreen> createState() => _MessagesScreenState();
}

class _MessagesScreenState extends State<MessagesScreen> {
  @override
  void initState() {
    super.initState();
    MessageStore.loadFromFirestore().then((_) {
      if (mounted) setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.homeMessages),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            AppLocalizations.of(context)!.requestsBatch1,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          _buildConversation(
            context,
            'CareLink Support',
            AppLocalizations.of(context)!.requestsBatch3,
            Icons.support_agent,
            Colors.blue,
          ),

          _buildConversation(
            context,
            'Caregiver',
            AppLocalizations.of(context)!.requestsBatch4,
            Icons.person_outline,
            Colors.green,
          ),

          _buildConversation(
            context,
            'Medical Services',
            AppLocalizations.of(context)!.requestsBatch6,
            Icons.medical_services_outlined,
            Colors.red,
          ),
        ],
      ),
    );
  }

  Widget _buildConversation(
    BuildContext context,
    String name,
    String message,
    IconData icon,
    Color color,
  ) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: CircleAvatar(
          radius: 26,
          backgroundColor: color.withValues(alpha: 0.1),
          child: Icon(icon, color: color),
        ),
        title: Text(switch (name) { 'CareLink Support' => AppLocalizations.of(context)!.requestsBatch2, 'Caregiver' => AppLocalizations.of(context)!.bookingBatch10, 'Medical Services' => AppLocalizations.of(context)!.requestsBatch5, _ => name }, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(
          MessageStore.getMessages(name).isEmpty
              ? message
              : MessageStore.getMessages(name).last,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => ChatScreen(name: name)),
          );

          if (mounted) {
            setState(() {});
          }
        },
      ),
    );
  }
}