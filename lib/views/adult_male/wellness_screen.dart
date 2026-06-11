import 'package:flutter/material.dart';

import '../../core/widgets/dashboard_widgets.dart';

class MaleWellnessScreen extends StatelessWidget {
  const MaleWellnessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SimpleFeatureScreen(
      title: 'Symptom Tracking',
      description:
          'Record symptoms for the male wellness module and generate fitness, recovery, and nutrition recommendations.',
      icon: Icons.monitor_heart_rounded,
      color: Color(0xFF11998E),
      primaryActionLabel: 'Log Symptoms',
    );
  }
}
