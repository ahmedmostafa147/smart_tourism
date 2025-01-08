import 'dart:async';
import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_tourism/View/auth/domain/entites/auth_user_entites.dart';
import 'package:smart_tourism/View/coumminty/domain/repo/comunity_repo.dart';
import 'package:smart_tourism/core/services/firebase_auth_service.dart';
import 'package:meta/meta.dart';
part 'chats_state.dart';

class ChatCubit extends Cubit<ChatState> {
  final CommunityRepository communityRepository;
  final FirebaseAuthService firebaseAuthService;
  late final String currentUserId;
  StreamSubscription? _usersStreamSubscription;
  List<AuthUserEntites> cachedChatUsers = [];
  ChatCubit(
    this.communityRepository,
    this.firebaseAuthService,
  ) : super(ChatInitial()) {
    currentUserId = firebaseAuthService.getCurrentUser()!.uid;
    _loadCachedData();
    _subscribeToChatUsers();
  }
  void _loadCachedData() async {
    try {
      final cachedUsers =
          await communityRepository.getCachedChatUsers(currentUserId);
      if (cachedUsers.isNotEmpty) {
        cachedChatUsers = cachedUsers;
        emit(ChatUsersLoaded(cachedUsers));
      }
    } catch (e) {
      log("Error loading cached data: $e");
    }
  }

  void _subscribeToChatUsers() {
    _usersStreamSubscription?.cancel();
    _usersStreamSubscription =
        communityRepository.streamChatUsers(uid: currentUserId).listen(
      (result) {
        if (!isClosed) {
          result.fold(
            (failure) => emit(ChatUsersError(failure.message)),
            (users) async {
              final usersWithLastMessage = await Future.wait(
                users.map((user) async {
                  final chatId = communityRepository.getChatRoomId(
                      currentUserId, user.uId);

                  final lastMessage =
                      await communityRepository.getLastMessage(chatId: chatId);

                  final unreadCount =
                      await communityRepository.getUnreadMessagesCount(
                    chatId: chatId,
                    uid: currentUserId,
                  );

                  return user.copyWith(
                    lastMessage: lastMessage,
                    unreadCounter: unreadCount,
                  );
                }).toList(),
              );

              cachedChatUsers =
                  usersWithLastMessage; // تحديث البيانات المخزنة مؤقتًا
              emit(ChatUsersLoaded(usersWithLastMessage));
            },
          );
        }
      },
      onError: (error) {
        if (!isClosed) {
          emit(ChatUsersError("Failed to load chat users: $error"));
        }
      },
    );
  }

  Future<void> loadUser() async {
    emit(UserLoading());

    final user = await communityRepository.loadUser(uid: currentUserId);
    user.fold(
      (failure) => emit(UserError(failure.message)),
      (user) => emit(UserLoaded(user)),
    );
  }

  Future loadUsersWithoutChat() async {
    emit(UsersLoading());

    final users = await communityRepository.loadUsersWithoutChat(
      currentUserId: currentUserId,
    );
    users.fold(
      (failure) {
        log("Failure in Cubit: ${failure.message}");
        emit(UsersError(failure.message));
      },
      (users) => emit(UsersLoaded(users)),
    );
  }

  Future<void> streamChatUsers() async {
    emit(LoadingChatUsers());

    try {
      final currentUserId = firebaseAuthService.getCurrentUser()!.uid;

      final usersStream =
          communityRepository.streamChatUsers(uid: currentUserId);

      await for (final usersEither in usersStream) {
        if (isClosed) return; // تأكد من أن الـ Cubit لم يتم إغلاقه

        usersEither.fold(
          (failure) {
            if (!isClosed) {
              emit(ChatUsersError(failure.message));
            }
          },
          (users) async {
            if (isClosed) return; // تأكد من أن الـ Cubit لم يتم إغلاقه

            final usersWithLastMessage = await Future.wait(
              users.map((user) async {
                final chatId =
                    communityRepository.getChatRoomId(currentUserId, user.uId);

                final lastMessage =
                    await communityRepository.getLastMessage(chatId: chatId);

                final unreadCount =
                    await communityRepository.getUnreadMessagesCount(
                  chatId: chatId,
                  uid: currentUserId,
                );

                return user.copyWith(
                  lastMessage: lastMessage,
                  unreadCounter: unreadCount,
                );
              }).toList(),
            );

            if (!isClosed) {
              emit(ChatUsersLoaded(usersWithLastMessage));
            }
          },
        );
      }
    } catch (e) {
      if (!isClosed) {
        emit(ChatUsersError("Failed to load chat users: $e"));
      }
    }
  }

  @override
  Future<void> close() {
    _usersStreamSubscription?.cancel();
    return super.close();
  }
}
