import 'package:alu_launchlink/core/constants/app_colors.dart';
import 'package:alu_launchlink/core/widgets/opportunity_card.dart';
import 'package:alu_launchlink/models/opportunity.dart';
import 'package:alu_launchlink/providers/auth_provider.dart';
import 'package:alu_launchlink/providers/opportunity_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MyOpportunitiesScreen extends StatelessWidget {
  const MyOpportunitiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AppAuthProvider>();
    final provider = context.read<OpportunityProvider>();
    final user = auth.appUser;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('My Opportunities'),
        backgroundColor: AppColors.background,
      ),
      body: user == null
          ? const Center(child: Text('Please login again.'))
          : Padding(
              padding: const EdgeInsets.all(22),
              child: StreamBuilder<List<Opportunity>>(
                stream: provider.startupOpportunities(user.uid),
                builder: (context, snapshot) {
                  final data = snapshot.data ?? [];

                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (data.isEmpty) {
                    return const Center(
                      child: Text('No opportunities posted yet.'),
                    );
                  }

                  return ListView.builder(
                    itemCount: data.length,
                    itemBuilder: (context, index) {
                      final opportunity = data[index];

                      return Dismissible(
                        key: ValueKey(opportunity.id),
                        direction: DismissDirection.endToStart,
                        background: Container(
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 22),
                          margin: const EdgeInsets.only(bottom: 14),
                          decoration: BoxDecoration(
                            color: AppColors.danger,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Icon(
                            Icons.delete,
                            color: Colors.white,
                          ),
                        ),
                        confirmDismiss: (_) async {
                          return await showDialog<bool>(
                            context: context,
                            builder: (context) {
                              return AlertDialog(
                                title: const Text('Delete Opportunity'),
                                content: const Text(
                                  'Are you sure you want to delete this opportunity?',
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      Navigator.pop(context, false);
                                    },
                                    child: const Text('Cancel'),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      Navigator.pop(context, true);
                                    },
                                    child: const Text('Delete'),
                                  ),
                                ],
                              );
                            },
                          );
                        },
                        onDismissed: (_) async {
                          await provider.deleteOpportunity(opportunity.id);

                          if (!context.mounted) return;

                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Opportunity deleted'),
                            ),
                          );
                        },
                        child: OpportunityCard(
                          opportunity: opportunity,
                          onTap: () {},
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