// lib/screens/chat_screen.dart
import 'package:flutter/material.dart';

class ChatScreen extends StatelessWidget {
  final String userName;
  final String userImage;
  final bool isGroup;
  final int? memberCount;
  final String? description;
  final List<String>? admins;

  const ChatScreen({
    Key? key,
    required this.userName,
    required this.userImage,
    this.isGroup = false,
    this.memberCount,
    this.description,
    this.admins,
  }) : super(key: key);

  // تعديل _buildAppBar ليدعم المجموعات
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      leadingWidth: 70,
      titleSpacing: 0,
      leading: InkWell(
        onTap: () => Navigator.pop(context),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.arrow_back, size: 24),
            CircleAvatar(
              radius: 15,
              backgroundImage: NetworkImage(userImage),
            ),
          ],
        ),
      ),
      title: InkWell(
        onTap: () {
          // عرض معلومات المجموعة أو جهة الاتصال
        },
        child: Container(
          margin: const EdgeInsets.all(5),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                userName,
                style: const TextStyle(
                  fontSize: 18.5,
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (isGroup)
                Text(
                  '$memberCount عضو',
                  style: const TextStyle(fontSize: 13),
                )
              else
                const Text(
                  'آخر ظهور اليوم 3:00 م',
                  style: TextStyle(fontSize: 13),
                ),
            ],
          ),
        ),
      ),
      actions: [
        if (isGroup)
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              // إضافة أعضاء جدد
            },
          ),
        IconButton(
          icon: const Icon(Icons.videocam),
          onPressed: () {},
        ),
        IconButton(
          icon: const Icon(Icons.call),
          onPressed: () {},
        ),
        PopupMenuButton(
          itemBuilder: (context) => [
            if (isGroup) ...[
              const PopupMenuItem(
                child: Text('معلومات المجموعة'),
              ),
              const PopupMenuItem(
                child: Text('تغيير صورة المجموعة'),
              ),
              const PopupMenuItem(
                child: Text('إعدادات الإشعارات'),
              ),
            ] else ...[
              const PopupMenuItem(
                child: Text('عرض جهة الاتصال'),
              ),
            ],
            const PopupMenuItem(
              child: Text('الوسائط والروابط والمستندات'),
            ),
            const PopupMenuItem(
              child: Text('بحث'),
            ),
            const PopupMenuItem(
              child: Text('كتم الإشعارات'),
            ),
            const PopupMenuItem(
              child: Text('رسائل مؤقتة'),
            ),
            const PopupMenuItem(
              child: Text('خلفية الدردشة'),
            ),
            const PopupMenuItem(
              child: Text('مسح الدردشة'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildChatBackground() {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: NetworkImage(
            'https://i.pinimg.com/736x/8c/98/99/8c98994518b575bfd8c949e91d20548b.jpg',
          ),
          fit: BoxFit.cover,
          opacity: 0.5,
        ),
      ),
    );
  }

  Widget _buildChatMessages() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      itemCount: 20, // مثال لعدد الرسائل
      reverse: true,
      itemBuilder: (context, index) {
        bool isMe = index % 2 == 0;
        return _buildMessageBubble(isMe, index);
      },
    );
  }

  Widget _buildMessageBubble(bool isMe, int index) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: EdgeInsets.only(
          bottom: 10,
          left: isMe ? 50 : 0,
          right: isMe ? 0 : 50,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        decoration: BoxDecoration(
          color: isMe ? const Color(0xFFDCF8C6) : Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(15),
            topRight: const Radius.circular(15),
            bottomLeft: Radius.circular(isMe ? 15 : 0),
            bottomRight: Radius.circular(isMe ? 0 : 15),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              offset: const Offset(0, 1),
              blurRadius: 3,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              'هذه رسالة تجريبية رقم $index',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 3),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '3:0${index % 10} م',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(width: 5),
                if (isMe)
                  Icon(
                    Icons.done_all,
                    size: 16,
                    color: index % 3 == 0 ? Colors.blue : Colors.grey[400],
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputField() {
    return Container(
      margin: const EdgeInsets.all(10),
      child: Row(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    offset: const Offset(0, 1),
                    blurRadius: 5,
                  ),
                ],
              ),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.emoji_emotions_outlined),
                    color: Colors.grey[600],
                    onPressed: () {},
                  ),
                  const Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'رسالة',
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(horizontal: 10),
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.attach_file),
                    color: Colors.grey[600],
                    onPressed: () {},
                  ),
                  IconButton(
                    icon: const Icon(Icons.camera_alt),
                    color: Colors.grey[600],
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            decoration: const BoxDecoration(
              color: Color(0xFF00A884),
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: const Icon(Icons.mic),
              color: Colors.white,
              onPressed: () {},
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(context),
      body: Stack(
        children: [
          _buildChatBackground(),
          _buildChatMessages(),
          Align(
            alignment: Alignment.bottomCenter,
            child: _buildInputField(),
          ),
        ],
      ),
    );
  }
}
