import 'package:alu_launchlink/core/utils/validators.dart';
import 'package:alu_launchlink/core/widgets/custom_button.dart';
import 'package:alu_launchlink/core/widgets/custom_text_field.dart';
import 'package:alu_launchlink/models/student_profile.dart';
import 'package:alu_launchlink/providers/auth_provider.dart';
import 'package:alu_launchlink/screens/student/student_home_screen.dart';
import 'package:alu_launchlink/services/user_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class StudentOnboardingScreen extends StatefulWidget {
  const StudentOnboardingScreen({super.key});

  @override
  State<StudentOnboardingScreen> createState() {
    return _StudentOnboardingScreenState();
  }
}

class _StudentOnboardingScreenState extends State<StudentOnboardingScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _programController = TextEditingController();
  final _yearController = TextEditingController();
  final _skillsController = TextEditingController();
  final _bioController = TextEditingController();
  final _portfolioController = TextEditingController();
  final _locationController = TextEditingController(text: 'Kigali, Rwanda');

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

    final skills = _skillsController.text
        .split(',')
        .map((skill) => skill.trim())
        .where((skill) => skill.isNotEmpty)
        .toList();

    final profile = StudentProfile(
      userId: user.uid,
      fullName: _nameController.text.trim(),
      program: _programController.text.trim(),
      year: _yearController.text.trim(),
      skills: skills,
      bio: _bioController.text.trim(),
      portfolioUrl: _portfolioController.text.trim(),
      location: _locationController.text.trim(),
    );

    await UserService().saveStudentProfile(profile);
    await auth.loadCurrentUser();

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const StudentHomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AppAuthProvider>();

    if (!_nameLoaded) {
      _nameController.text = auth.appUser?.name ?? '';
      _nameLoaded = true;
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Student Profile')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              CustomTextField(
                controller: _nameController,
                label: 'Full name',
                icon: Icons.person_outline,
                validator: (value) {
                  return Validators.requiredField(value, 'Full name');
                },
              ),
              const SizedBox(height: 14),
              CustomTextField(
                controller: _programController,
                label: 'Program',
                icon: Icons.school_outlined,
                validator: (value) {
                  return Validators.requiredField(value, 'Program');
                },
              ),
              const SizedBox(height: 14),
              CustomTextField(
                controller: _yearController,
                label: 'Year of study',
                icon: Icons.calendar_month_outlined,
                validator: (value) {
                  return Validators.requiredField(value, 'Year');
                },
              ),
              const SizedBox(height: 14),
              CustomTextField(
                controller: _skillsController,
                label: 'Skills comma separated',
                icon: Icons.bolt_outlined,
                validator: (value) {
                  return Validators.requiredField(value, 'Skills');
                },
              ),
              const SizedBox(height: 14),
              CustomTextField(
                controller: _bioController,
                label: 'Short bio',
                icon: Icons.description_outlined,
                maxLines: 3,
                validator: (value) {
                  return Validators.requiredField(value, 'Bio');
                },
              ),
              const SizedBox(height: 14),
              CustomTextField(
                controller: _portfolioController,
                label: 'Portfolio / GitHub / LinkedIn',
                icon: Icons.link,
              ),
              const SizedBox(height: 14),
              CustomTextField(
                controller: _locationController,
                label: 'Location',
                icon: Icons.location_on_outlined,
              ),
              const SizedBox(height: 24),
              CustomButton(
                text: 'Save Profile',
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