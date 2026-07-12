import 'package:cloud_firestore/cloud_firestore.dart';

class ApplicationModel {
  final String id;
  final String studentId;
  final String studentName;
  final String startupId;
  final String opportunityId;
  final String opportunityTitle;
  final String message;
  final String status;
  final DateTime appliedAt;

  ApplicationModel({
    required this.id,
    required this.studentId,
    required this.studentName,
    required this.startupId,
    required this.opportunityId,
    required this.opportunityTitle,
    required this.message,
    required this.status,
    required this.appliedAt,
  });

  factory ApplicationModel.fromMap(String id, Map<String, dynamic> map) {
    return ApplicationModel(
      id: id,
      studentId: map['studentId'] ?? '',
      studentName: map['studentName'] ?? '',
      startupId: map['startupId'] ?? '',
      opportunityId: map['opportunityId'] ?? '',
      opportunityTitle: map['opportunityTitle'] ?? '',
      message: map['message'] ?? '',
      status: map['status'] ?? 'Applied',
      appliedAt: (map['appliedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'studentId': studentId,
      'studentName': studentName,
      'startupId': startupId,
      'opportunityId': opportunityId,
      'opportunityTitle': opportunityTitle,
      'message': message,
      'status': status,
      'appliedAt': Timestamp.fromDate(appliedAt),
    };
  }
}