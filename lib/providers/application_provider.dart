import 'package:alu_launchlink/models/application_model.dart';
import 'package:alu_launchlink/services/application_service.dart';
import 'package:flutter/material.dart';

class ApplicationProvider extends ChangeNotifier {
  final ApplicationService _service = ApplicationService();

  bool isLoading = false;
  String? errorMessage;

  Future<bool> submitApplication(ApplicationModel application) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      await _service.submitApplication(application);

      isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      errorMessage = e.toString();

      isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Stream<List<ApplicationModel>> studentApplications(String studentId) {
    return _service.getStudentApplications(studentId);
  }

  Stream<List<ApplicationModel>> startupApplications(String startupId) {
    return _service.getStartupApplications(startupId);
  }

  Future<void> updateStatus({
    required String applicationId,
    required String status,
  }) async {
    await _service.updateApplicationStatus(
      applicationId: applicationId,
      status: status,
    );
  }
}