import 'package:flutter/material.dart';

import '../../core/widgets/dashboard_widgets.dart';

class FitnessScreen extends StatelessWidget {
  const FitnessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SimpleFeatureScreen(
      title: 'Fitness Insights',
      description:
          'Review activity signals and generate fitness insights for your active profile mode.',
      icon: Icons.fitness_center_rounded,
      color: Color(0xFF6C63FF),
      primaryActionLabel: 'View Fitness Insights',
    );
  }
}
