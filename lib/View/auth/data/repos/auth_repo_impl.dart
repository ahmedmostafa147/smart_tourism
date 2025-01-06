import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../../core/backend/endpoints.dart';
import '../../../../core/services/database_service.dart';
import '../../domain/entites/auth_user_entites.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/services/firebase_auth_service.dart';
import '../../domain/repo/auth_repo.dart';
import '../model/auth_user_model.dart';

class AuthRepoImpl extends AuthRepo {
  final FirebaseAuthService firebaseAuthService;
  final DatabaseService databaseService;

  AuthRepoImpl(
      {required this.firebaseAuthService, required this.databaseService});

  @override
  Future<Either<Failure, AuthUserEntites>> registerWithEmailAndPassword(
    String email,
    String password,
    String name,
  ) async {
    User? user;
    try {
      user = await firebaseAuthService.registerWithEmailAndPassword(
        email: email,
        password: password,
        name: name,
      );
      var userEntity = AuthUserEntites(
        email: email,
        name: name,
        uId: user.uid,
      );
      await addUserData(user: userEntity, path: EndPoints.users);
      return right(userEntity);
    } on CustomException catch (e) {
      if (user != null) {
        await firebaseAuthService.deleteUser();
      }
      return left(ServerFailure(e.message));
    } catch (e) {
      if (user != null) {
        await firebaseAuthService.deleteUser();
      }
      log("AuthRepoImpl.registerWithEmailAndPassword: ${e.toString()}");
      return left(ServerFailure(
          "An error occurred while processing the request. Please try again later."));
    }
  }

  @override
  Future<void> addUserData(
      {required AuthUserEntites user, required String path}) async {
    try {
      final currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser != null) {
        await FirebaseFirestore.instance
            .collection(path)
            .doc(currentUser.uid)
            .set(user.toMap());
      } else {
        throw CustomException(message: "User is not logged in.");
      }
    } on FirebaseException catch (e) {
      log("AuthRepoImpl.addUserData: ${e.toString()}");
      throw ServerFailure(e.message ?? "An error occurred");
    } catch (e) {
      log("AuthRepoImpl.addUserData: ${e.toString()}");
      throw ServerFailure(
          "An error occurred while processing the request. Please try again later.");
    }
  }

  @override
  Future<Either<Failure, AuthUserEntites>> loginWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      var user = await firebaseAuthService.loginWithEmailAndPassword(
        email: email,
        password: password,
      );
      return right(AuthUserModel.fromFirebaseUser(user));
    } on CustomException catch (e) {
      return left(ServerFailure(e.message));
    } catch (e) {
      log("AuthRepoImpl.loginWithEmailAndPassword: ${e.toString()}");

      return left(ServerFailure(
          "An error occurred while processing the request. please try again later."));
    }
  }

  @override
  Future<Either<Failure, AuthUserEntites>> loginWithGoogle() async {
    try {
      var user = await firebaseAuthService.loginWithGoogle();
      return right(AuthUserModel.fromFirebaseUser(user));
    } on CustomException catch (e) {
      return left(ServerFailure(e.message));
    } catch (e) {
      log("AuthRepoImpl.loginWithGoogle: ${e.toString()}");
      return left(ServerFailure(
          "An error occurred while processing the request. please try again later."));
    }
  }

  @override
  Future<Either<Failure, AuthUserEntites>> loginWithFacebook() async {
    try {
      var user = await firebaseAuthService.loginWithFacebook();
      return right(AuthUserModel.fromFirebaseUser(user));
    } on CustomException catch (e) {
      log("AuthRepoImpl.addUserData: ${e.message}");
      throw ServerFailure(e.message);
    } catch (e) {
      log("AuthRepoImpl.addUserData: ${e.toString()}");
      return left(ServerFailure(
          "An error occurred while processing the request. please try again later."));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await firebaseAuthService.logout();

      return right(null);
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, AuthUserEntites>> getCurrentUser() async {
    try {
      var user = await firebaseAuthService.getCurrentUser();
      return right(AuthUserModel.fromFirebaseUser(user!));
    } on CustomException catch (e) {
      return left(ServerFailure(e.message));
    } catch (e) {
      log("AuthRepoImpl.getCurrentUser: ${e.toString()}");
      return left(ServerFailure(
          "An error occurred while processing the request. please try again later."));
    }
  }
}
