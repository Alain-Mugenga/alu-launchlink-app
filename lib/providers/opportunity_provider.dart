import 'package:alu_launchlink/models/opportunity.dart';
import 'package:alu_launchlink/services/opportunity_service.dart';
import 'package:flutter/material.dart';

class OpportunityProvider extends ChangeNotifier {
  final OpportunityService _service = OpportunityService();

  bool isLoading = false;
  String? errorMessage;

  Stream<List<Opportunity>> openOpportunities() {
    return _service.getOpenOpportunities();
  }

  Stream<List<Opportunity>> startupOpportunities(String startupId) {
    return _service.getStartupOpportunities(startupId);
  }

  Future<bool> createOpportunity(Opportunity opportunity) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      await _service.createOpportunity(opportunity);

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

  Future<void> deleteOpportunity(String opportunityId) async {
    await _service.deleteOpportunity(opportunityId);
  }

  Future<void> saveOpportunity({
    required String studentId,
    required String opportunityId,
  }) async {
    await _service.saveOpportunity(
      studentId: studentId,
      opportunityId: opportunityId,
    );
  }
}