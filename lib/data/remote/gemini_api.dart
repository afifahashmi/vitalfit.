import 'package:cloud_functions/cloud_functions.dart';

import '../../core/services/api_service.dart';
import '../../models/user_model.dart';

class GeminiApi {
  GeminiApi({FirebaseFunctions? functions})
    : _functions = functions ?? FirebaseFunctions.instance;

  final FirebaseFunctions _functions;

  Future<String> generateHealthAssistantReply({
    required UserProfileType profileType,
    required String message,
    required List<Map<String, dynamic>> recentMessages,
  }) async {
    final callable = _functions.httpsCallable(
      ApiService.generateHealthAssistantReply,
    );
    final result = await callable.call<Map<String, dynamic>>({
      'profileType': profileType.value,
      'message': message,
      'recentMessages': recentMessages,
      'promptTemplate': GeminiPromptTemplates.healthAssistant(profileType),
    });

    final data = result.data;
    return data['reply'] as String? ??
        'I could not generate a response right now. Please try again.';
  }
}

class GeminiPromptTemplates {
  GeminiPromptTemplates._();

  static String healthAssistant(UserProfileType profileType) {
    final modeInstructions = switch (profileType) {
      UserProfileType.senior =>
        'Focus on senior care, Ayushman Bharat guidance, cognitive wellness, SOS readiness, medication-safety reminders, nutrition, and gentle wellness support.',
      UserProfileType.adultFemale =>
        'Focus on symptom tracking, female wellness recommendations, nutrition, hydration, rest, and practical daily health guidance.',
      UserProfileType.adultMale =>
        'Focus on symptom tracking, fitness insights, recovery, sleep, nutrition, and sustainable wellness guidance.',
    };

    return '''
You are VitalFit's health assistant.
Active user mode: ${profileType.value}.
$modeInstructions

Rules:
- Give concise, practical, non-diagnostic guidance.
- Do not claim to replace a doctor.
- Mention urgent medical care only for severe red-flag symptoms.
- Use the user's active mode to prioritize recommendations.
- Return plain text only, no markdown tables.
''';
  }

  static List<String> starterPrompts(UserProfileType profileType) {
    return switch (profileType) {
      UserProfileType.senior => const [
        'Help me prepare Ayushman Bharat documents.',
        'Create a simple memory wellness routine.',
        'What should I do after pressing SOS?',
      ],
      UserProfileType.adultFemale => const [
        'I want to log my symptoms today.',
        'Suggest nutrition for low energy.',
        'Create a gentle wellness routine.',
      ],
      UserProfileType.adultMale => const [
        'Help me understand my recovery today.',
        'Suggest nutrition for training days.',
        'Create a fitness-focused wellness plan.',
      ],
    };
  }
}
