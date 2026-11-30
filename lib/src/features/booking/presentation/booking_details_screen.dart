import 'package:carelink/l10n/app_localizations.dart';
import 'package:carelink/src/core/localization/booking_labels.dart';
import 'package:flutter/material.dart';
import '../data/booking_model.dart';
import '../data/booking_repository.dart';

class BookingDetailsScreen extends StatefulWidget {
  final Booking booking;
  const BookingDetailsScreen({super.key, required this.booking});

  @override
  State<BookingDetailsScreen> createState() => _BookingDetailsScreenState();
}

class _BookingDetailsScreenState extends State<BookingDetailsScreen> {
  final BookingRepository _repo = BookingRepository();

  late String _status = widget.booking.status;
  bool _isCancelling = false;

  bool get _isCancelled => _status == 'cancelled';

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey)),
          const SizedBox(width: 16),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _cancelBooking() async {
    setState(() => _isCancelling = true);

    try {
      if (widget.booking.docId.isEmpty) {
        throw Exception('Missing booking document id');
      }

      await _repo.cancelBooking(widget.booking.docId);

      if (!mounted) return;

      setState(() => _status = 'cancelled');

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.bookingBatch21)),
      );
    } catch (e) {
      // Print the real error so it shows up in the terminal.
      debugPrint('Cancel failed: $e');

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.bookingBatch22),
        ),
      );
    } finally {
      if (mounted) setState(() => _isCancelling = false);
    }
  }

  void _confirmCancel() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(AppLocalizations.of(context)!.bookingBatch17),
        content: Text(AppLocalizations.of(context)!.bookingBatch18),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(AppLocalizations.of(context)!.bookingBatch19),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              _cancelBooking();
            },
            child: Text(AppLocalizations.of(context)!.bookingBatch20,
                style: const TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final b = widget.booking;
    final confirmed = _status == 'confirmed';
    final bannerColor = _isCancelled ? Colors.red : confirmed ? Colors.green : Colors.orange;

    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.bookingBatch1), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: _isCancelled ? Colors.red.shade50 : confirmed ? Colors.green.shade50 : Colors.orange.shade50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: bannerColor,
                  child: Icon(
                    _isCancelled ? Icons.close : confirmed ? Icons.check : Icons.schedule,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _isCancelled
                            ? AppLocalizations.of(context)!.bookingBatch2
                            : confirmed ? AppLocalizations.of(context)!.bookingBatch3 : AppLocalizations.of(context)!.bookingBatch4,
                        style: TextStyle(
                          color: bannerColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        _isCancelled
                            ? AppLocalizations.of(context)!.bookingBatch5
                            : confirmed ? AppLocalizations.of(context)!.bookingBatch6 : AppLocalizations.of(context)!.bookingBatch7,
                        style: const TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _row(AppLocalizations.of(context)!.bookingBatch8, b.id),
          const Divider(height: 1),
          _row(AppLocalizations.of(context)!.bookingBatch9, bookingLabel(context, b.service)),
          const Divider(height: 1),
          _row(AppLocalizations.of(context)!.bookingBatch10,
              '${b.caregiver.name}\n★ ${b.caregiver.rating} (${b.caregiver.reviews} ${AppLocalizations.of(context)!.bookingBatch74})'),
          const Divider(height: 1),
          _row(AppLocalizations.of(context)!.bookingBatch11,
              '${MaterialLocalizations.of(context).formatCompactDate(b.date)}\n${b.startTime.format(context)} – ${b.endTime.format(context)}'),
          const Divider(height: 1),
          _row(AppLocalizations.of(context)!.bookingBatch12, b.address),
          const Divider(height: 1),
          _row(AppLocalizations.of(context)!.bookingBatch13, 'Rs. ${b.total}'),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(AppLocalizations.of(context)!.bookingBatch14),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.red,
                    side: const BorderSide(color: Colors.red),
                  ),
                  onPressed:
                      (_isCancelled || _isCancelling) ? null : _confirmCancel,
                  child: _isCancelling
                      ? const SizedBox(
                          height: 18,
                          width: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(_isCancelled ? AppLocalizations.of(context)!.bookingBatch15 : AppLocalizations.of(context)!.bookingBatch16),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}