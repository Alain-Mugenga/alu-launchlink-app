import 'package:alu_launchlink/core/utils/validators.dart';
import 'package:alu_launchlink/core/widgets/custom_button.dart';
import 'package:alu_launchlink/core/widgets/custom_text_field.dart';
import 'package:alu_launchlink/providers/auth_provider.dart';
import 'package:alu_launchlink/screens/auth/signup_screen.dart';
import 'package:alu_launchlink/screens/onboarding/startup_onboarding_screen.dart';
import 'package:alu_launchlink/screens/onboarding/student_onboarding_screen.dart';
import 'package:alu_launchlink/screens/startup/startup_dashboard_screen.dart';
import 'package:alu_launchlink/screens/student/student_home_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  final String? selectedRole;

  const LoginScreen({
    super.key,
    this.selectedRole,
  });

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  static const Color background = Color(0xFF0F1020);
  static const Color textDark = Color(0xFFF7F7FF);
  static const Color textGrey = Color(0xFFB8B8CC);
  static const Color primary = Color(0xFF8B5CF6);

  final _formKey = GlobalKey<FormState>();

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  String get roleLabel {
    if (widget.selectedRole == 'startup') return 'Startup';
    if (widget.selectedRole == 'student') return 'Student';
    return 'User';
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;

    final auth = Provider.of<AppAuthProvider>(context, listen: false);

    final success = await auth.login(
      email: _emailController.text,
      password: _passwordController.text,
    );

    if (!mounted) return;

    if (!success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(auth.errorMessage ?? 'Login failed'),
        ),
      );
      return;
    }

    final user = auth.appUser!;

    if (widget.selectedRole != null && user.role != widget.selectedRole) {
      await auth.logout();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'This account is registered as ${user.role}. Please choose the correct login role.',
          ),
        ),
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
    final auth = context.watch<AppAuthProvider>();

    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: background,
        surfaceTintColor: Colors.transparent,
        title: Text('$roleLabel Login'),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  Container(
                    height: 78,
                    width: 78,
                    decoration: BoxDecoration(
                      color: primary.withOpacity(0.18),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Icon(
                      widget.selectedRole == 'startup'
                          ? Icons.business_center_outlined
                          : Icons.school_outlined,
                      size: 40,
                      color: primary,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Welcome Back, $roleLabel',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w900,
                      color: textDark,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.selectedRole == 'startup'
                        ? 'Login to post roles and manage applicants.'
                        : 'Login to discover and apply to startup opportunities.',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: textGrey),
                  ),
                  const SizedBox(height: 30),
                  CustomTextField(
                    controller: _emailController,
                    label: 'Email',
                    icon: Icons.email_outlined,
                    keyboardType: TextInputType.emailAddress,
                    validator: Validators.email,
                  ),
                  const SizedBox(height: 14),
                  CustomTextField(
                    controller: _passwordController,
                    label: 'Password',
                    icon: Icons.lock_outline,
                    obscureText: true,
                    validator: Validators.password,
                  ),
                  const SizedBox(height: 22),
                  CustomButton(
                    text: 'Login as $roleLabel',
                    isLoading: auth.isLoading,
                    onPressed: _login,
                  ),
                  const SizedBox(height: 18),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => SignupScreen(
                            initialRole: widget.selectedRole ?? 'student',
                          ),
                        ),
                      );
                    },
                    child: Text(
                      widget.selectedRole == 'startup'
                          ? 'No startup account? Create one'
                          : 'No student account? Create one',
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}