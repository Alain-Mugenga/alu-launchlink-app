import 'package:alu_launchlink/providers/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class StartupProfileScreen extends StatelessWidget {
  const StartupProfileScreen({super.key});

  static const Color background = Color(0xFF0F1020);
  static const Color darkCard = Color(0xFF1F2037);
  static const Color border = Color(0xFF2E3050);
  static const Color primary = Color(0xFF8B5CF6);
  static const Color textDark = Color(0xFFF7F7FF);
  static const Color textGrey = Color(0xFFB8B8CC);
  static const Color warning = Color(0xFFF59E0B);
  static const Color success = Color(0xFF22C55E);

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AppAuthProvider>().appUser;

    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        title: const Text(
          'Startup Profile',
          style: TextStyle(
            color: textDark,
            fontWeight: FontWeight.w800,
          ),
        ),
        backgroundColor: background,
        foregroundColor: textDark,
        surfaceTintColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF1E1B4B),
                    Color(0xFF4C1D95),
                    Color(0xFF831843),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(28),
                border: Border.all(color: border),
              ),
              child: Column(
                children: [
                  Container(
                    height: 96,
                    width: 96,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withOpacity(0.14),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.35),
                        width: 2,
                      ),
                    ),
                    child: ClipOval(
                      child: Image.asset(
                        'assets/images/startup_logo.png',
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) {
                          return const Icon(
                            Icons.business,
                            color: Colors.white,
                            size: 48,
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    user?.name ?? 'Startup',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w900,
                      color: textDark,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    user?.email ?? '',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: textGrey),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: warning.withOpacity(0.16),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.verified_outlined,
                          size: 16,
                          color: warning,
                        ),
                        SizedBox(width: 6),
                        Text(
                          'Pending Verification',
                          style: TextStyle(
                            color: warning,
                            fontWeight: FontWeight.w800,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),

            Row(
              children: const [
                Expanded(
                  child: _StatBox(
                    number: '1',
                    label: 'Open Roles',
                    icon: Icons.work_outline,
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: _StatBox(
                    number: '1',
                    label: 'Applicants',
                    icon: Icons.groups_outlined,
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: _StatBox(
                    number: '2026',
                    label: 'Founded',
                    icon: Icons.calendar_month_outlined,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 22),

            const _DarkInfoCard(
              icon: Icons.verified_outlined,
              iconColor: warning,
              title: 'Verification Status',
              subtitle: 'Pending ALU ecosystem verification',
            ),
            const _DarkInfoCard(
              icon: Icons.security_outlined,
              iconColor: primary,
              title: 'ALU Startup Verification',
              subtitle:
                  'Only recognized ALU ventures should be approved by an admin in a future version.',
            ),
            const _DarkInfoCard(
              icon: Icons.handshake_outlined,
              iconColor: success,
              title: 'Student Collaboration',
              subtitle:
                  'This startup can post opportunities and review student applications in real time.',
            ),
          ],
        ),
      ),
    );
  }
}

class _StatBox extends StatelessWidget {
  final String number;
  final String label;
  final IconData icon;

  const _StatBox({
    required this.number,
    required this.label,
    required this.icon,
  });

  static const Color darkCard = Color(0xFF1F2037);
  static const Color border = Color(0xFF2E3050);
  static const Color primary = Color(0xFF8B5CF6);
  static const Color textDark = Color(0xFFF7F7FF);
  static const Color textGrey = Color(0xFFB8B8CC);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: darkCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: border),
      ),
      child: Column(
        children: [
          Icon(icon, color: primary),
          const SizedBox(height: 8),
          Text(
            number,
            style: const TextStyle(
              color: textDark,
              fontWeight: FontWeight.w900,
              fontSize: 17,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: textGrey,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}

class _DarkInfoCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;

  const _DarkInfoCard({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
  });

  static const Color darkCard = Color(0xFF1F2037);
  static const Color border = Color(0xFF2E3050);
  static const Color textDark = Color(0xFFF7F7FF);
  static const Color textGrey = Color(0xFFB8B8CC);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: darkCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: border),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 10,
        ),
        leading: Container(
          height: 44,
          width: 44,
          decoration: BoxDecoration(
            color: iconColor.withOpacity(0.15),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(icon, color: iconColor),
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: textDark,
            fontWeight: FontWeight.w800,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(
            color: textGrey,
            fontSize: 12,
          ),
        ),
      ),
    );
  }
}