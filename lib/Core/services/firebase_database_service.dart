import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:smart_tourism/View/auth/data/model/auth_user_model.dart';
import 'package:smart_tourism/View/coumminty/data/model/message_model.dart';
import 'package:smart_tourism/View/coumminty/domain/entities/message_entity.dart';
import 'package:smart_tourism/core/services/database_service.dart';

import '../../View/auth/domain/entites/auth_user_entites.dart';

class FirestoreDatabaseService implements DatabaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance
    ..settings = const Settings(persistenceEnabled: true);

  @override
  Future<AuthUserEntites> loadUser({
    required String path,
    required String uid,
  }) async {
    final userDoc = await _firestore.collection(path).doc(uid).get();

    if (!userDoc.exists) {
      throw Exception('User not found');
    }

    final userData = userDoc.data() as Map<String, dynamic>;
    return AuthUserModel.fromJson(userData);
  }

  @override
  Future<List<AuthUserEntites>> loadUsersWithoutChat({
    required String path,
    required String currentUserId,
  }) async {
    try {
      final allUsersSnapshot = await _firestore.collection(path).get();
      final allUsers = allUsersSnapshot.docs
          .map((doc) => AuthUserModel.fromJson(doc.data()))
          .where((user) => user.uId != currentUserId)
          .toList();

      final chatsSnapshot = await _firestore
          .collection('chats')
          .where('participants', arrayContains: currentUserId)
          .get();

      final usersWithChat = chatsSnapshot.docs
          .map((doc) => (doc.data())['participants'] as List<dynamic>)
          .expand((participants) => participants)
          .toSet();

      return allUsers
          .where((user) => !usersWithChat.contains(user.uId))
          .toList();
    } catch (e) {
      throw Exception('Failed to load users without chat: $e');
    }
  }

  @override
  Stream<List<AuthUserEntites>> streamChatUsers({
    required String uid,
    required String chatPath,
    required String userPath,
  }) {
    return _firestore
        .collection(chatPath)
        .where('participants', arrayContains: uid)
        .snapshots()
        .asyncMap((chatSnapshot) async {
      try {
        if (chatSnapshot.docs.isEmpty) return [];

        Set<String> participantIds = chatSnapshot.docs.expand((doc) {
          List<String> participants =
              List<String>.from(doc.data()['participants']);
          participants.remove(uid);
          return participants;
        }).toSet();

        if (participantIds.isEmpty) return [];

        final usersSnapshot = await _firestore
            .collection(userPath)
            .where('uId', whereIn: participantIds.toList())
            .get();

        return usersSnapshot.docs
            .map((doc) => AuthUserModel.fromJson(doc.data()))
            .toList();
      } catch (e) {
        log("Error in streamChatUsers (Data Source): $e");
        return [];
      }
    });
  }

  @override
  Future<void> createChatIfNotExists({
    required String chatId,
    required String chatPath,
    required List<String> participants,
  }) async {
    final chatDoc = _firestore.collection(chatPath).doc(chatId);
    final chatSnapshot = await chatDoc.get();

    if (!chatSnapshot.exists) {
      await chatDoc.set({
        'participants': participants,
        'createdAt': FieldValue.serverTimestamp(),
      });
    }
  }

  @override
  Future<void> sendMessage({
    required String chatId,
    required MessageModel message,
    required String chatPath,
    required String messagePath,
  }) async {
    await _firestore
        .collection(chatPath)
        .doc(chatId)
        .collection(messagePath)
        .doc(message.id)
        .set(message.toMap());
  }

  @override
  Stream<List<MessageEntity>> streamMessages({
    required String chatId,
    required String chatPath,
    required String messagePath,
    int? limit,
    DateTime? startAfter,
    bool descending = true,
  }) {
    var query = _firestore
        .collection(chatPath)
        .doc(chatId)
        .collection(messagePath)
        .orderBy('timestamp', descending: descending);

    if (limit != null) {
      query = query.limit(limit);
    }

    if (startAfter != null) {
      query = query.startAfter([startAfter.millisecondsSinceEpoch]);
    }

    return query.snapshots().map((snapshot) =>
        snapshot.docs.map((doc) => MessageModel.fromJson(doc.data())).toList());
  }

  @override
  Future<void> updateLastMessage({
    required String chatId,
    required String currentUserId,
    required String receiverId,
    required String chatPath,
    required String message,
    required DateTime timestamp,
  }) async {
    final lastMessageData = {
      "lastMessage": {
        "content": message,
        "timestamp": timestamp.millisecondsSinceEpoch,
        "senderId": currentUserId,
        "receiverId": receiverId,
      },
    };
    await _firestore
        .collection(
          chatPath,
        )
        .doc(chatId)
        .update(lastMessageData);
  }

  @override
  Future<Map<String, dynamic>?> getLastMessage({
    required String chatId,
    required String chatPath,
  }) async {
    final chatDoc = await _firestore.collection(chatPath).doc(chatId).get();
    return chatDoc.data()?['lastMessage'] as Map<String, dynamic>?;
  }

  @override
  Future<List<MessageEntity>> getInitialMessages({
    required String chatId,
    required String chatPath,
    required String messagePath,
  }) async {
    final snapshot = await _firestore
        .collection(chatPath)
        .doc(chatId)
        .collection(messagePath)
        .orderBy('timestamp', descending: true)
        .limit(20)
        .get();

    return snapshot.docs
        .map((doc) => MessageModel.fromJson(doc.data()))
        .toList();
  }

  @override
  Future<void> updateUnreadMessagesCount({
    required String chatId,
    required String userId,
    required String chatPath,
    bool increment = true,
  }) async {
    final chatDoc = _firestore.collection(chatPath).doc(chatId);

    await _firestore.runTransaction((transaction) async {
      final snapshot = await transaction.get(chatDoc);
      final data = snapshot.data() as Map<String, dynamic>;
      final currentCount = data['unreadMessagesCount']?[userId] ?? 0;

      transaction.update(chatDoc, {
        'unreadMessagesCount.$userId': increment
            ? currentCount + 1
            : (currentCount - 1).clamp(0, double.infinity),
      });
    });
  }

  @override
  Future<void> resetUnreadMessagesCount({
    required String chatId,
    required String userId,
    required String chatPath,
  }) async {
    final chatDoc = _firestore.collection(chatPath).doc(chatId);
    await chatDoc.update({
      'unreadMessagesCount.$userId': 0,
    });
  }

  @override
  Stream<Map<String, bool>> streamTypingStatus({
    required String chatId,
    required String chatPath,
  }) {
    return _firestore
        .collection(chatPath)
        .doc(chatId)
        .snapshots()
        .map((snapshot) {
      final typingStatus =
          snapshot.data()?['typingStatus'] as Map<String, dynamic>?;

      return typingStatus?.map((key, value) => MapEntry(key, value as bool)) ??
          {};
    });
  }

  @override
  Stream<Map<String, bool>> streamOnlineStatus({
    required String chatId,
    required String chatPath,
  }) {
    return _firestore
        .collection(chatPath)
        .doc(chatId)
        .snapshots()
        .map((snapshot) {
      final onlineStatus =
          snapshot.data()?['onlineStatus'] as Map<String, dynamic>?;

      return onlineStatus?.map((key, value) => MapEntry(key, value as bool)) ??
          {};
    });
  }

  Future<int> getUnreadMessagesCount(
      {required String chatId,
      required String chatPath,
      required String uid}) async {
    final chatDoc = await _firestore.collection(chatPath).doc(chatId).get();
    final data = chatDoc.data() as Map<String, dynamic>;
    return data['unreadMessagesCount']?[uid] ?? 0;
  }

  @override
  Future<List<QueryDocumentSnapshot<Map<String, dynamic>>>> getCachedChatUsers(
      String uid) async {
    try {
      final snapshot = await _firestore
          .collection('chats')
          .where('participants', arrayContains: uid)
          .get(const GetOptions(
              source: Source.cache)); 
      return snapshot.docs;
    } catch (e) {
      log("Error loading cached chat users: $e");
      return [];
    }
  }
}
