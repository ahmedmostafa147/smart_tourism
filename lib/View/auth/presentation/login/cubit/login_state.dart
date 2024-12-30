part of 'login_cubit.dart';

@immutable
abstract class LoginState {}

class LoginInitial extends LoginState {}

class LoginLoading extends LoginState {}

class LoginSuccess extends LoginState {
  final AuthUserEntites authUserEntites;
  LoginSuccess({required this.authUserEntites});
}

class LoginFailure extends LoginState {
  final String message;

  LoginFailure({required this.message});
}
