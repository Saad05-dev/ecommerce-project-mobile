import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {
  final FirebaseAuth auth = FirebaseAuth.instance;
  final FirebaseFirestore db = FirebaseFirestore.instance;

  Future<void> register(String name, String email, String password) async {
    UserCredential result = await auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    User user = result.user!;

    await user.updateDisplayName(name.trim());

    await db.collection('users').doc(user.uid).set({
      'name': name.trim(),
      'email': user.email,
      'role': 'user',
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> login(String email, String password) async {
    await auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
  }

  Future<void> logout() async {
    await auth.signOut();
  }

  User? getCurrentUser() {
    return auth.currentUser;
  }

  Future<Map<String, dynamic>?> getProfile() async {
    User? user = auth.currentUser;

    if (user == null) return null;

    final document = await db.collection('users').doc(user.uid).get();

    return document.data();
  }

  Future<void> updateProfile(String name) async {
    User? user = auth.currentUser;

    if (user == null) return;

    await db.collection('users').doc(user.uid).update({
      'name': name.trim(),
    });

    await user.updateDisplayName(name.trim());
  }

  Stream<User?> get authState {
    return auth.authStateChanges();
  }
}