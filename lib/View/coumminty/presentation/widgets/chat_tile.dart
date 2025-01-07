import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smart_tourism/View/auth/domain/entites/auth_user_entites.dart';
import '../../../../core/utils/constants/functions.dart';
import '../../data/model/message_model.dart';

class ChatTile extends StatelessWidget {
  const ChatTile({
    super.key,
    this.onTap,
    required this.user,
  });

  final AuthUserEntites user;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: CircleAvatar(
        backgroundImage: user.imageUrl != null ? NetworkImage(user.imageUrl!) : null,
        child: user.imageUrl == null ? Text(user.name[0]) : null,
      ),
      title: Text(user.name),
      contentPadding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 3),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      subtitle: Text(
        user.lastMessage != null
            ? MessageModel.fromMap(user.lastMessage!).content
            : 'No messages yet',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            user.lastMessage != null
                ? formatMessageTime(
                    MessageModel.fromMap(user.lastMessage!).timestamp)
                : '',
            style: TextStyle(
              fontSize: 12.sp,
              color: Colors.grey,
            ),
          ),
          if (user.unreadCounter != null && user.unreadCounter! > 0)
            Container(
              padding: EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                user.unreadCounter.toString(),
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12.sp,
                ),
              ),
            ),
        ],
      ),
    );
  }
}