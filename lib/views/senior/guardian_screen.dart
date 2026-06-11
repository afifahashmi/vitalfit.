import 'package:flutter/material.dart';

import '../../core/widgets/dashboard_widgets.dart';

class GuardianScreen extends StatelessWidget {
  const GuardianScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SimpleFeatureScreen(
      title: 'Guardian Dashboard',
      description:
          'Manage guardian profiles, senior monitoring, and emergency notification readiness.',
      icon: Icons.supervisor_account_rounded,
      color: Color(0xFFFFB347),
      primaryActionLabel: 'Manage Guardians',
    );
  }
}
