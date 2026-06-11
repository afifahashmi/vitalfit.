import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../core/services/firestore_service.dart';
import '../models/user_model.dart';

class ProfileFailure implements Exception {
  const ProfileFailure(this.message);

  final String message;

  @override
  String toString() => message;
}

class ProfileRepository {
  ProfileRepository({FirestoreService? firestoreService})
    : _firestoreService = firestoreService ?? FirestoreService();

  final FirestoreService _firestoreService;

  Future<void> createUserProfile(User user) async {
    try {
      final existingProfile = await _firestoreService.getUserProfile(user.uid);
      if (existingProfile.exists) return;

      final now = FieldValue.serverTimestamp();
      await _firestoreService.setUserProfile(
        uid: user.uid,
        data: {
          'uid': user.uid,
          'email': user.email ?? '',
          'name': user.displayName,
          'profileType': null,
          'createdAt': now,
          'updatedAt': now,
        },
      );
    } on FirebaseException catch (error) {
      throw ProfileFailure(
        error.message ?? 'Unable to create user profile. Please try again.',
      );
    }
  }

  Future<UserModel?> getUserProfile(String uid) async {
    try {
      final snapshot = await _firestoreService.getUserProfile(uid);
      if (!snapshot.exists) return null;
      return UserModel.fromFirestore(snapshot);
    } on FirebaseException catch (error) {
      throw ProfileFailure(
        error.message ?? 'Unable to load user profile. Please try again.',
      );
    }
  }

  Stream<UserModel?> watchUserProfile(String uid) {
    return _firestoreService.watchUserProfile(uid).map((snapshot) {
      if (!snapshot.exists) return null;
      return UserModel.fromFirestore(snapshot);
    });
  }

  Future<void> saveSelectedMode({
    required String uid,
    required UserProfileType profileType,
  }) async {
    try {
      await _firestoreService.setUserProfile(
        uid: uid,
        data: {
          'uid': uid,
          'profileType': profileType.value,
          'modeConfiguration': _defaultModeConfiguration(profileType),
          'updatedAt': FieldValue.serverTimestamp(),
        },
      );
    } on FirebaseException catch (error) {
      throw ProfileFailure(
        error.message ?? 'Unable to save selected mode. Please try again.',
      );
    }
  }

  Map<String, dynamic> _defaultModeConfiguration(UserProfileType profileType) {
    switch (profileType) {
      case UserProfileType.senior:
        return {
          'seniorCareEnabled': true,
          'ayushmanAssistantEnabled': true,
          'cognitiveWellnessEnabled': true,
          'sosEnabled': true,
          'guardianDashboardEnabled': true,
        };
      case UserProfileType.adultFemale:
        return {
          'femaleWellnessEnabled': true,
          'symptomTrackingEnabled': true,
          'nutritionRecommendationsEnabled': true,
          'wellnessRecommendationsEnabled': true,
        };
      case UserProfileType.adultMale:
        return {
          'maleWellnessEnabled': true,
          'symptomTrackingEnabled': true,
          'fitnessInsightsEnabled': true,
          'recoveryRecommendationsEnabled': true,
          'nutritionRecommendationsEnabled': true,
        };
    }
  }
}
