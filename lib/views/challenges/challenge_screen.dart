import 'package:flutter/material.dart';

import '../../core/widgets/dashboard_widgets.dart';

class ChallengeScreen extends StatelessWidget {
  const ChallengeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SimpleFeatureScreen(
      title: '21-Day Challenge',
      description:
          'Track daily completion, maintain your streak, monitor progress, and unlock achievement badges.',
      icon: Icons.emoji_events_rounded,
      color: Color(0xFFE99B2E),
      primaryActionLabel: 'Mark Today Complete',
    );
  }
}
