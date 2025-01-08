import 'dart:developer';
import 'package:dartz/dartz.dart';
import 'package:smart_tourism/View/auth/data/model/auth_user_model.dart';
import 'package:smart_tourism/View/auth/domain/entites/auth_user_entites.dart';
import 'package:smart_tourism/View/coumminty/data/model/message_model.dart';
import 'package:smart_tourism/View/coumminty/domain/entities/message_entity.dart';
import 'package:smart_tourism/View/coumminty/domain/repo/comunity_repo.dart';
import 'package:smart_tourism/core/backend/endpoints.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/services/database_service.dart';

class ComunityRepoImpl extends CommunityRepository {
  final DatabaseService _databaseService;

  ComunityRepoImpl(this._databaseService);

  @override
  String getChatRoomId(String currentUserId, String receiverId) {
    if (currentUserId.hashCode > receiverId.hashCode) {
      return "${currentUserId}_$receiverId";
    } else {
      return "${receiverId}_$currentUserId";
    }
  }

  @override
  Future<Either<Failure, AuthUserEntites>> loadUser({
    required String uid,
  }) async {
    try {
      final user = await _databaseService.loadUser(
        path: EndPoints.users,
        uid: uid,
      );

      return right(user);
    } on CustomException catch (e) {
      log("Error in loadUser: $e");
      return left(ServerFailure("An error occurred while loading user."));
    }
  }

  @override
  Future<Either<Failure, List<AuthUserEntites>>> loadUsersWithoutChat({
    required String currentUserId,
  }) async {
    try {
      final result = await _databaseService.loadUsersWithoutChat(
        path: EndPoints.users,
        currentUserId: currentUserId,
      );

      return right(result);
    } catch (e, stackTrace) {
      log("Error in loadUsersWithoutChat: $e", stackTrace: stackTrace);
      return left(ServerFailure("Failed to load users without chat: $e"));
    }
  }

  @override
  Stream<Either<Failure, List<AuthUserEntites>>> streamChatUsers({
    required String uid,
  }) async* {
    try {
      final usersStream = _databaseService.streamChatUsers(
        uid: uid,
        chatPath: EndPoints.chats,
        userPath: EndPoints.users,
      );

      yield* usersStream.map(
        (users) => Right(users),
      );
    } catch (e, stackTrace) {
      log("Error in streamChatUsers: $e", stackTrace: stackTrace);

      yield Left(
        ServerFailure("Error in streaming chat users. Details: $e"),
      );
    }
  }

  @override
  Future<Either<Failure, void>> sendMessage({
    required String chatId,
    required String currentUserId,
    required MessageModel message,
    required String userId2,
  }) async {
    try {
      await _databaseService.createChatIfNotExists(
        chatId: chatId,
        chatPath: EndPoints.chats,
        participants: [currentUserId, userId2],
      );
      await _databaseService.sendMessage(
        chatId: chatId,
        message: message,
        chatPath: EndPoints.chats,
        messagePath: EndPoints.messages,
      );

      return right(null);
    } catch (e, stackTrace) {
      log("Error in sendMessage: $e", stackTrace: stackTrace);
      return left(
          ServerFailure("An error occurred while sending the message."));
    }
  }

  @override
  Stream<Either<Failure, List<MessageEntity>>> getMessages({
    required String chatId,
  }) async* {
    try {
      final messagesStream = _databaseService.streamMessages(
        chatId: chatId,
        chatPath: EndPoints.chats,
        messagePath: EndPoints.messages,
      );

      yield* messagesStream.map(
        (messages) => Right(messages),
      );
    } catch (e, stackTrace) {
      log("Error in getMessages: $e", stackTrace: stackTrace);
      yield Left(ServerFailure("An error occurred while fetching messages."));
    }
  }

  @override
  Future<Either<Failure, void>> updateLastMessage({
    required String currentUserId,
    required String receiverId,
    required String message,
    required DateTime timestamp,
  }) async {
    try {
      await _databaseService.updateLastMessage(
        chatId: getChatRoomId(currentUserId, receiverId),
        currentUserId: currentUserId,
        receiverId: receiverId,
        chatPath: EndPoints.chats,
        message: message,
        timestamp: timestamp,
      );

      return right(null);
    } catch (e, stackTrace) {
      log("Error in updateLastMessage: $e", stackTrace: stackTrace);
      return left(
          ServerFailure("An error occurred while updating last message."));
    }
  }

  @override
  Future<Map<String, dynamic>?> getLastMessage({
    required String chatId,
  }) async {
    return await _databaseService.getLastMessage(
      chatId: chatId,
      chatPath: EndPoints.chats,
    );
  }

  @override
  Future<List<MessageEntity>> getInitialMessages({
    required String chatId,
  }) async {
    try {
      final messages = await _databaseService.getInitialMessages(
        chatId: chatId,
        chatPath: EndPoints.chats,
        messagePath: EndPoints.messages,
      );
      return messages;
    } catch (e) {
      throw Exception("Failed to load initial messages: $e");
    }
  }

  @override
  Future<void> updateUnreadMessagesCount({
    required String chatId,
    required String userId,
    bool increment = true,
  }) async {
    await _databaseService.updateUnreadMessagesCount(
      chatId: chatId,
      userId: userId,
      chatPath: EndPoints.chats,
      increment: increment,
    );
  }

  @override
  Future<void> resetUnreadMessagesCount({
    required String chatId,
    required String userId,
  }) async {
    await _databaseService.resetUnreadMessagesCount(
      chatId: chatId,
      userId: userId,
      chatPath: EndPoints.chats,
    );
  }

  @override
  Future<int> getUnreadMessagesCount({
    required String chatId,
    required String uid,
  }) async {
    return await _databaseService.getUnreadMessagesCount(
      chatId: chatId,
      uid: uid,
      chatPath: EndPoints.chats,
    );
  }

  @override
  Future<List<AuthUserEntites>> getCachedChatUsers(String uid) async {
    try {
      final snapshot = await _databaseService.getCachedChatUsers(uid);
      return snapshot.map((doc) => AuthUserModel.fromJson(doc.data())).toList();
    } catch (e) {
      log("Error loading cached chat users: $e");
      return [];
    }
  }
}
