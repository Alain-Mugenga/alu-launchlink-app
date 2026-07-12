import 'package:alu_launchlink/core/constants/app_colors.dart';
import 'package:alu_launchlink/core/widgets/opportunity_card.dart';
import 'package:alu_launchlink/models/opportunity.dart';
import 'package:alu_launchlink/providers/opportunity_provider.dart';
import 'package:alu_launchlink/screens/student/opportunity_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  String _query = '';
  String _selectedCategory = 'All';

  final List<String> _categories = const [
    'All',
    'Software Development',
    'Design',
    'Marketing',
    'Research',
    'Business',
  ];

  @override
  Widget build(BuildContext context) {
    final opportunities = context.read<OpportunityProvider>();

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(22, 18, 22, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Explore',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w900,
                color: AppColors.textDark,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Search and filter ALU startup roles.',
              style: TextStyle(color: AppColors.textGrey),
            ),
            const SizedBox(height: 18),

            TextField(
              onChanged: (value) {
                setState(() {
                  _query = value.toLowerCase();
                });
              },
              decoration: InputDecoration(
                hintText: 'Search by title, startup, skill...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: const Icon(Icons.tune, color: AppColors.primary),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: const BorderSide(color: AppColors.border),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: const BorderSide(color: AppColors.border),
                ),
              ),
            ),

            const SizedBox(height: 14),

            SizedBox(
              height: 38,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _categories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final category = _categories[index];
                  final selected = category == _selectedCategory;

                  return ChoiceChip(
                    label: Text(category),
                    selected: selected,
                    selectedColor: AppColors.primary,
                    labelStyle: TextStyle(
                      color: selected ? Colors.white : AppColors.primaryDark,
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                    ),
                    backgroundColor: AppColors.chipBackground,
                    side: BorderSide.none,
                    onSelected: (_) {
                      setState(() {
                        _selectedCategory = category;
                      });
                    },
                  );
                },
              ),
            ),

            const SizedBox(height: 18),

            Expanded(
              child: StreamBuilder<List<Opportunity>>(
                stream: opportunities.openOpportunities(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  final data = (snapshot.data ?? []).where((opportunity) {
                    final searchableText = [
                      opportunity.title,
                      opportunity.startupName,
                      opportunity.category,
                      opportunity.type,
                      opportunity.location,
                      opportunity.skillsRequired.join(' '),
                    ].join(' ').toLowerCase();

                    final matchesQuery = searchableText.contains(_query);

                    final matchesCategory = _selectedCategory == 'All'
                        ? true
                        : opportunity.category.toLowerCase() ==
                            _selectedCategory.toLowerCase();

                    return matchesQuery && matchesCategory;
                  }).toList();

                  if (data.isEmpty) {
                    return const Center(
                      child: Text('No matching opportunities found.'),
                    );
                  }

                  return ListView.builder(
                    itemCount: data.length,
                    itemBuilder: (context, index) {
                      final opportunity = data[index];

                      return OpportunityCard(
                        opportunity: opportunity,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => OpportunityDetailsScreen(
                                opportunity: opportunity,
                              ),
                            ),
                          );
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}