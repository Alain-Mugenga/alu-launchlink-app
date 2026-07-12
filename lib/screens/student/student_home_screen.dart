import 'package:alu_launchlink/core/constants/app_colors.dart';
import 'package:alu_launchlink/core/widgets/opportunity_card.dart';
import 'package:alu_launchlink/models/opportunity.dart';
import 'package:alu_launchlink/providers/auth_provider.dart';
import 'package:alu_launchlink/providers/opportunity_provider.dart';
import 'package:alu_launchlink/screens/auth/login_screen.dart';
import 'package:alu_launchlink/screens/student/explore_screen.dart';
import 'package:alu_launchlink/screens/student/my_applications_screen.dart';
import 'package:alu_launchlink/screens/student/opportunity_details_screen.dart';
import 'package:alu_launchlink/screens/student/saved_opportunities_screen.dart';
import 'package:alu_launchlink/screens/student/student_profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class StudentHomeScreen extends StatefulWidget {
  const StudentHomeScreen({super.key});

  @override
  State<StudentHomeScreen> createState() => _StudentHomeScreenState();
}

class _StudentHomeScreenState extends State<StudentHomeScreen> {
  int _index = 0;

  final List<Widget> _pages = const [
    _HomeContent(),
    ExploreScreen(),
    MyApplicationsScreen(),
    StudentProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: _pages[_index],

      // DARK BOTTOM NAVIGATION BAR
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Color(0xFF0B0C18),
          border: Border(
            top: BorderSide(
              color: Color(0xFF2E3050),
              width: 1,
            ),
          ),
        ),
        child: NavigationBar(
          height: 76,
          selectedIndex: _index,
          backgroundColor: const Color(0xFF0B0C18),
          surfaceTintColor: Colors.transparent,
          shadowColor: Colors.transparent,
          indicatorColor: const Color(0xFF2A2445),
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
          onDestinationSelected: (value) {
            setState(() {
              _index = value;
            });
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(
                Icons.home_outlined,
                color: Color(0xFFB8B8CC),
              ),
              selectedIcon: Icon(
                Icons.home,
                color: Color(0xFF8B5CF6),
              ),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(
                Icons.search,
                color: Color(0xFFB8B8CC),
              ),
              selectedIcon: Icon(
                Icons.search,
                color: Color(0xFF8B5CF6),
              ),
              label: 'Explore',
            ),
            NavigationDestination(
              icon: Icon(
                Icons.assignment_outlined,
                color: Color(0xFFB8B8CC),
              ),
              selectedIcon: Icon(
                Icons.assignment,
                color: Color(0xFF8B5CF6),
              ),
              label: 'Applications',
            ),
            NavigationDestination(
              icon: Icon(
                Icons.person_outline,
                color: Color(0xFFB8B8CC),
              ),
              selectedIcon: Icon(
                Icons.person,
                color: Color(0xFF8B5CF6),
              ),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeContent extends StatelessWidget {
  const _HomeContent();

  Future<void> _saveOpportunity({
    required BuildContext context,
    required Opportunity opportunity,
  }) async {
    final auth = context.read<AppAuthProvider>();
    final opportunities = context.read<OpportunityProvider>();

    final user = auth.appUser;
    if (user == null) return;

    await opportunities.saveOpportunity(
      studentId: user.uid,
      opportunityId: opportunity.id,
    );

    if (!context.mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Opportunity saved')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AppAuthProvider>();
    final opportunities = context.read<OpportunityProvider>();

    return SafeArea(
      child: StreamBuilder<List<Opportunity>>(
        stream: opportunities.openOpportunities(),
        builder: (context, snapshot) {
          final data = snapshot.data ?? [];
          final featured = data.take(5).toList();

          return CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(22, 18, 22, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _HomeHeader(auth: auth),
                      const SizedBox(height: 20),
                      _SearchBox(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const ExploreScreen(),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 18),
                      const _CategoryChips(),
                      const SizedBox(height: 26),
                      Row(
                        children: [
                          const Text(
                            'Featured Opportunities',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: AppColors.textDark,
                            ),
                          ),
                          const Spacer(),
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const ExploreScreen(),
                                ),
                              );
                            },
                            child: const Text('See all'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ),

              if (snapshot.connectionState == ConnectionState.waiting)
                const SliverFillRemaining(
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (data.isEmpty)
                const SliverFillRemaining(
                  child: Center(
                    child: Padding(
                      padding: EdgeInsets.all(24),
                      child: Text(
                        'No opportunities posted yet. Create one using a startup account.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: AppColors.textGrey),
                      ),
                    ),
                  ),
                )
              else ...[
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 225,
                    child: ListView.builder(
                      padding: const EdgeInsets.only(left: 22),
                      scrollDirection: Axis.horizontal,
                      itemCount: featured.length,
                      itemBuilder: (context, index) {
                        final opportunity = featured[index];

                        return OpportunityCard(
                          opportunity: opportunity,
                          featured: true,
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
                          onSave: () {
                            _saveOpportunity(
                              context: context,
                              opportunity: opportunity,
                            );
                          },
                        );
                      },
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(22, 28, 22, 12),
                    child: Row(
                      children: [
                        const Text(
                          'Recent Listings',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: AppColors.textDark,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          '${data.length} roles',
                          style: const TextStyle(
                            color: AppColors.textGrey,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 22),
                  sliver: SliverList.builder(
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
                        onSave: () {
                          _saveOpportunity(
                            context: context,
                            opportunity: opportunity,
                          );
                        },
                      );
                    },
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 22)),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _HomeHeader extends StatelessWidget {
  final AppAuthProvider auth;

  const _HomeHeader({required this.auth});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Hello 👋',
                style: TextStyle(
                  color: AppColors.textGrey,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                auth.appUser?.name ?? 'Student',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                  color: AppColors.textDark,
                ),
              ),
            ],
          ),
        ),
        IconButton(
          tooltip: 'Saved',
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const SavedOpportunitiesScreen(),
              ),
            );
          },
          icon: const Icon(
            Icons.bookmark_border,
            color: AppColors.textGrey,
          ),
        ),
        IconButton(
          tooltip: 'Logout',
          onPressed: () async {
            await auth.logout();

            if (!context.mounted) return;

            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => const LoginScreen(),
              ),
            );
          },
          icon: const Icon(
            Icons.logout,
            color: AppColors.textGrey,
          ),
        ),
      ],
    );
  }
}

class _SearchBox extends StatelessWidget {
  final VoidCallback onTap;

  const _SearchBox({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Container(
        height: 56,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColors.border),
        ),
        child: const Row(
          children: [
            Icon(Icons.search, color: AppColors.textGrey),
            SizedBox(width: 12),
            Expanded(
              child: Text(
                'Search roles, skills, startups...',
                style: TextStyle(
                  color: AppColors.textGrey,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Icon(Icons.tune, color: AppColors.primary),
          ],
        ),
      ),
    );
  }
}

class _CategoryChips extends StatelessWidget {
  const _CategoryChips();

  @override
  Widget build(BuildContext context) {
    final categories = [
      'Software',
      'Design',
      'Marketing',
      'Research',
      'Business',
    ];

    return SizedBox(
      height: 38,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: index == 0 ? AppColors.primary : AppColors.chipBackground,
              borderRadius: BorderRadius.circular(999),
            ),
            alignment: Alignment.center,
            child: Text(
              categories[index],
              style: TextStyle(
                color: index == 0 ? Colors.white : AppColors.textGrey,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          );
        },
      ),
    );
  }
}