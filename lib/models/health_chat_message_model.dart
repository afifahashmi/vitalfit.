import 'package:cloud_firestore/cloud_firestore.dart';

enum HealthChatRole {
  user('user'),
  assistant('assistant');

  const HealthChatRole(this.value);

  final String value;

  static HealthChatRole fromValue(String? value) {
    return HealthChatRole.values.firstWhere(
      (role) => role.value == value,
      orElse: () => HealthChatRole.assistant,
    );
  }
}

class HealthChatMessageModel {
  const HealthChatMessageModel({
    required this.id,
    required this.uid,
    required this.role,
    required this.content,
    required this.profileType,
    required this.createdAt,
  });

  final String id;
  final String uid;
  final HealthChatRole role;
  final String content;
  final String profileType;
  final DateTime createdAt;

  factory HealthChatMessageModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> snapshot,
  ) {
    final data = snapshot.data() ?? <String, dynamic>{};
    return HealthChatMessageModel(
      id: snapshot.id,
      uid: data['uid'] as String? ?? '',
      role: HealthChatRole.fromValue(data['role'] as String?),
      content: data['content'] as String? ?? '',
      profileType: data['profileType'] as String? ?? '',
      createdAt: _dateFromValue(data['createdAt']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'role': role.value,
      'content': content,
      'profileType': profileType,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  static DateTime _dateFromValue(Object? value) {
    if (value is Timestamp) return value.toDate();
    if (value is DateTime) return value;
    return DateTime.now();
  }
}
