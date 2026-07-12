import 'package:alu_launchlink/core/utils/validators.dart';
import 'package:alu_launchlink/core/widgets/custom_button.dart';
import 'package:alu_launchlink/core/widgets/custom_text_field.dart';
import 'package:alu_launchlink/models/startup_profile.dart';
import 'package:alu_launchlink/providers/auth_provider.dart';
import 'package:alu_launchlink/screens/startup/startup_dashboard_screen.dart';
import 'package:alu_launchlink/services/user_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class StartupOnboardingScreen extends StatefulWidget {
  const StartupOnboardingScreen({super.key});

  @override
  State<StartupOnboardingScreen> createState() {
    return _StartupOnboardingScreenState();
  }
}

class _StartupOnboardingScreenState extends State<StartupOnboardingScreen> {
  final _formKey = GlobalKey<FormState>();

  final _startupController = TextEditingController();
  final _founderController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _categoryController = TextEditingController();

  bool _isLoading = false;
  bool _nameLoaded = false;

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final auth = Provider.of<AppAuthProvider>(context, listen: false);
    final user = auth.appUser;

    if (user == null) return;

    setState(() {
      _isLoading = true;
    });

    final profile = StartupProfile(
      userId: user.uid,
      startupName: _startupController.text.trim(),
      founderName: _founderController.text.trim(),
      description: _descriptionController.text.trim(),
      category: _categoryController.text.trim(),
      verified: false,
    );

    await UserService().saveStartupProfile(profile);
    await auth.loadCurrentUser();

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const StartupDashboardScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AppAuthProvider>();

    if (!_nameLoaded) {
      _startupController.text = auth.appUser?.name ?? '';
      _nameLoaded = true;
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Startup Profile')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              CustomTextField(
                controller: _startupController,
                label: 'Startup name',
                icon: Icons.business_outlined,
                validator: (value) {
                  return Validators.requiredField(value, 'Startup name');
                },
              ),
              const SizedBox(height: 14),
              CustomTextField(
                controller: _founderController,
                label: 'Founder name',
                icon: Icons.person_outline,
                validator: (value) {
                  return Validators.requiredField(value, 'Founder name');
                },
              ),
              const SizedBox(height: 14),
              CustomTextField(
                controller: _categoryController,
                label: 'Category',
                icon: Icons.category_outlined,
                validator: (value) {
                  return Validators.requiredField(value, 'Category');
                },
              ),
              const SizedBox(height: 14),
              CustomTextField(
                controller: _descriptionController,
                label: 'Description',
                icon: Icons.description_outlined,
                maxLines: 4,
                validator: (value) {
                  return Validators.requiredField(value, 'Description');
                },
              ),
              const SizedBox(height: 24),
              CustomButton(
                text: 'Save Startup Profile',
                isLoading: _isLoading,
                onPressed: _save,
              ),
            ],
          ),
        ),
      ),
    );
  }
}