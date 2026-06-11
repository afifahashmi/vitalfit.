import 'package:flutter/material.dart';

import '../../core/widgets/dashboard_widgets.dart';

class IngredientScreen extends StatelessWidget {
  const IngredientScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SimpleFeatureScreen(
      title: 'Chemical Exposure Intelligence',
      description:
          'Enter product ingredients, analyze toxicity risk, save reports, and track cumulative exposure history.',
      icon: Icons.science_rounded,
      color: Color(0xFF11998E),
      primaryActionLabel: 'Analyze Ingredients',
    );
  }
}
