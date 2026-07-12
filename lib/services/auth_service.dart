import 'package:alu_launchlink/models/app_user.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  User? get currentFirebaseUser => _auth.currentUser;

  Future<AppUser?> getCurrentAppUser() async {
    final user = _auth.currentUser;
    if (user == null) return null;

    final doc = await _db.collection('users').doc(user.uid).get();

    if (!doc.exists) return null;

    return AppUser.fromMap(doc.id, doc.data()!);
  }

  Future<AppUser> signUp({
    required String name,
    required String email,
    required String password,
    required String role,
  }) async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    final user = credential.user!;

    final appUser = AppUser(
      uid: user.uid,
      name: name.trim(),
      email: email.trim(),
      role: role,
      profileCompleted: false,
      createdAt: DateTime.now(),
    );

    await _db.collection('users').doc(user.uid).set(appUser.toMap());

    return appUser;
  }

  Future<AppUser> login({
    required String email,
    required String password,
  }) async {
    final credential = await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    final doc = await _db.collection('users').doc(credential.user!.uid).get();

    if (!doc.exists) {
      throw Exception('User profile was not found in Firestore.');
    }

    return AppUser.fromMap(doc.id, doc.data()!);
  }

  Future<void> logout() async {
    await _auth.signOut();
  }
}