import 'package:dartz/dartz.dart';
import 'package:smart_tourism/View/coumminty/data/model/message_model.dart';
import 'package:smart_tourism/core/error/failures.dart';

import '../../../auth/domain/entites/auth_user_entites.dart';
import '../entities/message_entity.dart';

abstract class CommunityRepository {
  Future<Either<Failure, AuthUserEntites>> loadUser({
    required String uid,
  });

  Future<Either<Failure, List<AuthUserEntites>>> loadUsersWithoutChat({
    required String currentUserId,
  });

  Stream<Either<Failure, List<AuthUserEntites>>> streamChatUsers({
    required String uid,
  });

  Future<Either<Failure, void>> sendMessage({
    required String chatId,
    required String currentUserId,
    required MessageModel message,
    required String userId2,
  });

  Stream<Either<Failure, List<MessageEntity>>> getMessages({
    required String chatId,
  });

  Future<Either<Failure, void>> updateLastMessage({
    required String currentUserId,
    required String receiverId,
    required String message,
    required DateTime timestamp,
  });
  Future<Map<String, dynamic>?> getLastMessage({
    required String chatId,
  });

  Future<List<MessageEntity>> getInitialMessages({
    required String chatId,
  });

  String getChatRoomId(String currentUserId, String receiverId);

  Future<void> updateUnreadMessagesCount({
    required String chatId,
    required String userId,
    bool increment = true,
  });

  Future<void> resetUnreadMessagesCount({
    required String chatId,
    required String userId,
  });

  Future<List<AuthUserEntites>> getCachedChatUsers(String uid);

  Future<int> getUnreadMessagesCount(
      {required String chatId, required String uid});
}
