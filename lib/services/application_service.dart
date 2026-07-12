import 'package:alu_launchlink/models/application_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ApplicationService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<void> submitApplication(ApplicationModel application) async {
    await _db.collection('applications').add(application.toMap());
  }

  Stream<List<ApplicationModel>> getStudentApplications(String studentId) {
    return _db
        .collection('applications')
        .where('studentId', isEqualTo: studentId)
        .snapshots()
        .map((snapshot) {
      final applications = snapshot.docs
          .map((doc) => ApplicationModel.fromMap(doc.id, doc.data()))
          .toList();

      applications.sort((a, b) => b.appliedAt.compareTo(a.appliedAt));

      return applications;
    });
  }

  Stream<List<ApplicationModel>> getStartupApplications(String startupId) {
    return _db
        .collection('applications')
        .where('startupId', isEqualTo: startupId)
        .snapshots()
        .map((snapshot) {
      final applications = snapshot.docs
          .map((doc) => ApplicationModel.fromMap(doc.id, doc.data()))
          .toList();

      applications.sort((a, b) => b.appliedAt.compareTo(a.appliedAt));

      return applications;
    });
  }

  Future<void> updateApplicationStatus({
    required String applicationId,
    required String status,
  }) async {
    await _db.collection('applications').doc(applicationId).update({
      'status': status,
    });
  }
}