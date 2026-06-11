import 'package:flutter/material.dart';

import '../../core/widgets/dashboard_widgets.dart';

class AyushmanScreen extends StatelessWidget {
  const AyushmanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SimpleFeatureScreen(
      title: 'Ayushman Bharat Assistant',
      description:
          'Start an eligibility and documentation workflow for Ayushman Bharat guidance. Application submission is handled as a guided checklist in VitalFit.',
      icon: Icons.health_and_safety_rounded,
      color: Color(0xFF6A5AE0),
      primaryActionLabel: 'Start Guidance',
    );
  }
}
