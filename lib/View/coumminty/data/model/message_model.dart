import '../../domain/entities/message_entity.dart';

enum MessageStatus { sending, sent, delivered, read, failed, deleted, edited }

class MessageModel extends MessageEntity {
  MessageStatus status;

  MessageModel({
    required String id,
    required String content,
    required String senderId,
    required String receiverId,
    required DateTime timestamp,
    this.status = MessageStatus.sending,
    bool isRead = false,
    MessageType type = MessageType.text,
    int unreadCount = 0,
  }) : super(
          id: id,
          content: content,
          senderId: senderId,
          receiverId: receiverId,
          timestamp: timestamp,
          isRead: isRead,
          type: type,
          unreadCount: unreadCount,
        );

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
      type: MessageType.values.firstWhere(
        (e) => e.toString() == json['type'],
        orElse: () => MessageType.text,
      ),
      unreadCount: json['unreadCount'] ?? 0,
      status: MessageStatus.values.firstWhere(
        (e) => e.toString() == json['status'],
        orElse: () => MessageStatus.sent,
      ),
    );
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
      type: MessageType.values.firstWhere(
        (e) => e.toString() == map['type'],
        orElse: () => MessageType.text,
      ),
      unreadCount: map['unreadCount'] ?? 0,
      status: MessageStatus.values.firstWhere(
        (e) => e.toString() == map['status'],
        orElse: () => MessageStatus.sent,
      ),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'content': content,
      'senderId': senderId,
      'receiverId': receiverId,
      'timestamp': timestamp.millisecondsSinceEpoch,
      'isRead': isRead,
      'type': type.toString(),
      'unreadCount': unreadCount,
      'status': status.toString(),
    };
  }
}
