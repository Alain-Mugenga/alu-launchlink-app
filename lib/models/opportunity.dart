import 'package:cloud_firestore/cloud_firestore.dart';

class Opportunity {
  final String id;
  final String startupId;
  final String startupName;
  final String title;
  final String description;
  final String category;
  final List<String> skillsRequired;
  final String location;
  final String duration;
  final String type;
  final bool isOpen;
  final DateTime createdAt;

  Opportunity({
    required this.id,
    required this.startupId,
    required this.startupName,
    required this.title,
    required this.description,
    required this.category,
    required this.skillsRequired,
    required this.location,
    required this.duration,
    required this.type,
    required this.isOpen,
    required this.createdAt,
  });

  factory Opportunity.fromMap(String id, Map<String, dynamic> map) {
    return Opportunity(
      id: id,
      startupId: map['startupId'] ?? '',
      startupName: map['startupName'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      category: map['category'] ?? '',
      skillsRequired: List<String>.from(map['skillsRequired'] ?? []),
      location: map['location'] ?? '',
      duration: map['duration'] ?? '',
      type: map['type'] ?? '',
      isOpen: map['isOpen'] ?? true,
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'startupId': startupId,
      'startupName': startupName,
      'title': title,
      'description': description,
      'category': category,
      'skillsRequired': skillsRequired,
      'location': location,
      'duration': duration,
      'type': type,
      'isOpen': isOpen,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }
}