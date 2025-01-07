class MessageEntity {
  final String id;
  final String content;
  final String senderId;
  final String receiverId;
  final DateTime timestamp;
  final bool isRead;
  final MessageType type;
  final int unreadCount;

  const MessageEntity(
      {required this.id,
      required this.content,
      required this.senderId,
      required this.receiverId,
      required this.timestamp,
      required this.isRead,
      required this.type,
      required this.unreadCount});
}

enum MessageType { text, image, voice, file }
