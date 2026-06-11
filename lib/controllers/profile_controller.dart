import 'package:flutter/foundation.dart';

import '../models/user_model.dart';
import '../repositories/profile_repository.dart';

class ProfileController extends ChangeNotifier {
  ProfileController({ProfileRepository? profileRepository})
    : _profileRepository = profileRepository ?? ProfileRepository();

  final ProfileRepository _profileRepository;

  bool isLoading = false;
  String? errorMessage;
  UserModel? profile;

  Future<void> loadProfile(String uid) async {
    _setLoading();
    try {
      profile = await _profileRepository.getUserProfile(uid);
      _clearLoading();
    } on ProfileFailure catch (error) {
      _setError(error.message);
    } catch (_) {
      _setError('Unable to load profile. Please try again.');
    }
  }

  Future<bool> saveSelectedMode({
    required String uid,
    required UserProfileType profileType,
  }) async {
    _setLoading();
    try {
      await _profileRepository.saveSelectedMode(
        uid: uid,
        profileType: profileType,
      );
      profile = await _profileRepository.getUserProfile(uid);
      _clearLoading();
      return true;
    } on ProfileFailure catch (error) {
      _setError(error.message);
      return false;
    } catch (_) {
      _setError('Unable to save selected mode. Please try again.');
      return false;
    }
  }

  Stream<UserModel?> watchProfile(String uid) {
    return _profileRepository.watchUserProfile(uid);
  }

  void _setLoading() {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
  }

  void _clearLoading() {
    isLoading = false;
    errorMessage = null;
    notifyListeners();
  }

  void _setError(String message) {
    isLoading = false;
    errorMessage = message;
    notifyListeners();
  }
}
