class AuthUserEntites {
  final String email;
  final String uId;
  final String name;
  final String? imageUrl;
  final String? phoneNumber;
  final Map<String, dynamic>? lastMessage;
  final int? unreadCounter;

  AuthUserEntites({
    required this.email,
    required this.uId,
    required this.name,
    this.imageUrl,
    this.phoneNumber,
    this.lastMessage,
    this.unreadCounter,
  });

  toMap() {
    return {
      'email': email,
      'uId': uId,
      'name': name,
      'imageUrl': imageUrl,
      'phoneNumber': phoneNumber,
    };
  }
   AuthUserEntites copyWith({
    String? email,
    String? uId,
    String? name,
    String? imageUrl,
    String? phoneNumber,
    Map<String, dynamic>? lastMessage,
    int? unreadCounter,
  }) {
    return AuthUserEntites(
      email: email ?? this.email,
      uId: uId ?? this.uId,
      name: name ?? this.name,
      imageUrl: imageUrl ?? this.imageUrl,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      lastMessage: lastMessage ?? this.lastMessage,
      unreadCounter: unreadCounter ?? this.unreadCounter,
    );
  }
}
