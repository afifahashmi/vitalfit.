import 'package:flutter/material.dart';

import '../../core/widgets/dashboard_widgets.dart';

class MemoryCheckScreen extends StatelessWidget {
  const MemoryCheckScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SimpleFeatureScreen(
      title: 'Cognitive Wellness Check',
      description:
          'Complete daily memory questions, calculate a score, and track progress across check-ins.',
      icon: Icons.psychology_rounded,
      color: Color(0xFF00D4AA),
      primaryActionLabel: 'Begin Check',
    );
  }
}
