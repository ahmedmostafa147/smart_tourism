import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/entites/auth_user_entites.dart';

class AuthUserModel extends AuthUserEntites {
  AuthUserModel({
    required super.email,
    required super.uId,
    required super.name,
    required super.imageUrl,
    required super.phoneNumber,
    super.lastMessage,
    super.unreadCounter,
  });

  factory AuthUserModel.fromFirebaseUser(User user) {
    return AuthUserModel(
      email: user.email ?? "",
      uId: user.uid,
      name: user.displayName ?? "",
      imageUrl: user.photoURL,
      phoneNumber: user.phoneNumber,
    );
  }

  factory AuthUserModel.fromJson(Map<String, dynamic> json) {
    return AuthUserModel(
      email: json['email'],
      uId: json['uId'],
      name: json['name'],
      imageUrl: json['imageUrl'],
      phoneNumber: json['phoneNumber'],
    );
  }

  factory AuthUserModel.fromMap(Map<String, dynamic> map) {
    return AuthUserModel(
      email: map['email'],
      uId: map['uId'],
      name: map['name'],
      imageUrl: map['imageUrl'],
      phoneNumber: map['phoneNumber'],
    );
  }

  factory AuthUserModel.toJson(Map<String, dynamic> json) {
    return AuthUserModel(
      email: json['email'],
      uId: json['uId'],
      name: json['name'],
      imageUrl: json['imageUrl'],
      phoneNumber: json['phoneNumber'],
    );
  }
}
