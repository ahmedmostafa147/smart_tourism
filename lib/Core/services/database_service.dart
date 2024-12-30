
abstract class DatabaseService {
  Future<void> addUserData({
    required String path,
    required Map<String, dynamic> data,
  });

  Future<void> updateUserData({
    required String path,
    required String uid,
    required Map<String, dynamic> data,
  });

  Future<Map<String, dynamic>> getUserData({
    required String path,
    required String uid,
  });

  Stream<List<Map<String, dynamic>>> getUsers({
    required String path,
    Map<String, dynamic>? filters,
  });

  Future<void> deleteUserData({
    required String path,
    required String uid,
  });

  Future<void> createChat({
    required String path,
    required Map<String, dynamic> chat,
  });
}
