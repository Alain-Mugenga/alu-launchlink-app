import 'package:alu_launchlink/core/constants/app_colors.dart';
import 'package:alu_launchlink/screens/onboarding/startup_onboarding_screen.dart';
import 'package:alu_launchlink/screens/onboarding/student_onboarding_screen.dart';
import 'package:flutter/material.dart';

class RoleSelectionScreen extends StatelessWidget {
  final String initialRole;

  const RoleSelectionScreen({
    super.key,
    required this.initialRole,
  });

  @override
  Widget build(BuildContext context) {
    final bool isStartup = initialRole == 'startup';

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.rocket_launch,
                size: 80,
                color: AppColors.primary,
              ),
              const SizedBox(height: 18),
              Text(
                isStartup
                    ? 'Startup Account Created'
                    : 'Student Account Created',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                isStartup
                    ? 'Complete your startup profile so students can understand your venture.'
                    : 'Complete your student profile so startups can understand your skills.',
                textAlign: TextAlign.center,
                style: const TextStyle(color: AppColors.textGrey),
              ),
              const SizedBox(height: 28),
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => isStartup
                            ? const StartupOnboardingScreen()
                            : const StudentOnboardingScreen(),
                      ),
                    );
                  },
                  child: const Text('Continue'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}