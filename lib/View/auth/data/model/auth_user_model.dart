import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/entites/auth_user_entites.dart';

class AuthUserModel extends AuthUserEntites {
  AuthUserModel({
    required super.email,
    required super.uId,
    required super.name,
  });

  factory AuthUserModel.fromFirebaseUser(User user) {
    return AuthUserModel(
      email: user.email ?? "",
      uId: user.uid,
      name: user.displayName ?? "",
    );
  }
}
