class AuthUserEntites {
  final String email;
  final String uId;
  final String name;

  AuthUserEntites({
    required this.email,
    required this.uId,
    required this.name,
  });

  toMap() {
    return {
      'email': email,
      'uId': uId,
      'name': name,
    };
  }
}
