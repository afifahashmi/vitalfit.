import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/dashboard_widgets.dart';
import '../../models/user_model.dart';
import '../ai/health_assistant_screen.dart';
import '../challenges/challenge_screen.dart';
import '../chemical_scanner/ingredient_screen.dart';
import 'cycle_tracking_screen.dart';
import 'nutrition_screen.dart';
import 'wellness_screen.dart';

class FemaleDashboard extends StatelessWidget {
  const FemaleDashboard({super.key, required this.profile});

  final UserModel profile;

  @override
  Widget build(BuildContext context) {
    return DashboardScaffold(
      title: 'Female Wellness',
      subtitle:
          'Track symptoms, nutrition, and wellness recommendations for your active mode.',
      accentColor: const Color(0xFFE91E8C),
      children: [
        const SectionTitle('Wellness module'),
        FeatureGrid(
          children: [
            FeatureCard(
              title: 'AI Assistant',
              subtitle: 'Adaptive female wellness chat',
              icon: Icons.auto_awesome_rounded,
              color: const Color(0xFFE91E8C),
              onTap: () =>
                  _open(context, HealthAssistantScreen(profile: profile)),
            ),
            FeatureCard(
              title: 'Symptom Tracking',
              subtitle: 'Log symptoms and patterns',
              icon: Icons.edit_calendar_rounded,
              color: const Color(0xFFE91E8C),
              onTap: () => _open(context, const CycleTrackingScreen()),
            ),
            FeatureCard(
              title: 'Wellness Plan',
              subtitle: 'Personal wellness recommendations',
              icon: Icons.self_improvement_rounded,
              color: AppColors.primary,
              onTap: () => _open(context, const FemaleWellnessScreen()),
            ),
            FeatureCard(
              title: 'Nutrition',
              subtitle: 'Food and hydration guidance',
              icon: Icons.restaurant_rounded,
              color: AppColors.accent,
              onTap: () => _open(context, const FemaleNutritionScreen()),
            ),
            FeatureCard(
              title: 'Chemical Exposure',
              subtitle: 'Analyze ingredients safely',
              icon: Icons.science_rounded,
              color: const Color(0xFF11998E),
              onTap: () => _open(context, const IngredientScreen()),
            ),
            FeatureCard(
              title: '21-Day Challenge',
              subtitle: 'Build a daily health streak',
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
