import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/dashboard_widgets.dart';
import '../../models/user_model.dart';
import '../ai/health_assistant_screen.dart';
import '../challenges/challenge_screen.dart';
import '../chemical_scanner/ingredient_screen.dart';
import 'ayushman_screen.dart';
import 'guardian_screen.dart';
import 'memory_check_screen.dart';
import 'sos_screen.dart';

class SeniorDashboard extends StatelessWidget {
  const SeniorDashboard({super.key, required this.profile});

  final UserModel profile;

  @override
  Widget build(BuildContext context) {
    return DashboardScaffold(
      title: 'Senior Care',
      subtitle:
          'Safety, support, cognitive wellness, and health guidance in one place.',
      accentColor: const Color(0xFF6A5AE0),
      children: [
        const SectionTitle('Senior care suite'),
        FeatureGrid(
          children: [
            FeatureCard(
              title: 'AI Assistant',
              subtitle: 'Mode-aware senior guidance',
              icon: Icons.auto_awesome_rounded,
              color: const Color(0xFF6A5AE0),
              onTap: () =>
                  _open(context, HealthAssistantScreen(profile: profile)),
            ),
            FeatureCard(
              title: 'Ayushman Bharat',
              subtitle: 'Eligibility and document guidance',
              icon: Icons.health_and_safety_rounded,
              color: const Color(0xFF6A5AE0),
              onTap: () => _open(context, const AyushmanScreen()),
            ),
            FeatureCard(
              title: 'Memory Check',
              subtitle: 'Daily cognitive wellness scoring',
              icon: Icons.psychology_rounded,
              color: AppColors.accent,
              onTap: () => _open(context, const MemoryCheckScreen()),
            ),
            FeatureCard(
              title: 'SOS Emergency',
              subtitle: 'Alert guardians quickly',
              icon: Icons.sos_rounded,
              color: AppColors.error,
              onTap: () => _open(context, const SosScreen()),
            ),
            FeatureCard(
              title: 'Guardians',
              subtitle: 'Manage support contacts',
              icon: Icons.supervisor_account_rounded,
              color: AppColors.warning,
              onTap: () => _open(context, const GuardianScreen()),
            ),
          ],
        ),
        const SizedBox(height: 22),
        const SectionTitle('Health tools'),
        FeatureGrid(
          children: [
            FeatureCard(
              title: 'Chemical Exposure',
              subtitle: 'Analyze ingredient risk',
              icon: Icons.science_rounded,
              color: const Color(0xFF11998E),
              onTap: () => _open(context, const IngredientScreen()),
            ),
            FeatureCard(
              title: '21-Day Challenge',
              subtitle: 'Track streak and progress',
              icon: Icons.emoji_events_rounded,
              color: const Color(0xFFE99B2E),
              onTap: () => _open(context, const ChallengeScreen()),
            ),
          ],
        ),
      ],
    );
  }

  void _open(BuildContext context, Widget screen) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen));
  }
}
