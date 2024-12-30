import 'package:cloud_firestore/cloud_firestore.dart';
import 'database_service.dart';

class FirestoreDatabaseService implements DatabaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Future<void> addUserData({
    required String path,
    required Map<String, dynamic> data,
  }) async {
    final DocumentReference documentReference =
        _firestore.collection(path).doc();
    await documentReference.set(data);
  }

  @override
  Future<void> updateUserData({
    required String path,
    required String uid,
    required Map<String, dynamic> data,
  }) async {
    await _firestore.collection(path).doc(uid).update(data);
  }

  @override
  Future<Map<String, dynamic>> getUserData({
    required String path,
    required String uid,
  }) async {
    final DocumentSnapshot documentSnapshot =
        await _firestore.collection(path).doc(uid).get();
    return documentSnapshot.data() as Map<String, dynamic>;
  }

  @override
  Stream<List<Map<String, dynamic>>> getUsers({
    required String path,
    Map<String, dynamic>? filters,
  }) {
    Query query = _firestore.collection(path);
    if (filters != null) {
      filters.forEach((key, value) {
        query = query.where(key, isEqualTo: value);
      });
    }
    return query.snapshots().map((QuerySnapshot querySnapshot) {
      return querySnapshot.docs
          .map((QueryDocumentSnapshot queryDocumentSnapshot) =>
              queryDocumentSnapshot.data() as Map<String, dynamic>)
          .toList();
    });
  }

  @override
  Future<void> deleteUserData({
    required String path,
    required String uid,
  }) async {
    await _firestore.collection(path).doc(uid).delete();
  }

  @override
  Future<DocumentReference> createChat({
    required String path,
    required Map<String, dynamic> chat,
  }) async {
    return await _firestore.collection(path).add(chat);
  }
}
