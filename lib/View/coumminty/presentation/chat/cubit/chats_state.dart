part of 'chats_cubit.dart';

@immutable
abstract class ChatsState {}

class ChatsInitial extends ChatsState {}

class ChatsLoading extends ChatsState {}

class ChatsSuccess extends ChatsState {}

class ChatsFailure extends ChatsState {
  final String message;

  ChatsFailure(this.message);
}
