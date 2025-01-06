class ChatModel {
  final String chatId;
  final String user1Id;
  final String user2Id;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final Map<String, dynamic>? lastMessage;

  ChatModel({
    required this.chatId,
    required this.user1Id,
    required this.user2Id,
    required this.createdAt,
    this.updatedAt,
    this.lastMessage,
  });

  factory ChatModel.fromMap(Map<String, dynamic> map) {
    return ChatModel(
      chatId: map['chatId'],
      user1Id: map['user1Id'],
      user2Id: map['user2Id'],
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt']),
      updatedAt: map['updatedAt'] != null
          ? DateTime.fromMillisecondsSinceEpoch(map['updatedAt'])
          : null,
      lastMessage: map['lastMessage'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'chatId': chatId,
      'user1Id': user1Id,
      'user2Id': user2Id,
      'createdAt': createdAt.millisecondsSinceEpoch,
      'updatedAt': updatedAt?.millisecondsSinceEpoch,
      'lastMessage': lastMessage,
    };
  }
}
