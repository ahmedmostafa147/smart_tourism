import 'package:flutter/material.dart';
import 'package:smart_tourism/View/coumminty/data/model/message_model.dart';
import 'package:smart_tourism/View/coumminty/domain/entities/message_entity.dart';
import '../../../../core/theme/app_colors.dart';

class ChatBubble extends StatelessWidget {
  final MessageEntity message;
  final bool isMe;

  const ChatBubble({
    Key? key,
    required this.message,
    required this.isMe,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final messageModel = message as MessageModel;

    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isMe
              ? AppColors.chatBubbleSentDark
              : AppColors.chatBubbleReceivedLight,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              message.content,
              style: TextStyle(
                color: isMe ? Colors.white : Colors.black,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (messageModel.status == MessageStatus.sending)
                  const Icon(Icons.access_time, size: 12, color: Colors.white),
                if (messageModel.status == MessageStatus.sent)
                  const Icon(Icons.done, size: 12, color: AppColors.white),
                if (messageModel.status == MessageStatus.delivered)
                  const Icon(Icons.done_all, size: 12, color: AppColors.white),
                if (messageModel.status == MessageStatus.read)
                  const Icon(Icons.done_all, size: 12, color: Colors.blue),
                if (messageModel.status == MessageStatus.failed)
                  const Icon(Icons.error, size: 12, color: Colors.red),
              ],
            ),
          ],
        ),
      ),
    );
  }
}