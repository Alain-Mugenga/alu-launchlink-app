import 'package:alu_launchlink/providers/auth_provider.dart';
import 'package:alu_launchlink/screens/auth/login_screen.dart';
import 'package:alu_launchlink/screens/startup/applicants_screen.dart';
import 'package:alu_launchlink/screens/startup/create_opportunity_screen.dart';
import 'package:alu_launchlink/screens/startup/my_opportunities_screen.dart';
import 'package:alu_launchlink/screens/startup/startup_profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class StartupDashboardScreen extends StatelessWidget {
  const StartupDashboardScreen({super.key});

  static const Color background = Color(0xFF0F1020);
  static const Color darkCard = Color(0xFF1F2037);
  static const Color border = Color(0xFF2E3050);
  static const Color primary = Color(0xFF8B5CF6);
  static const Color textDark = Color(0xFFF7F7FF);
  static const Color textGrey = Color(0xFFB8B8CC);

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AppAuthProvider>();

    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: background,
        surfaceTintColor: Colors.transparent,
        title: Text(
          auth.appUser?.name ?? 'Startup Dashboard',
          style: const TextStyle(color: textDark),
        ),
        actions: [
          IconButton(
            tooltip: 'Logout',
            onPressed: () async {
              await auth.logout();

              if (!context.mounted) return;

              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
              );
            },
            icon: const Icon(
              Icons.logout,
              color: textGrey,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Startup Dashboard',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: textDark,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Post opportunities and manage student applications.',
                style: TextStyle(color: textGrey),
              ),
              const SizedBox(height: 24),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF7C4DFF),
                      Color(0xFFFF7AA2),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(26),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.rocket_launch,
                      color: Colors.white,
                      size: 34,
                    ),
                    SizedBox(height: 14),
                    Text(
                      'Find ALU talent for your startup',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Create roles, receive applications, and update candidate status.',
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              _DashboardButton(
                icon: Icons.add_circle_outline,
                title: 'Create Opportunity',
                subtitle: 'Post a new internship or volunteer role',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const CreateOpportunityScreen(),
                    ),
                  );
                },
              ),
              _DashboardButton(
                icon: Icons.list_alt,
                title: 'My Opportunities',
                subtitle: 'View and delete your posted opportunities',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const MyOpportunitiesScreen(),
                    ),
                  );
                },
              ),
              _DashboardButton(
                icon: Icons.groups_outlined,
                title: 'Applicants',
                subtitle: 'Review students who applied',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ApplicantsScreen(),
                    ),
                  );
                },
              ),
              _DashboardButton(
                icon: Icons.business_outlined,
                title: 'Startup Profile',
                subtitle: 'View your organization details',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const StartupProfileScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DashboardButton extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _DashboardButton({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  static const Color darkCard = Color(0xFF1F2037);
  static const Color border = Color(0xFF2E3050);
  static const Color primary = Color(0xFF8B5CF6);
  static const Color textDark = Color(0xFFF7F7FF);
  static const Color textGrey = Color(0xFFB8B8CC);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: darkCard,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: border),
      ),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 10,
        ),
        leading: Container(
          height: 46,
          width: 46,
          decoration: BoxDecoration(
            color: primary.withOpacity(0.15),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(icon, color: primary),
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: textDark,
            fontWeight: FontWeight.w800,
            fontSize: 15,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(
            color: textGrey,
            fontSize: 12,
          ),
        ),
        trailing: const Icon(
          Icons.chevron_right,
          color: textGrey,
        ),
      ),
    );
  }
}