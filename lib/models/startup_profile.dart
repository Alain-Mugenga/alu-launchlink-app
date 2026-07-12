class StartupProfile {
  final String userId;
  final String startupName;
  final String founderName;
  final String description;
  final String category;
  final bool verified;

  StartupProfile({
    required this.userId,
    required this.startupName,
    required this.founderName,
    required this.description,
    required this.category,
    required this.verified,
  });

  factory StartupProfile.fromMap(String userId, Map<String, dynamic> map) {
    return StartupProfile(
      userId: userId,
      startupName: map['startupName'] ?? '',
      founderName: map['founderName'] ?? '',
      description: map['description'] ?? '',
      category: map['category'] ?? '',
      verified: map['verified'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'startupName': startupName,
      'founderName': founderName,
      'description': description,
      'category': category,
      'verified': verified,
    };
  }
}