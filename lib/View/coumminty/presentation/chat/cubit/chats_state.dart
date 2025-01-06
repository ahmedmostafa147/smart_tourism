part of 'chats_cubit.dart';

@immutable
abstract class ChatState {}

class ChatInitial extends ChatState {}

//////////////////////////// حالات تحميل المستخدم////////////////////////
class UserLoading extends ChatState {}

class UserLoaded extends ChatState {
  final  AuthUserEntites user;
  UserLoaded(this.user);
}

class UserError extends ChatState {
  final String errorMessage;
  UserError(this.errorMessage);
}

//////////////////////// حالات تحميل المستخدمين////////////////////////
class UsersLoading extends ChatState {}

class UsersLoaded extends ChatState {
  final List<AuthUserEntites> users;
  UsersLoaded(this.users);
}

class UsersError extends ChatState {
  final String errorMessage;
  UsersError(this.errorMessage);
}

/////////////////////////// حالات تحميل المستخدمين////////////////////////
class LoadingChatUsers extends ChatState {}

class ChatUsersLoaded extends ChatState {
  final List<AuthUserEntites> users;
  ChatUsersLoaded(this.users);
}

class ChatUsersError extends ChatState {
  final String errorMessage;
  ChatUsersError(this.errorMessage);
}
