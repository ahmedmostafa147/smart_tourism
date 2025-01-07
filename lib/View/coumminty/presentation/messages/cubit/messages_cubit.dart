import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_tourism/View/coumminty/domain/repo/comunity_repo.dart';
import 'package:smart_tourism/core/services/firebase_auth_service.dart';

import '../../../data/model/message_model.dart';
import '../../../domain/entities/message_entity.dart';

part 'messages_state.dart';

class MessagesCubit extends Cubit<MessagesState> {
  final CommunityRepository communityRepository;
  final FirebaseAuthService firebaseAuthService;
  late final String chatRoomId;
  late final String currentUserId;
  StreamSubscription? _messagesSubscription;
  List<MessageEntity> _pendingMessages = [];
  final ScrollController scrollController = ScrollController();
  MessagesCubit({
    required this.communityRepository,
    required String receiverId,
    required this.firebaseAuthService,
  }) : super(MessagesInitial()) {
    currentUserId = firebaseAuthService.getCurrentUser()!.uid;
    chatRoomId = communityRepository.getChatRoomId(currentUserId, receiverId);
    _loadInitialMessages();
    _subscribeToMessages();
  }

  Future<void> _loadInitialMessages() async {
    emit(MessagesLoading());
    try {
      final messages =
          await communityRepository.getInitialMessages(chatId: chatRoomId);
      emit(MessagesLoaded(messages));
    } catch (e) {
      emit(MessagesError("Failed to load initial messages: $e"));
    }
  }

  Future<void> loadMoreMessages() async {
    final currentState = state as MessagesLoaded;

    emit(MessagesLoadingMore());

    try {
      final moreMessages = await communityRepository.getInitialMessages(
        chatId: chatRoomId,
      );

      emit(MessagesLoaded([...currentState.messages, ...moreMessages]));
    } catch (e) {
      emit(MessagesError("Failed to load more messages: $e"));
    }
  }

  Future<void> markMessagesAsRead() async {
    await communityRepository.resetUnreadMessagesCount(
      chatId: chatRoomId,
      userId: currentUserId,
    );
  }

  void _subscribeToMessages() {
    _messagesSubscription?.cancel();
    _messagesSubscription =
        communityRepository.getMessages(chatId: chatRoomId).listen(
      (result) {
        if (!isClosed) {
          result.fold(
            (failure) => emit(MessagesError(failure.message)),
            (messages) => emit(MessagesLoaded(messages)),
          );
        }
      },
      onError: (error) {
        if (!isClosed) {
          emit(MessagesError("Failed to load messages: $error"));
        }
      },
    );
  }

  Future<void> loadMessages() async {
    emit(MessagesLoading());

    await markMessagesAsRead();

    try {
      _messagesSubscription =
          communityRepository.getMessages(chatId: chatRoomId).listen(
        (result) {
          if (!isClosed) {
            result.fold(
              (failure) => emit(MessagesError(failure.message)),
              (messages) => emit(MessagesLoaded(messages)),
            );
          }
        },
        onError: (error) {
          if (!isClosed) {
            emit(MessagesError("Failed to load messages: $error"));
          }
        },
      );
    } catch (e) {
      if (!isClosed) {
        emit(MessagesError("Failed to load messages: $e"));
      }
    }
  }

  Future<void> sendMessage({
    required String content,
    required String receiverId,
  }) async {
    if (isClosed) return;

    final now = DateTime.now();
    final message = MessageModel(
      id: now.millisecondsSinceEpoch.toString(),
      content: content,
      senderId: currentUserId,
      receiverId: receiverId,
      timestamp: now,
      status: MessageStatus.sending,
    );

    _pendingMessages.add(message);
    if (!isClosed) {
      emit(MessagesLoaded(
          [..._pendingMessages, ...(state as MessagesLoaded).messages]));
    }

    try {
      await communityRepository.sendMessage(
        chatId: chatRoomId,
        currentUserId: currentUserId,
        message: message,
        userId2: receiverId,
      );

      await communityRepository.updateLastMessage(
        currentUserId: currentUserId,
        receiverId: receiverId,
        message: message.content,
        timestamp: now,
      );

      await communityRepository.updateUnreadMessagesCount(
        chatId: chatRoomId,
        userId: receiverId,
        increment: true,
      );

      _pendingMessages.remove(message);
      if (!isClosed) {
        emit(MessagesLoaded(
            [..._pendingMessages, ...(state as MessagesLoaded).messages]));
      }
    } catch (e) {
      _pendingMessages.remove(message);
      message.status = MessageStatus.failed;
      if (!isClosed) {
        emit(MessagesLoaded(
            [..._pendingMessages, ...(state as MessagesLoaded).messages]));
      }
    }
  }

  @override
  Future<void> close() {
    _messagesSubscription?.cancel();
    scrollController.dispose();
    return super.close();
  }
}
