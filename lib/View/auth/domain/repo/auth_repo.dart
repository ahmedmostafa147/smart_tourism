import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entites/auth_user_entites.dart';

abstract class AuthRepo {
  Future<Either<Failure, AuthUserEntites>> registerWithEmailAndPassword(
      String email, String password, String name);

  Future<Either<Failure, AuthUserEntites>> loginWithEmailAndPassword(
    String email,
    String password,
  );

  Future<Either<Failure, AuthUserEntites>> loginWithGoogle();
  Future<Either<Failure, AuthUserEntites>> loginWithFacebook();

  Future<void> addUserData(
      {required AuthUserEntites user, required String path});

  Future<Either<Failure, void>> logout();

  Future<Either<Failure, AuthUserEntites>> getCurrentUser();
}
