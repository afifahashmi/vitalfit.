import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/dashboard_widgets.dart';
import '../../models/user_model.dart';
import '../ai/health_assistant_screen.dart';
import '../challenges/challenge_screen.dart';
import '../chemical_scanner/ingredient_screen.dart';
import 'fitness_screen.dart';
import 'recovery_screen.dart';
import 'wellness_screen.dart';

class MaleDashboard extends StatelessWidget {
  const MaleDashboard({super.key, required this.profile});

  final UserModel profile;

  @override
  Widget build(BuildContext context) {
    return DashboardScaffold(
      title: 'Male Wellness',
      subtitle:
          'Fitness insights, recovery support, nutrition, and symptom tracking.',
      accentColor: const Color(0xFF11998E),
      children: [
        const SectionTitle('Wellness module'),
        FeatureGrid(
          children: [
            FeatureCard(
              title: 'AI Assistant',
              subtitle: 'Adaptive fitness and recovery chat',
              icon: Icons.auto_awesome_rounded,
              color: const Color(0xFF11998E),
              onTap: () =>
                  _open(context, HealthAssistantScreen(profile: profile)),
            ),
            FeatureCard(
              title: 'Symptom Tracking',
              subtitle: 'Log health symptoms',
              icon: Icons.monitor_heart_rounded,
              color: const Color(0xFF11998E),
              onTap: () => _open(context, const MaleWellnessScreen()),
            ),
            FeatureCard(
              title: 'Fitness Insights',
              subtitle: 'Activity and training view',
              icon: Icons.fitness_center_rounded,
              color: AppColors.primary,
              onTap: () => _open(context, const FitnessScreen()),
            ),
            FeatureCard(
              title: 'Recovery',
              subtitle: 'Sleep and rest recommendations',
              icon: Icons.bedtime_rounded,
              color: AppColors.warning,
              onTap: () => _open(context, const RecoveryScreen()),
            ),
            FeatureCard(
              title: 'Nutrition',
              subtitle: 'Food guidance through wellness flow',
              icon: Icons.restaurant_menu_rounded,
              color: AppColors.accent,
              onTap: () => _open(context, const MaleWellnessScreen()),
            ),
            FeatureCard(
              title: 'Chemical Exposure',
              subtitle: 'Analyze ingredient risk',
              icon: Icons.science_rounded,
              color: const Color(0xFF6172F3),
              onTap: () => _open(context, const IngredientScreen()),
            ),
            FeatureCard(
              title: '21-Day Challenge',
              subtitle: 'Track consistency',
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
