import 'package:alu_launchlink/screens/auth/login_screen.dart';
import 'package:flutter/material.dart';

class LandingScreen extends StatelessWidget {
  const LandingScreen({super.key});

  static const Color background = Color(0xFF0F1020);
  static const Color card = Color(0xFF1F2037);
  static const Color border = Color(0xFF2E3050);
  static const Color primary = Color(0xFF8B5CF6);
  static const Color textDark = Color(0xFFF7F7FF);
  static const Color textGrey = Color(0xFFB8B8CC);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF7C4DFF),
                      Color(0xFFFF7AA2),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 62,
                      width: 62,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.18),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(
                        Icons.rocket_launch,
                        color: Colors.white,
                        size: 34,
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'ALU LaunchLink',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Connecting ALU students with student-led startups, early-stage ventures, and practical internship opportunities.',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              const Text(
                'Choose your role',
                style: TextStyle(
                  color: textDark,
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Select how you want to access the platform.',
                style: TextStyle(color: textGrey),
              ),

              const SizedBox(height: 20),

              _RoleCard(
                icon: Icons.school_outlined,
                title: 'I am a Student',
                subtitle:
                    'Discover opportunities, apply to roles, save listings, and track your application status.',
                buttonText: 'Continue as Student',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const LoginScreen(selectedRole: 'student'),
                    ),
                  );
                },
              ),

              const SizedBox(height: 16),

              _RoleCard(
                icon: Icons.business_center_outlined,
                title: 'I am a Startup',
                subtitle:
                    'Create opportunities, manage applicants, and find ALU talent for your student-led venture.',
                buttonText: 'Continue as Startup',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const LoginScreen(selectedRole: 'startup'),
                    ),
                  );
                },
              ),

              const SizedBox(height: 26),

              const _FeatureRow(
                icon: Icons.verified_outlined,
                text: 'ALU-focused startup verification workflow',
              ),
              const _FeatureRow(
                icon: Icons.dynamic_feed_outlined,
                text: 'Real-time Firebase opportunity and application updates',
              ),
              const _FeatureRow(
                icon: Icons.track_changes_outlined,
                text: 'Application tracking for student progress',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoleCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String buttonText;
  final VoidCallback onTap;

  const _RoleCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.buttonText,
    required this.onTap,
  });

  static const Color card = Color(0xFF1F2037);
  static const Color border = Color(0xFF2E3050);
  static const Color primary = Color(0xFF8B5CF6);
  static const Color textDark = Color(0xFFF7F7FF);
  static const Color textGrey = Color(0xFFB8B8CC);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: card,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 54,
            width: 54,
            decoration: BoxDecoration(
              color: primary.withOpacity(0.16),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(icon, color: primary, size: 30),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: const TextStyle(
              color: textDark,
              fontSize: 20,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: const TextStyle(
              color: textGrey,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 18),
          SizedBox(
            height: 50,
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onTap,
              style: ElevatedButton.styleFrom(
                backgroundColor: primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Text(
                buttonText,
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FeatureRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const _FeatureRow({
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, color: Color(0xFF8B5CF6), size: 22),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: Color(0xFFB8B8CC),
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}