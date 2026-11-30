import 'package:carelink/l10n/app_localizations.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<void> login({
    required String email,
    required String password,
  }) async {
    await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  Future<void> register({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    final cred = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    await _db.collection('users').doc(cred.user!.uid).set({
      'name': name,
      'email': email,
      'phone': phone,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> sendPasswordReset(String email) {
    return _auth.sendPasswordResetEmail(email: email);
  }

  Future<void> logout() => _auth.signOut();

  // Current signed-in user (null if nobody is signed in)
  static User? get currentUser => FirebaseAuth.instance.currentUser;

  // Current user's uid (null if nobody is signed in)
  static String? get currentUserId => FirebaseAuth.instance.currentUser?.uid;

  // Use this when a screen requires a signed-in user
  static String requireUserId() {
    final uid = currentUserId;
    if (uid == null) {
      throw StateError('No signed-in user');
    }
    return uid;
  }

  // Emits a value whenever the user signs in or out
  static Stream<User?> get authStateChanges =>
      FirebaseAuth.instance.authStateChanges();

  // Reads the profile document from the users collection
  Future<Map<String, dynamic>?> getUserProfile() async {
    final uid = currentUserId;
    if (uid == null) return null;
    final snap = await _db.collection('users').doc(uid).get();
    return snap.data();
  }

  // Updates profile fields (creates the document if it does not exist)
  Future<void> updateUserProfile(Map<String, dynamic> data) async {
    final uid = requireUserId();
    await _db.collection('users').doc(uid).set(data, SetOptions(merge: true));
  }

  static String messageFromCode(String code, AppLocalizations l10n) {
    switch (code) {
      case 'invalid-email':
        return l10n.authInvalidEmail;
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return l10n.authIncorrectCredentials;
      case 'user-disabled':
        return l10n.authDisabled;
      case 'too-many-requests':
        return l10n.authTooManyAttempts;
      case 'network-request-failed':
        return l10n.authNoInternet;
      case 'email-already-in-use':
        return l10n.authEmailInUse;
      case 'weak-password':
        return l10n.authWeakPassword;
      default:
        return l10n.authGenericError;
    }
  }
}