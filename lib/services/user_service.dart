import 'package:alu_launchlink/models/app_user.dart';
import 'package:alu_launchlink/models/startup_profile.dart';
import 'package:alu_launchlink/models/student_profile.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class UserService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<AppUser?> getUser(String userId) async {
    final doc = await _db.collection('users').doc(userId).get();

    if (!doc.exists) return null;

    return AppUser.fromMap(doc.id, doc.data()!);
  }

  Future<void> saveStudentProfile(StudentProfile profile) async {
    await _db.collection('student_profiles').doc(profile.userId).set(
          profile.toMap(),
        );

    await _db.collection('users').doc(profile.userId).update({
      'name': profile.fullName,
      'profileCompleted': true,
    });
  }

  Future<void> saveStartupProfile(StartupProfile profile) async {
    await _db.collection('startup_profiles').doc(profile.userId).set(
          profile.toMap(),
        );

    await _db.collection('users').doc(profile.userId).update({
      'name': profile.startupName,
      'profileCompleted': true,
    });
  }
}