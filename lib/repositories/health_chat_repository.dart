import 'package:cloud_firestore/cloud_firestore.dart';

import '../core/services/ai_assistant_service.dart';
import '../core/services/api_service.dart';
import '../core/services/firestore_service.dart';
import '../models/health_chat_message_model.dart';
import '../models/user_model.dart';

class HealthChatFailure implements Exception {
  const HealthChatFailure(this.message);

  final String message;

  @override
  String toString() => message;
}

class HealthChatRepository {
  HealthChatRepository({
    FirestoreService? firestoreService,
    AiAssistantService? aiAssistantService,
  }) : _firestoreService = firestoreService ?? FirestoreService(),
       _aiAssistantService = aiAssistantService ?? AiAssistantService();

  final FirestoreService _firestoreService;
  final AiAssistantService _aiAssistantService;

  CollectionReference<Map<String, dynamic>> _messagesCollection(String uid) {
    return _firestoreService
        .userDocument(uid)
        .collection(ApiService.healthAssistantCollection);
  }

  Stream<List<HealthChatMessageModel>> watchMessages(String uid) {
    return _messagesCollection(uid)
        .orderBy('createdAt', descending: false)
        .limitToLast(60)
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs.map(HealthChatMessageModel.fromFirestore).toList(),
        );
  }

  Future<void> sendMessage({
    required String uid,
    required UserProfileType profileType,
    required String message,
  }) async {
    final trimmed = message.trim();
    if (trimmed.isEmpty) {
      throw const HealthChatFailure('Enter a message first.');
    }

    try {
      final collection = _messagesCollection(uid);
      await collection.add({
        'uid': uid,
        'role': HealthChatRole.user.value,
        'content': trimmed,
        'profileType': profileType.value,
        'createdAt': FieldValue.serverTimestamp(),
      });

      final recentMessages = await _recentMessagePayload(uid);
      final reply = await _aiAssistantService.sendHealthMessage(
        profileType: profileType,
        message: trimmed,
        recentMessages: recentMessages,
      );

      await collection.add({
        'uid': uid,
        'role': HealthChatRole.assistant.value,
        'content': reply,
        'profileType': profileType.value,
        'createdAt': FieldValue.serverTimestamp(),
      });
    } on FirebaseException catch (error) {
      throw HealthChatFailure(
        error.message ?? 'Unable to send message. Please try again.',
      );
    } catch (error) {
      if (error is HealthChatFailure) rethrow;
      throw const HealthChatFailure(
        'Unable to reach the health assistant. Please try again.',
      );
    }
  }

  Future<List<Map<String, dynamic>>> _recentMessagePayload(String uid) async {
    final snapshot = await _messagesCollection(
      uid,
    ).orderBy('createdAt', descending: true).limit(10).get();

    return snapshot.docs.reversed
        .map(
          (doc) => {
            'role': doc.data()['role'],
            'content': doc.data()['content'],
          },
        )
        .toList();
  }
}
