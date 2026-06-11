import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  FirestoreService({FirebaseFirestore? firestore})
    : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get usersCollection =>
      _firestore.collection('users');

  DocumentReference<Map<String, dynamic>> userDocument(String uid) {
    return usersCollection.doc(uid);
  }

  Future<void> setUserProfile({
    required String uid,
    required Map<String, dynamic> data,
    bool merge = true,
  }) {
    return userDocument(uid).set(data, SetOptions(merge: merge));
  }

  Future<DocumentSnapshot<Map<String, dynamic>>> getUserProfile(String uid) {
    return userDocument(uid).get();
  }

  Stream<DocumentSnapshot<Map<String, dynamic>>> watchUserProfile(String uid) {
    return userDocument(uid).snapshots();
  }

  Future<void> updateUserProfile({
    required String uid,
    required Map<String, dynamic> data,
  }) {
    return userDocument(uid).update(data);
  }
}
