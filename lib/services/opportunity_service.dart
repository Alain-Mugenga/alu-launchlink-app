import 'package:alu_launchlink/models/opportunity.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class OpportunityService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Stream<List<Opportunity>> getOpenOpportunities() {
    return _db
        .collection('opportunities')
        .where('isOpen', isEqualTo: true)
        .snapshots()
        .map((snapshot) {
      final opportunities = snapshot.docs
          .map((doc) => Opportunity.fromMap(doc.id, doc.data()))
          .toList();

      opportunities.sort((a, b) => b.createdAt.compareTo(a.createdAt));

      return opportunities;
    });
  }

  Stream<List<Opportunity>> getStartupOpportunities(String startupId) {
    return _db
        .collection('opportunities')
        .where('startupId', isEqualTo: startupId)
        .snapshots()
        .map((snapshot) {
      final opportunities = snapshot.docs
          .map((doc) => Opportunity.fromMap(doc.id, doc.data()))
          .toList();

      opportunities.sort((a, b) => b.createdAt.compareTo(a.createdAt));

      return opportunities;
    });
  }

  Future<void> createOpportunity(Opportunity opportunity) async {
    await _db.collection('opportunities').add(opportunity.toMap());
  }

  Future<void> deleteOpportunity(String opportunityId) async {
    await _db.collection('opportunities').doc(opportunityId).delete();
  }

  Future<void> saveOpportunity({
    required String studentId,
    required String opportunityId,
  }) async {
    final savedId = '${studentId}_$opportunityId';

    await _db.collection('saved_opportunities').doc(savedId).set({
      'studentId': studentId,
      'opportunityId': opportunityId,
      'savedAt': Timestamp.now(),
    });
  }
}