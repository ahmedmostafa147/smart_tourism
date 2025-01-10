import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../error/exceptions.dart';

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
      if (e.code == 'weak-password') {
        throw CustomException(message: "The password provided is too weak.");
      } else if (e.code == 'email-already-in-use') {
        throw CustomException(
            message: "The account already exists for that email.");
      } else if (e.code == 'invalid-email') {
        throw CustomException(message: "The email address is not valid.");
      } else if (e.code == 'operation-not-allowed') {
        throw CustomException(
            message: "Email & Password accounts are not enabled.");
      } else
        throw CustomException(
            message: "An error occurred. Please try again later.");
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
      if (e.code == 'wrong-password' ||
          e.code == 'user-not-found' ||
          e.code == 'invalid-credential') {
        throw CustomException(
          message:
              "Wrong Password provided or Email not correct. Please try again.",
        );
      } else if (e.code == 'network-request-failed') {
        throw CustomException(
          message: "Network error occurred. Please try again later.",
        );
      } else {
        throw CustomException(
          message: "An error occurred. Please try again later.",
        );
      }
    } catch (e) {
      log("FirebaseAuthService.loginWithEmailAndPassword: ${e.toString()}");
      throw CustomException(
        message: "An error occurred. Please try again later.",
      );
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
      throw CustomException(
          message: "An error occurred. Please try again later.");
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

      if (e.code == 'account-exists-with-different-credential') {
        throw CustomException(
            message:
                "An account already exists with the same email address but different sign-in credentials. Try signing in with a different provider.");
      }
      throw CustomException(
          message: "An error occurred. Please try again later.");
    } catch (e) {
      log("FirebaseAuthService.loginWithFacebook: ${e.toString()}");
      throw CustomException(
          message: "An error occurred. Please try again later.");
    }
  }

  Future<void> logout() async {
    try {
      await _firebaseAuth.signOut();
      await GoogleSignIn().signOut();
      await FacebookAuth.instance.logOut();
    } catch (e) {
      log("FirebaseAuthService.logout: ${e.toString()}");
      throw CustomException(message: "Failed to logout. Please try again.");
    }
  }

  Future<void> updateEmail(String newEmail) async {
    try {
      await _firebaseAuth.currentUser!.updateEmail(newEmail);
    } on FirebaseAuthException catch (e) {
      log("FirebaseAuthService.updateEmail: ${e.toString()} and ${e.code}");
      throw CustomException(
          message: "Failed to update email. Please try again.");
    } catch (e) {
      log("FirebaseAuthService.updateEmail: ${e.toString()}");
      throw CustomException(
          message: "An error occurred. Please try again later.");
    }
  }

  Future<void> updatePassword(String newPassword) async {
    try {
      await _firebaseAuth.currentUser!.updatePassword(newPassword);
    } on FirebaseAuthException catch (e) {
      log("FirebaseAuthService.updatePassword: ${e.toString()} and ${e.code}");
      throw CustomException(
          message: "Failed to update password. Please try again.");
    } catch (e) {
      log("FirebaseAuthService.updatePassword: ${e.toString()}");
      throw CustomException(
          message: "An error occurred. Please try again later.");
    }
  }

  Future<void> updateDisplayName(String newName) async {
    try {
      await _firebaseAuth.currentUser!.updateDisplayName(newName);
    } on FirebaseAuthException catch (e) {
      log("FirebaseAuthService.updateDisplayName: ${e.toString()} and ${e.code}");
      throw CustomException(
          message: "Failed to update display name. Please try again.");
    } catch (e) {
      log("FirebaseAuthService.updateDisplayName: ${e.toString()}");
      throw CustomException(
          message: "An error occurred. Please try again later.");
    }
  }

  Future<void> resetPassword(String email) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      log("FirebaseAuthService.resetPassword: ${e.toString()} and ${e.code}");
      throw CustomException(
          message: "Failed to send reset email. Please try again.");
    } catch (e) {
      log("FirebaseAuthService.resetPassword: ${e.toString()}");
      throw CustomException(
          message: "An error occurred. Please try again later.");
    }
  }

  Future<User> signInAnonymously() async {
    try {
      final credential = await _firebaseAuth.signInAnonymously();
      return credential.user!;
    } on FirebaseAuthException catch (e) {
      log("FirebaseAuthService.signInAnonymously: ${e.toString()} and ${e.code}");
      throw CustomException(
          message: "Failed to sign in anonymously. Please try again.");
    } catch (e) {
      log("FirebaseAuthService.signInAnonymously: ${e.toString()}");
      throw CustomException(
          message: "An error occurred. Please try again later.");
    }
  }
}
