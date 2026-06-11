import '../../data/remote/gemini_api.dart';
import '../../models/user_model.dart';

class AiAssistantService {
  AiAssistantService({GeminiApi? geminiApi})
    : _geminiApi = geminiApi ?? GeminiApi();

  final GeminiApi _geminiApi;

  Future<String> sendHealthMessage({
    required UserProfileType profileType,
    required String message,
    required List<Map<String, dynamic>> recentMessages,
  }) {
    return _geminiApi.generateHealthAssistantReply(
      profileType: profileType,
      message: message,
      recentMessages: recentMessages,
    );
  }
}
