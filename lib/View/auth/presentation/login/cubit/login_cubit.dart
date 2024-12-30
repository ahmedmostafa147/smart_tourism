import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../domain/entites/auth_user_entites.dart';
import '../../../domain/repo/auth_repo.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final AuthRepo authRepo;
  LoginCubit(this.authRepo) : super(LoginInitial());

  Future<void> loginWithEmailAndPassword(
    String email,
    String password,
  ) async {
    emit(LoginLoading());
    final result = await authRepo.loginWithEmailAndPassword(
      email,
      password,
    );
    result.fold(
      (failure) => emit(LoginFailure(message: failure.message)),
      (user) => emit(LoginSuccess(authUserEntites: user)),
    );
  }

  Future<void> loginWithGoogle() async {
    emit(LoginLoading());
    final result = await authRepo.loginWithGoogle();
    result.fold(
      (failure) => emit(LoginFailure(message: failure.message)),
      (user) => emit(LoginSuccess(authUserEntites: user)),
    );
  }

  Future<void> loginWithFacebook() async {
    emit(LoginLoading());
    final result = await authRepo.loginWithFacebook();
    result.fold(
      (failure) => emit(LoginFailure(message: failure.message)),
      (user) => emit(LoginSuccess(authUserEntites: user)),
    );
  }

  Future<void> logout() async {
    emit(LoginLoading());
    final result = await authRepo.logout();
    result.fold(
      (failure) => emit(LoginFailure(message: failure.message)),
      (_) => emit(LoginInitial()),
    );
  }
}
