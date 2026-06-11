import 'package:flutter/material.dart';

import '../../core/widgets/dashboard_widgets.dart';

class RecoveryScreen extends StatelessWidget {
  const RecoveryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SimpleFeatureScreen(
      title: 'Recovery Recommendations',
      description:
          'Use symptoms and wearable signals to generate rest, sleep, and recovery recommendations.',
      icon: Icons.bedtime_rounded,
      color: Color(0xFFFFB347),
      primaryActionLabel: 'Generate Recovery Plan',
    );
  }
}
