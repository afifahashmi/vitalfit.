import 'package:flutter/material.dart';

import '../../core/widgets/dashboard_widgets.dart';

class CycleTrackingScreen extends StatelessWidget {
  const CycleTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SimpleFeatureScreen(
      title: 'Symptom Tracking',
      description:
          'Record symptoms for the female wellness module and use them for personalized wellness recommendations.',
      icon: Icons.edit_calendar_rounded,
      color: Color(0xFFE91E8C),
      primaryActionLabel: 'Log Symptoms',
    );
  }
}
