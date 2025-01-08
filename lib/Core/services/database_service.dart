import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:smart_tourism/View/auth/domain/entites/auth_user_entites.dart';
import 'package:smart_tourism/View/coumminty/data/model/message_model.dart';

import '../../View/coumminty/domain/entities/message_entity.dart';
import '../error/failures.dart';

abstract class DatabaseService {
  Future<AuthUserEntites> loadUser({
    required String path,
    required String uid,
  });

  Future<List<AuthUserEntites>> loadUsersWithoutChat({
    required String path,
    required String currentUserId,
  });

  Stream<List<AuthUserEntites>> streamChatUsers({
    required String uid,
    required String chatPath,
    required String userPath,
  });

  Future<void> sendMessage({
    required String chatId,
    required MessageModel message,
    required String chatPath,
    required String messagePath,
  });

  Stream<List<MessageEntity>> streamMessages({
    required String chatId,
    required String chatPath,
    required String messagePath,
    int? limit,
    DateTime? startAfter,
    bool descending = true,
  });

  Future<void> updateLastMessage({
    required String chatId,
    required String currentUserId,
    required String receiverId,
    required String chatPath,
    required String message,
    required DateTime timestamp,
  });
  Future<void> createChatIfNotExists({
    required String chatId,
    required String chatPath,
    required List<String> participants,
  });

  Future<Map<String, dynamic>?> getLastMessage({
    required String chatId,
    required String chatPath,
  });
  Future<List<MessageEntity>> getInitialMessages({
    required String chatId,
    required String chatPath,
    required String messagePath,
  });
  Future<void> updateUnreadMessagesCount({
    required String chatId,
    required String userId,
    required String chatPath,
    bool increment = true,
  });
  Future<void> resetUnreadMessagesCount({
    required String chatId,
    required String userId,
    required String chatPath,
  });

  Stream<Map<String, bool>> streamTypingStatus({
    required String chatId,
    required String chatPath,
  });

  Stream<Map<String, bool>> streamOnlineStatus({
    required String chatId,
    required String chatPath,
  });
  Future<List<QueryDocumentSnapshot<Map<String, dynamic>>>> getCachedChatUsers(
      String uid);

  Future<int> getUnreadMessagesCount(
      {required String chatId, required String chatPath, required String uid});
}
