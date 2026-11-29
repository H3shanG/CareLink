import 'package:carelink/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../data/notification_service.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final NotificationService _service = NotificationService();

  late final Stream<QuerySnapshot<Map<String, dynamic>>> _notifications;

  @override
  void initState() {
    super.initState();
    _notifications = _service.getNotifications();
  }

  IconData _getIcon(String type) {
    switch (type) {
      case 'booking':
        return Icons.calendar_month;
      case 'health':
        return Icons.medical_services;
      case 'request':
        return Icons.assignment;
      default:
        return Icons.notifications;
    }
  }

  Color _getColor(String type) {
    switch (type) {
      case 'booking':
        return Colors.blue;
      case 'health':
        return Colors.green;
      case 'request':
        return Colors.orange;
      default:
        return Colors.red;
    }
  }

  String _formatDate(dynamic value) {
    if (value is! Timestamp) return '';

    final date = value.toDate();
    final now = DateTime.now();

    final today = DateTime(now.year, now.month, now.day);
    final notificationDay = DateTime(date.year, date.month, date.day);

    if (notificationDay == today) return AppLocalizations.of(context)!.profileBatch38;

    if (notificationDay == today.subtract(const Duration(days: 1))) {
      return AppLocalizations.of(context)!.profileBatch39;
    }

    return '${date.day}/${date.month}/${date.year}';
  }

  Future<void> _markAsRead(String id) async {
    try {
      await _service.markAsRead(id);
    } catch (_) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.profileBatch40)),
      );
    }
  }

  Future<void> _markAllAsRead() async {
    try {
      await _service.markAllAsRead();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.profileBatch41)),
      );
    } catch (_) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.profileBatch42)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.profileBatch6),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.done_all),
            tooltip: AppLocalizations.of(context)!.profileBatch43,
            onPressed: _markAllAsRead,
          ),
        ],
      ),
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: _notifications,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text(AppLocalizations.of(context)!.profileBatch44));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data?.docs.toList() ?? [];

          docs.sort((a, b) {
            final aDate = a.data()['createdAt'];
            final bDate = b.data()['createdAt'];

            final aTime = aDate is Timestamp ? aDate.seconds : 0;
            final bTime = bDate is Timestamp ? bDate.seconds : 0;

            return bTime.compareTo(aTime);
          });

          if (docs.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.notifications_none, size: 80, color: Colors.grey),
                  SizedBox(height: 16),
                  Text(
                    AppLocalizations.of(context)!.profileBatch45,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(AppLocalizations.of(context)!.profileBatch46),
                ],
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: docs.length,
            separatorBuilder: (_, _) => const Divider(),
            itemBuilder: (context, index) {
              final doc = docs[index];
              final data = doc.data();

              final rawTitle = data['title']?.toString();
              final title = switch (rawTitle) {
                'Booking Request Submitted' => AppLocalizations.of(context)!.profileBatch76,
                'Booking Cancelled' => AppLocalizations.of(context)!.profileBatch77,
                _ => rawTitle ?? AppLocalizations.of(context)!.profileBatch47,
              };
              final rawMessage = data['message']?.toString() ?? '';
              var message = rawMessage;
              final l10n = AppLocalizations.of(context)!;
              final submitted = RegExp(r'^Your booking request for (.+) has been submitted and is awaiting confirmation\.$').firstMatch(rawMessage);
              final cancelled = RegExp(r'^Your booking with (.+) has been successfully cancelled\.$').firstMatch(rawMessage);
              if (data['type'] == 'booking') {
                if (submitted != null) {
                  message = l10n.bookingBatch78(submitted.group(1)!);
                } else if (cancelled != null) {
                  message = l10n.bookingBatch79(cancelled.group(1)!);
                }
              }
              final type = data['type']?.toString() ?? 'general';
              final isRead = data['isRead'] == true;

              return ListTile(
                tileColor: isRead ? null : Colors.blue.withValues(alpha: 0.08),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                leading: Icon(_getIcon(type), color: _getColor(type)),
                title: Text(
                  title,
                  style: TextStyle(
                    fontWeight: isRead ? FontWeight.normal : FontWeight.bold,
                  ),
                ),
                subtitle: Text(message),
                trailing: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(_formatDate(data['createdAt'])),
                    if (!isRead)
                      const Icon(Icons.circle, size: 10, color: Colors.blue),
                  ],
                ),
                onTap: () async {
                  if (!isRead) {
                    await _markAsRead(doc.id);
                  }
                },
              );
            },
          );
        },
      ),
    );
  }
}
