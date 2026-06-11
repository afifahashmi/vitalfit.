import 'package:flutter/foundation.dart';

import '../models/health_chat_message_model.dart';
import '../models/user_model.dart';
import '../repositories/health_chat_repository.dart';

class HealthChatController extends ChangeNotifier {
  HealthChatController({HealthChatRepository? healthChatRepository})
    : _healthChatRepository = healthChatRepository ?? HealthChatRepository();

  final HealthChatRepository _healthChatRepository;

  bool isSending = false;
  String? errorMessage;

  Stream<List<HealthChatMessageModel>> watchMessages(String uid) {
    return _healthChatRepository.watchMessages(uid);
  }

  Future<bool> sendMessage({
    required String uid,
    required UserProfileType profileType,
    required String message,
  }) async {
    isSending = true;
    errorMessage = null;
    notifyListeners();

    try {
      await _healthChatRepository.sendMessage(
        uid: uid,
        profileType: profileType,
        message: message,
      );
      isSending = false;
      notifyListeners();
      return true;
    } on HealthChatFailure catch (error) {
      isSending = false;
      errorMessage = error.message;
      notifyListeners();
      return false;
    } catch (_) {
      isSending = false;
      errorMessage = 'Unable to send message. Please try again.';
      notifyListeners();
      return false;
    }
  }
}
