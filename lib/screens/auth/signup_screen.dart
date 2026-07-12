import 'package:alu_launchlink/core/utils/validators.dart';
import 'package:alu_launchlink/core/widgets/custom_button.dart';
import 'package:alu_launchlink/core/widgets/custom_text_field.dart';
import 'package:alu_launchlink/providers/auth_provider.dart';
import 'package:alu_launchlink/screens/auth/role_selection_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SignupScreen extends StatefulWidget {
  final String initialRole;

  const SignupScreen({
    super.key,
    this.initialRole = 'student',
  });

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  static const Color background = Color(0xFF0F1020);
  static const Color textDark = Color(0xFFF7F7FF);
  static const Color textGrey = Color(0xFFB8B8CC);

  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  late String _role;

  @override
  void initState() {
    super.initState();
    _role = widget.initialRole;
  }

  Future<void> _signup() async {
    if (!_formKey.currentState!.validate()) return;

    final auth = Provider.of<AppAuthProvider>(context, listen: false);

    final success = await auth.signUp(
      name: _nameController.text,
      email: _emailController.text,
      password: _passwordController.text,
      role: _role,
    );

    if (!mounted) return;

    if (!success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(auth.errorMessage ?? 'Signup failed'),
        ),
      );
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => RoleSelectionScreen(initialRole: _role),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AppAuthProvider>();

    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        title: const Text('Create Account'),
        backgroundColor: background,
        surfaceTintColor: Colors.transparent,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                Text(
                  _role == 'startup'
                      ? 'Create Startup Account'
                      : 'Create Student Account',
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w900,
                    color: textDark,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _role == 'startup'
                      ? 'Register your ALU startup and start posting opportunities.'
                      : 'Create your student profile and start applying to opportunities.',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: textGrey),
                ),
                const SizedBox(height: 24),
                CustomTextField(
                  controller: _nameController,
                  label: _role == 'startup'
                      ? 'Startup name'
                      : 'Full name',
                  icon: _role == 'startup'
                      ? Icons.business_outlined
                      : Icons.person_outline,
                  validator: (value) {
                    return Validators.requiredField(value, 'Name');
                  },
                ),
                const SizedBox(height: 14),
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
                const SizedBox(height: 18),
                Row(
                  children: [
                    Expanded(
                      child: ChoiceChip(
                        label: const Center(child: Text('Student')),
                        selected: _role == 'student',
                        onSelected: (_) {
                          setState(() {
                            _role = 'student';
                          });
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ChoiceChip(
                        label: const Center(child: Text('Startup')),
                        selected: _role == 'startup',
                        onSelected: (_) {
                          setState(() {
                            _role = 'startup';
                          });
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                CustomButton(
                  text: _role == 'startup'
                      ? 'Create Startup Account'
                      : 'Create Student Account',
                  isLoading: auth.isLoading,
                  onPressed: _signup,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}