import 'package:flutter/material.dart';

import '../../core/widgets/dashboard_widgets.dart';

class FemaleNutritionScreen extends StatelessWidget {
  const FemaleNutritionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SimpleFeatureScreen(
      title: 'Nutrition Recommendations',
      description:
          'Create nutrition recommendations tailored to female wellness symptoms and health goals.',
      icon: Icons.restaurant_rounded,
      color: Color(0xFF00D4AA),
      primaryActionLabel: 'Create Nutrition Plan',
    );
  }
}
