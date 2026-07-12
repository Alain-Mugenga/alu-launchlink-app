import 'package:alu_launchlink/core/constants/app_colors.dart';
import 'package:alu_launchlink/core/widgets/custom_button.dart';
import 'package:alu_launchlink/models/application_model.dart';
import 'package:alu_launchlink/models/opportunity.dart';
import 'package:alu_launchlink/providers/application_provider.dart';
import 'package:alu_launchlink/providers/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class OpportunityDetailsScreen extends StatefulWidget {
  final Opportunity opportunity;

  const OpportunityDetailsScreen({
    super.key,
    required this.opportunity,
  });

  @override
  State<OpportunityDetailsScreen> createState() {
    return _OpportunityDetailsScreenState();
  }
}

class _OpportunityDetailsScreenState extends State<OpportunityDetailsScreen> {
  final _messageController = TextEditingController();

  Future<void> _apply() async {
    final auth = Provider.of<AppAuthProvider>(context, listen: false);
    final applications = Provider.of<ApplicationProvider>(
      context,
      listen: false,
    );

    final user = auth.appUser;

    if (user == null) return;

    final application = ApplicationModel(
      id: '',
      studentId: user.uid,
      studentName: user.name,
      startupId: widget.opportunity.startupId,
      opportunityId: widget.opportunity.id,
      opportunityTitle: widget.opportunity.title,
      message: _messageController.text.trim().isEmpty
          ? 'I am interested in this opportunity.'
          : _messageController.text.trim(),
      status: 'Applied',
      appliedAt: DateTime.now(),
    );

    final success = await applications.submitApplication(application);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          success ? 'Application submitted' : 'Failed to apply',
        ),
      ),
    );

    if (success) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final applicationProvider = context.watch<ApplicationProvider>();
    final opportunity = widget.opportunity;

    return Scaffold(
      appBar: AppBar(title: const Text('Opportunity Details')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              opportunity.title,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              opportunity.startupName,
              style: const TextStyle(color: AppColors.textGrey),
            ),
            const SizedBox(height: 20),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                Chip(label: Text(opportunity.type)),
                Chip(label: Text(opportunity.location)),
                Chip(label: Text(opportunity.duration)),
                Chip(label: Text(opportunity.category)),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              'About',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
            ),
            const SizedBox(height: 8),
            Text(opportunity.description),
            const SizedBox(height: 24),
            const Text(
              'Skills Required',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: opportunity.skillsRequired.map((skill) {
                return Chip(label: Text(skill));
              }).toList(),
            ),
            const SizedBox(height: 24),
            TextField(
              controller: _messageController,
              maxLines: 4,
              decoration: InputDecoration(
                labelText: 'Short application message',
                hintText: 'Explain why you are interested...',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
            ),
            const SizedBox(height: 24),
            CustomButton(
              text: 'Apply Now',
              isLoading: applicationProvider.isLoading,
              onPressed: _apply,
            ),
          ],
        ),
      ),
    );
  }
}