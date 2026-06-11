import 'package:flutter/material.dart';

import '../../core/widgets/dashboard_widgets.dart';

class FemaleWellnessScreen extends StatelessWidget {
  const FemaleWellnessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SimpleFeatureScreen(
      title: 'Wellness Recommendations',
      description:
          'Generate wellness recommendations from your tracked symptoms and active profile mode.',
      icon: Icons.self_improvement_rounded,
      color: Color(0xFF6C63FF),
      primaryActionLabel: 'Generate Wellness Plan',
    );
  }
}
