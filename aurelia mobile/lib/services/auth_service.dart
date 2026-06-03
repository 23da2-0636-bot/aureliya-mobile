import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Auth state stream
  Stream<User?> get authStateStream => _auth.authStateChanges();

  // Current user
  User? get currentUser => _auth.currentUser;

  // Register with email & password
  Future<UserCredential> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    // Update display name
    await credential.user!.updateDisplayName(name);
    // Create Firestore user document
    await _db.collection('users').doc(credential.user!.uid).set({
      'name': name,
      'email': email.trim(),
      'phone': '',
      'photoUrl': '',
      'createdAt': FieldValue.serverTimestamp(),
    });
    return credential;
  }

  // Sign in with email & password
  Future<UserCredential> signIn({
    required String email,
    required String password,
  }) async {
    return await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
  }

  // Sign out
  Future<void> signOut() async {
    await _auth.signOut();
  }

  // Send password reset email
  Future<void> sendPasswordReset(String email) async {
    await _auth.sendPasswordResetEmail(email: email.trim());
  }
}
