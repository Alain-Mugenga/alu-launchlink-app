import 'package:alu_launchlink/core/constants/app_colors.dart';
import 'package:alu_launchlink/providers/auth_provider.dart';
import 'package:alu_launchlink/screens/auth/login_screen.dart';
import 'package:alu_launchlink/screens/landing_screen.dart';
import 'package:alu_launchlink/screens/onboarding/startup_onboarding_screen.dart';
import 'package:alu_launchlink/screens/onboarding/student_onboarding_screen.dart';
import 'package:alu_launchlink/screens/startup/startup_dashboard_screen.dart';
import 'package:alu_launchlink/screens/student/student_home_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _decideNextScreen();
  }

  Future<void> _decideNextScreen() async {
    await Future.delayed(const Duration(seconds: 1));

    if (!mounted) return;

    final firebaseUser = FirebaseAuth.instance.currentUser;

    if (firebaseUser == null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LandingScreen()),
      );
      return;
    }

    final authProvider = Provider.of<AppAuthProvider>(context, listen: false);
    await authProvider.loadCurrentUser();

    if (!mounted) return;

    final user = authProvider.appUser;

    if (user == null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
      return;
    }

    if (!user.profileCompleted && user.role == 'student') {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const StudentOnboardingScreen()),
      );
    } else if (!user.profileCompleted && user.role == 'startup') {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const StartupOnboardingScreen()),
      );
    } else if (user.role == 'startup') {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const StartupDashboardScreen()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const StudentHomeScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFF0F1020),
      body: Center(
        child: Text(
          'ALU LaunchLink',
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),
      ),
    );
  }
}