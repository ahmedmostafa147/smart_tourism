import 'package:smart_tourism/View/coumminty/data/model/message_model.dart';
import 'package:smart_tourism/View/coumminty/domain/entities/message_entity.dart';

class ChatModel {
  final String chatId;
  final MessageEntity? lastMessage;
  final int unreadMessagesCount; // إضافة الحقل

  ChatModel({
    required this.chatId,
    this.lastMessage,
    this.unreadMessagesCount = 0, // قيمة افتراضية
  });

  factory ChatModel.fromMap(Map<String, dynamic> map) {
    return ChatModel(
      chatId: map['chatId'] ?? '',
      lastMessage: map['lastMessage'] != null
          ? MessageModel.fromMap(map['lastMessage'])
          : null,
      unreadMessagesCount: map['unreadMessagesCount'] ?? 0, // إضافة الحقل
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'chatId': chatId,
      'lastMessage':
          lastMessage != null ? (lastMessage as MessageModel).toMap() : null,
      'unreadMessagesCount': unreadMessagesCount, // إضافة الحقل
    };
  }
}
