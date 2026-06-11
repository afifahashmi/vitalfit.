import 'package:cloud_firestore/cloud_firestore.dart';

enum UserProfileType {
  senior('senior'),
  adultFemale('adultFemale'),
  adultMale('adultMale');

  const UserProfileType(this.value);

  final String value;

  static UserProfileType? fromValue(String? value) {
    for (final type in UserProfileType.values) {
      if (type.value == value) return type;
    }
    return null;
  }
}

class UserModel {
  const UserModel({
    required this.uid,
    required this.email,
    this.name,
    this.profileType,
    required this.createdAt,
    required this.updatedAt,
  });

  final String uid;
  final String email;
  final String? name;
  final UserProfileType? profileType;
  final DateTime createdAt;
  final DateTime updatedAt;

  bool get hasSelectedProfile => profileType != null;

  factory UserModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> snapshot,
  ) {
    final data = snapshot.data() ?? <String, dynamic>{};
    return UserModel.fromMap(snapshot.id, data);
  }

  factory UserModel.fromMap(String uid, Map<String, dynamic> map) {
    return UserModel(
      uid: uid,
      email: map['email'] as String? ?? '',
      name: map['name'] as String?,
      profileType: UserProfileType.fromValue(map['profileType'] as String?),
      createdAt: _dateFromValue(map['createdAt']),
      updatedAt: _dateFromValue(map['updatedAt']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'email': email,
      'name': name,
      'profileType': profileType?.value,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
    };
  }

  UserModel copyWith({
    String? email,
    String? name,
    UserProfileType? profileType,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserModel(
      uid: uid,
      email: email ?? this.email,
      name: name ?? this.name,
      profileType: profileType ?? this.profileType,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  static DateTime _dateFromValue(Object? value) {
    if (value is Timestamp) return value.toDate();
    if (value is DateTime) return value;
    return DateTime.fromMillisecondsSinceEpoch(0);
  }
}
