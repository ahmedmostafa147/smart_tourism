import 'dart:developer';
import 'package:firebase_auth/firebase_auth.dart';
import '../error/exceptions.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';

class FirebaseAuthService {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  FirebaseAuthService(Object object);

  Future<void> deleteUser() async {
    try {
      final user = _firebaseAuth.currentUser;
      if (user != null) {
        await user.delete();
      }
    } catch (e) {
      log("FirebaseAuthService.deleteUser: ${e.toString()}");
      throw CustomException(
          message: "Failed to delete user. Please try again.");
    }
  }

  User? getCurrentUser() {
    return _firebaseAuth.currentUser;
  }

  Future<User> registerWithEmailAndPassword({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      final credential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      await credential.user!.updateDisplayName(name);
      await credential.user!.reload();

      return _firebaseAuth.currentUser!;
    } on FirebaseAuthException catch (e) {
      log("FirebaseAuthService.registerWithEmailAndPassword: ${e.toString()} and ${e.code}");
      throw _handleFirebaseAuthException(e);
    } catch (e) {
      log("FirebaseAuthService.registerWithEmailAndPassword: ${e.toString()}");
      throw CustomException(
          message: "An error occurred. Please try again later.");
    }
  }

  Future<User> loginWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      return credential.user!;
    } on FirebaseAuthException catch (e) {
      log("FirebaseAuthService.loginWithEmailAndPassword: ${e.toString()} and ${e.code}");
      throw _handleFirebaseAuthException(e);
    } catch (e) {
      log("FirebaseAuthService.loginWithEmailAndPassword: ${e.toString()}");
      throw CustomException(
          message: "An error occurred. Please try again later.");
    }
  }

  Future<User> loginWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
      final GoogleSignInAuthentication? googleAuth =
          await googleUser?.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth?.accessToken,
        idToken: googleAuth?.idToken,
      );

      return (await _firebaseAuth.signInWithCredential(credential)).user!;
    } on FirebaseAuthException catch (e) {
      log("FirebaseAuthService.loginWithGoogle: ${e.toString()} and ${e.code}");
      throw _handleFirebaseAuthException(e);
    } catch (e) {
      log("FirebaseAuthService.loginWithGoogle: ${e.toString()}");
      throw CustomException(
          message: "An error occurred. Please try again later.");
    }
  }

  Future<User> loginWithFacebook() async {
    try {
      final LoginResult result = await FacebookAuth.instance.login();
      final OAuthCredential facebookAuthCredential =
          FacebookAuthProvider.credential(result.accessToken!.token);
      return (await _firebaseAuth.signInWithCredential(facebookAuthCredential))
          .user!;
    } on FirebaseAuthException catch (e) {
      log("FirebaseAuthService.loginWithFacebook: ${e.toString()} and ${e.code}");
      throw _handleFirebaseAuthException(e);
    } catch (e) {
      log("FirebaseAuthService.loginWithFacebook: ${e.toString()}");
      throw CustomException(
          message: "An error occurred. Please try again later.");
    }
  }

  Future logout() async {
    await _firebaseAuth.signOut();
  }

  CustomException _handleFirebaseAuthException(FirebaseAuthException e) {
    switch (e.code) {
      case 'weak-password':
        return CustomException(message: "The password provided is too weak.");
      case 'email-already-in-use':
        return CustomException(
            message: "The account already exists for that email.");
      case 'invalid-email':
        return CustomException(
            message: "The email address is badly formatted.");
      case 'network-request-failed':
        return CustomException(
            message: "Check your internet connection and try again.");
      case 'user-not-found':
        return CustomException(message: "No user found for that email.");
      case 'wrong-password':
        return CustomException(
            message: "Wrong password provided for that user.");
      default:
        return CustomException(
            message: "An error occurred. Please try again later.");
    }
  }
}
