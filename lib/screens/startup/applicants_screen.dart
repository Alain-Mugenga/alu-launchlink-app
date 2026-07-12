import 'package:alu_launchlink/models/application_model.dart';
import 'package:alu_launchlink/providers/application_provider.dart';
import 'package:alu_launchlink/providers/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ApplicantsScreen extends StatelessWidget {
  const ApplicantsScreen({super.key});

  static const Color background = Color(0xFF0F1020);
  static const Color darkCard = Color(0xFF1F2037);
  static const Color border = Color(0xFF2E3050);
  static const Color primary = Color(0xFF8B5CF6);
  static const Color textDark = Color(0xFFF7F7FF);
  static const Color textGrey = Color(0xFFB8B8CC);
  static const Color success = Color(0xFF22C55E);
  static const Color danger = Color(0xFFEF4444);
  static const Color warning = Color(0xFFF59E0B);

  Color _statusColor(String status) {
    switch (status.toLowerCase()) {
      case 'accepted':
        return success;
      case 'rejected':
        return danger;
      case 'shortlisted':
        return warning;
      case 'under review':
        return primary;
      default:
        return textGrey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AppAuthProvider>();
    final applications = context.read<ApplicationProvider>();
    final user = auth.appUser;

    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: background,
        surfaceTintColor: Colors.transparent,
        foregroundColor: textDark,
        title: const Text(
          'Applicants',
          style: TextStyle(
            color: textDark,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      body: user == null
          ? const Center(
              child: Text(
                'Please login again.',
                style: TextStyle(color: textGrey),
              ),
            )
          : Padding(
              padding: const EdgeInsets.all(22),
              child: StreamBuilder<List<ApplicationModel>>(
                stream: applications.startupApplications(user.uid),
                builder: (context, snapshot) {
                  final data = snapshot.data ?? [];

                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (data.isEmpty) {
                    return const Center(
                      child: Text(
                        'No applicants yet.',
                        style: TextStyle(color: textGrey),
                      ),
                    );
                  }

                  return ListView.builder(
                    itemCount: data.length,
                    itemBuilder: (context, index) {
                      final item = data[index];
                      final statusColor = _statusColor(item.status);

                      return Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: darkCard,
                          borderRadius: BorderRadius.circular(22),
                          border: Border.all(color: border),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  height: 48,
                                  width: 48,
                                  decoration: BoxDecoration(
                                    color: primary.withOpacity(0.16),
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: const Icon(
                                    Icons.person_outline,
                                    color: primary,
                                  ),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.studentName,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w900,
                                          color: textDark,
                                          fontSize: 16,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        item.opportunityTitle,
                                        style: const TextStyle(
                                          color: textGrey,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                            Text(
                              item.message,
                              style: const TextStyle(
                                color: textGrey,
                                height: 1.45,
                              ),
                            ),
                            const SizedBox(height: 14),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 7,
                              ),
                              decoration: BoxDecoration(
                                color: statusColor.withOpacity(0.16),
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                'Current: ${item.status}',
                                style: TextStyle(
                                  color: statusColor,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            const SizedBox(height: 14),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                _StatusButton(
                                  label: 'Under Review',
                                  app: item,
                                ),
                                _StatusButton(
                                  label: 'Shortlisted',
                                  app: item,
                                ),
                                _StatusButton(
                                  label: 'Accepted',
                                  app: item,
                                ),
                                _StatusButton(
                                  label: 'Rejected',
                                  app: item,
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ),
    );
  }
}

class _StatusButton extends StatelessWidget {
  final String label;
  final ApplicationModel app;

  const _StatusButton({
    required this.label,
    required this.app,
  });

  static const Color chipBg = Color(0xFF2A2445);
  static const Color textDark = Color(0xFFF7F7FF);

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      backgroundColor: chipBg,
      side: BorderSide.none,
      label: Text(
        label,
        style: const TextStyle(
          color: textDark,
          fontWeight: FontWeight.w700,
        ),
      ),
      onPressed: () async {
        await context.read<ApplicationProvider>().updateStatus(
              applicationId: app.id,
              status: label,
            );

        if (!context.mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Application marked as $label'),
          ),
        );
      },
    );
  }
}