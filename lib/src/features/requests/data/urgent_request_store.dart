import 'package:flutter/foundation.dart';

import '../../auth/services/auth_service.dart';
import 'urgent_request_repository.dart';

/// Keeps requests in memory for the UI and mirrors every change to
/// Firestore (collection: urgent_requests) in the background.
class UrgentRequestStore {
  static final List<Map<String, String>> requests = [];
  static final UrgentRequestRepository _repo = UrgentRequestRepository();

  static void addRequest(Map<String, String> request) {
    requests.add(request);

    if (AuthService.currentUserId != null) {
      _repo.saveRequest(request).then((id) {
        // Remember the Firestore id so cancel/delete can find the document
        request['id'] = id;
      }).catchError((Object e) {
        debugPrint('Saving urgent request failed: $e');
      });
    }
  }

  static void updateStatus(Map<String, String> request, String status) {
    request['status'] = status;
    final id = request['id'];
    if (id != null && AuthService.currentUserId != null) {
      _repo.updateStatus(id, status).catchError((Object e) {
        debugPrint('Updating urgent request failed: $e');
      });
    }
  }

  static void remove(Map<String, String> request) {
    requests.remove(request);
    final id = request['id'];
    if (id != null && AuthService.currentUserId != null) {
      _repo.deleteRequest(id).catchError((Object e) {
        debugPrint('Deleting urgent request failed: $e');
      });
    }
  }

  /// Replaces the in-memory list with the signed-in user's saved requests.
  static Future<void> loadFromFirestore() async {
    try {
      final saved = await _repo.loadMyRequests();
      requests
        ..clear()
        ..addAll(saved);
    } catch (e) {
      debugPrint('Loading urgent requests failed: $e');
    }
  }
}