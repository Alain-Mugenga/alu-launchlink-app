class StudentProfile {
  final String userId;
  final String fullName;
  final String program;
  final String year;
  final List<String> skills;
  final String bio;
  final String portfolioUrl;
  final String location;

  StudentProfile({
    required this.userId,
    required this.fullName,
    required this.program,
    required this.year,
    required this.skills,
    required this.bio,
    required this.portfolioUrl,
    required this.location,
  });

  factory StudentProfile.fromMap(String userId, Map<String, dynamic> map) {
    return StudentProfile(
      userId: userId,
      fullName: map['fullName'] ?? '',
      program: map['program'] ?? '',
      year: map['year'] ?? '',
      skills: List<String>.from(map['skills'] ?? []),
      bio: map['bio'] ?? '',
      portfolioUrl: map['portfolioUrl'] ?? '',
      location: map['location'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'fullName': fullName,
      'program': program,
      'year': year,
      'skills': skills,
      'bio': bio,
      'portfolioUrl': portfolioUrl,
      'location': location,
    };
  }
}