import 'package:alu_launchlink/core/constants/app_colors.dart';
import 'package:alu_launchlink/core/utils/validators.dart';
import 'package:alu_launchlink/core/widgets/custom_button.dart';
import 'package:alu_launchlink/core/widgets/custom_text_field.dart';
import 'package:alu_launchlink/models/opportunity.dart';
import 'package:alu_launchlink/providers/auth_provider.dart';
import 'package:alu_launchlink/providers/opportunity_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CreateOpportunityScreen extends StatefulWidget {
  const CreateOpportunityScreen({super.key});

  @override
  State<CreateOpportunityScreen> createState() {
    return _CreateOpportunityScreenState();
  }
}

class _CreateOpportunityScreenState extends State<CreateOpportunityScreen> {
  final _formKey = GlobalKey<FormState>();

  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _categoryController = TextEditingController();
  final _skillsController = TextEditingController();
  final _locationController = TextEditingController(text: 'On-campus');
  final _durationController = TextEditingController(text: '4-6 hrs/week');
  final _typeController = TextEditingController(text: 'Part-time');

  Future<void> _create() async {
    if (!_formKey.currentState!.validate()) return;

    final auth = Provider.of<AppAuthProvider>(context, listen: false);
    final provider = Provider.of<OpportunityProvider>(context, listen: false);

    final user = auth.appUser;

    if (user == null) return;

    final skills = _skillsController.text
        .split(',')
        .map((skill) => skill.trim())
        .where((skill) => skill.isNotEmpty)
        .toList();

    final opportunity = Opportunity(
      id: '',
      startupId: user.uid,
      startupName: user.name,
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim(),
      category: _categoryController.text.trim(),
      skillsRequired: skills,
      location: _locationController.text.trim(),
      duration: _durationController.text.trim(),
      type: _typeController.text.trim(),
      isOpen: true,
      createdAt: DateTime.now(),
    );

    final success = await provider.createOpportunity(opportunity);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(success ? 'Opportunity created' : 'Failed to create'),
      ),
    );

    if (success) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<OpportunityProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Create Opportunity'),
        backgroundColor: AppColors.background,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              CustomTextField(
                controller: _titleController,
                label: 'Opportunity title',
                icon: Icons.work_outline,
                validator: (value) {
                  return Validators.requiredField(value, 'Title');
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
                controller: _skillsController,
                label: 'Skills required comma separated',
                icon: Icons.bolt_outlined,
                validator: (value) {
                  return Validators.requiredField(value, 'Skills');
                },
              ),
              const SizedBox(height: 14),
              CustomTextField(
                controller: _locationController,
                label: 'Location',
                icon: Icons.location_on_outlined,
                validator: (value) {
                  return Validators.requiredField(value, 'Location');
                },
              ),
              const SizedBox(height: 14),
              CustomTextField(
                controller: _durationController,
                label: 'Duration',
                icon: Icons.timer_outlined,
                validator: (value) {
                  return Validators.requiredField(value, 'Duration');
                },
              ),
              const SizedBox(height: 14),
              CustomTextField(
                controller: _typeController,
                label: 'Type',
                icon: Icons.schedule_outlined,
                validator: (value) {
                  return Validators.requiredField(value, 'Type');
                },
              ),
              const SizedBox(height: 14),
              CustomTextField(
                controller: _descriptionController,
                label: 'Description',
                icon: Icons.description_outlined,
                maxLines: 5,
                validator: (value) {
                  return Validators.requiredField(value, 'Description');
                },
              ),
              const SizedBox(height: 24),
              CustomButton(
                text: 'Post Opportunity',
                isLoading: provider.isLoading,
                onPressed: _create,
              ),
            ],
          ),
        ),
      ),
    );
  }
}