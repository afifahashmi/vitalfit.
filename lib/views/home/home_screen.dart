import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../models/user_model.dart';
import '../../repositories/profile_repository.dart';
import '../adult_female/female_dashboard.dart';
import '../adult_male/male_dashboard.dart';
import '../onboarding/mode_selection_screen.dart';
import '../onboarding/onboarding_screen.dart';
import '../senior/senior_dashboard.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, authSnapshot) {
        if (authSnapshot.connectionState == ConnectionState.waiting) {
          return const _LoadingScreen(message: 'Checking your session...');
        }

        final user = authSnapshot.data;
        if (user == null) {
          return const OnboardingScreen();
        }

        return StreamBuilder<UserModel?>(
          stream: ProfileRepository().watchUserProfile(user.uid),
          builder: (context, profileSnapshot) {
            if (profileSnapshot.connectionState == ConnectionState.waiting) {
              return const _LoadingScreen(message: 'Loading your profile...');
            }

            final profile = profileSnapshot.data;
            if (profile == null || !profile.hasSelectedProfile) {
              return const ModeSelectionScreen();
            }

            switch (profile.profileType!) {
              case UserProfileType.senior:
                return SeniorDashboard(profile: profile);
              case UserProfileType.adultFemale:
                return FemaleDashboard(profile: profile);
              case UserProfileType.adultMale:
                return MaleDashboard(profile: profile);
            }
          },
        );
      },
    );
  }
}

class _LoadingScreen extends StatelessWidget {
  const _LoadingScreen({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(color: AppColors.primary),
            const SizedBox(height: 16),
            Text(message, style: const TextStyle(color: AppColors.textMedium)),
          ],
        ),
      ),
    );
  }
}
