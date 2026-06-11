import 'package:flutter/material.dart';

import '../../core/widgets/dashboard_widgets.dart';

class SosScreen extends StatelessWidget {
  const SosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SimpleFeatureScreen(
      title: 'SOS Emergency',
      description:
          'Send an emergency alert to saved guardians and store the event in emergency history.',
      icon: Icons.sos_rounded,
      color: Color(0xFFFF6B6B),
      primaryActionLabel: 'Send SOS',
    );
  }
}
