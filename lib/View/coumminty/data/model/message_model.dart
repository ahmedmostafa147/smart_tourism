import '../../domain/entities/message_entity.dart';

enum MessageStatus { sending, sent, failed }

class MessageModel extends MessageEntity {
  MessageModel({
    required String id,
    required String content,
    required String senderId,
    required String receiverId,
    required DateTime timestamp,
    this.status = MessageStatus.sent,
    bool isRead = false,
    String? replyTo,
    MessageType type = MessageType.text,
  }) : super(
          id: id,
          content: content,
          senderId: senderId,
          receiverId: receiverId,
          timestamp: timestamp,
          isRead: isRead,
          replyTo: replyTo,
          type: type,
        );
  late final MessageStatus status;

  factory MessageModel.fromJson(Map<String, dynamic> json) {
    return MessageModel(
      id: json['id'] ?? '',
      content: json['content'] ?? '',
      senderId: json['senderId'] ?? '',
      receiverId: json['receiverId'] ?? '',
      timestamp: json['timestamp'] != null
          ? DateTime.fromMillisecondsSinceEpoch(json['timestamp'])
          : DateTime.now(),
      isRead: json['isRead'] ?? false,
      replyTo: json['replyTo'],
      type: MessageType.values.firstWhere(
        (e) => e.toString() == json['type'],
        orElse: () => MessageType.text,
      ),
    );
  }

  // تحسين التحويل إلى JSON
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'content': content,
      'senderId': senderId,
      'receiverId': receiverId,
      'timestamp': timestamp.millisecondsSinceEpoch,
      'isRead': isRead,
      'replyTo': replyTo,
      'type': type.toString(),
    };
  }

  factory MessageModel.fromMap(Map<String, dynamic> map) {
    return MessageModel(
      id: map['id'] ?? '',
      content: map['content'] ?? '',
      senderId: map['senderId'] ?? '',
      receiverId: map['receiverId'] ?? '',
      timestamp: map['timestamp'] != null
          ? DateTime.fromMillisecondsSinceEpoch(map['timestamp'])
          : DateTime.now(),
      isRead: map['isRead'] ?? false,
      replyTo: map['replyTo'],
      type: MessageType.values.firstWhere(
        (e) => e.toString() == map['type'],
        orElse: () => MessageType.text,
      ),
    );
  }
}
