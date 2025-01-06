class MessageEntity {
  final String id;
  final String content;
  final String senderId;
  final String receiverId;
  final DateTime timestamp;
  final bool isRead;
  final String? replyTo;
  final MessageType type;

  const MessageEntity({
    required this.id,
    required this.content,
    required this.senderId,
    required this.receiverId,
    required this.timestamp,
    this.isRead = false,
    this.replyTo,
    this.type = MessageType.text,
  });
}

enum MessageType { text, image, voice, file }
