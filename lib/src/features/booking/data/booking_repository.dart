import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'booking_model.dart';

class BookingRepository {
  final CollectionReference<Map<String, dynamic>> _col = FirebaseFirestore
      .instance
      .collection('bookings');

  // Saves the booking and creates a notification.
  Future<String> createBooking(Booking booking) async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      throw Exception('You must be logged in to book');
    }

    final db = FirebaseFirestore.instance;
    final batch = db.batch();

    final doc = _col.doc();

    batch.set(doc, {
      'userId': user.uid,
      'bookingCode': booking.id,
      'caregiverId': booking.caregiver.id,
      'caregiverName': booking.caregiver.name,
      'caregiverRole': booking.caregiver.role,
      'service': booking.service,
      'date': Timestamp.fromDate(booking.date),
      'startMinutes': booking.startTime.hour * 60 + booking.startTime.minute,
      'endMinutes': booking.endTime.hour * 60 + booking.endTime.minute,
      'address': booking.address,
      'total': booking.total,
      'status': 'pending',
      'createdAt': FieldValue.serverTimestamp(),
    });

    // Create automatic booking notification.
    final notificationDoc = db.collection('notifications').doc();

    batch.set(notificationDoc, {
      'userId': user.uid,
      'title': 'Booking Request Submitted',
      'message':
          'Your booking request for ${booking.caregiver.name} '
          'has been submitted and is awaiting confirmation.',
      'type': 'booking',
      'isRead': false,
      'createdAt': FieldValue.serverTimestamp(),
    });

    await batch.commit();

    return doc.id;
  }

  // Cancels the booking and creates a notification.
  Future<void> cancelBooking(String docId) async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      throw Exception('You must be logged in.');
    }

    final db = FirebaseFirestore.instance;
    final bookingDoc = _col.doc(docId);
    final notificationDoc = db.collection('notifications').doc();

    await db.runTransaction((transaction) async {
      final snapshot = await transaction.get(bookingDoc);
      final data = snapshot.data();

      if (data == null) {
        throw Exception('Booking not found.');
      }

      if (data['userId'] != user.uid) {
        throw Exception('Unauthorized booking access.');
      }

      if (data['status'] == 'cancelled') {
        return;
      }

      transaction.update(bookingDoc, {'status': 'cancelled'});

      transaction.set(notificationDoc, {
        'userId': user.uid,
        'title': 'Booking Cancelled',
        'message':
            'Your booking with ${data['caregiverName'] ?? 'your caregiver'} '
            'has been successfully cancelled.',
        'type': 'booking',
        'isRead': false,
        'createdAt': FieldValue.serverTimestamp(),
      });
    });
  }
}
