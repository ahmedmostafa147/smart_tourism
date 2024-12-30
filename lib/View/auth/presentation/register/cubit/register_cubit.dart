import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../domain/entites/auth_user_entites.dart';
import '../../../domain/repo/auth_repo.dart';

part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit(this.authRepo) : super(RegisterInitial());
  final AuthRepo authRepo;
  Future<void> registerWithEmailAndPassword(
    String email,
    String password,
    String name,
  ) async {
    emit(RegisterLoading());
    final result = await authRepo.registerWithEmailAndPassword(
      email,
      password,
      name,
    );
    result.fold(
      (failure) => emit(RegisterFailure(message: failure.message)),
      (user) => emit(RegisterSuccess(authUserEntites: user)),
    );
  }
}
