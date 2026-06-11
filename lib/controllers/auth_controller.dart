import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

import '../repositories/auth_repository.dart';

class AuthController extends ChangeNotifier {
  AuthController({AuthRepository? authRepository})
    : _authRepository = authRepository ?? AuthRepository();

  final AuthRepository _authRepository;

  bool isLoading = false;
  String? errorMessage;
  User? user;

  Stream<User?> get authStateChanges => _authRepository.authStateChanges;

  bool get isAuthenticated =>
      user != null || _authRepository.currentUser != null;

  Future<bool> register({
    required String email,
    required String password,
  }) async {
    return _runAuthAction(
      () => _authRepository.register(email: email, password: password),
    );
  }

  Future<bool> login({required String email, required String password}) async {
    return _runAuthAction(
      () => _authRepository.login(email: email, password: password),
    );
  }

  Future<bool> sendPasswordResetEmail(String email) async {
    _setLoading();
    try {
      await _authRepository.sendPasswordResetEmail(email);
      _clearLoading();
      return true;
    } on AuthFailure catch (error) {
      _setError(error.message);
      return false;
    } catch (_) {
      _setError('Unable to send reset email. Please try again.');
      return false;
    }
  }

  Future<void> signOut() async {
    _setLoading();
    await _authRepository.signOut();
    user = null;
    _clearLoading();
  }

  Future<bool> _runAuthAction(Future<User> Function() action) async {
    _setLoading();
    try {
      user = await action();
      _clearLoading();
      return true;
    } on AuthFailure catch (error) {
      _setError(error.message);
      return false;
    } catch (_) {
      _setError('Authentication failed. Please try again.');
      return false;
    }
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
