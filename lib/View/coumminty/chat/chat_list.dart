// lib/screens/chat_list_screen.dart
import 'package:flutter/material.dart';
import 'chat_screen.dart';

class ChatList extends StatefulWidget {
  const ChatList({Key? key}) : super(key: key);

  @override
  State<ChatList> createState() => _ChatListState();
}

class _ChatListState extends State<ChatList> {
  final List<ChatModel> chats = [
    ChatModel(
      name: "أحمد محمد",
      message: "شكراً جزيلاً! 😊",
      time: "9:30 م",
      avatarUrl: "https://i.pravatar.cc/150?img=1",
      unreadCount: 2,
      isPinned: true,
      isOnline: true,
      lastSeen: DateTime.now(),
    ),
    ChatModel(
      name: "مجموعة العائلة",
      message: "صور اللقاء العائلي 🎉",
      time: "8:45 م",
      avatarUrl: "https://i.pravatar.cc/150?img=2",
      unreadCount: 5,
      isPinned: true,
      isGroup: true,
      lastSeen: DateTime.now().subtract(const Duration(minutes: 30)),
    ),
    // Add more chat items...
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          _buildPinnedChats(),
          _buildRecentChats(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xFF00A884),
        child: const Icon(Icons.chat),
      ),
    );
  }

  Widget _buildPinnedChats() {
    final pinnedChats = chats.where((chat) => chat.isPinned).toList();

    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          final chat = pinnedChats[index];
          return _buildChatTile(chat);
        },
        childCount: pinnedChats.length,
      ),
    );
  }

  Widget _buildRecentChats() {
    final recentChats = chats.where((chat) => !chat.isPinned).toList();

    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          if (index == 0) {
            return const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(
                'الدردشات الأخيرة',
                style: TextStyle(
                  color: Colors.grey,
                  fontWeight: FontWeight.bold,
                ),
              ),
            );
          }
          final chat = recentChats[index - 1];
          return _buildChatTile(chat);
        },
        childCount: recentChats.length + 1,
      ),
    );
  }

  Widget _buildChatTile(ChatModel chat) {
    return Dismissible(
      key: Key(chat.name),
      background: Container(
        color: Colors.red,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      secondaryBackground: Container(
        color: Colors.blue,
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: const Icon(Icons.archive, color: Colors.white),
      ),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ChatScreen(
                userName: chat.name,
                userImage: chat.avatarUrl,
              ),
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Stack(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundImage: NetworkImage(chat.avatarUrl),
                  ),
                  if (chat.isOnline)
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: Container(
                        width: 13,
                        height: 13,
                        decoration: BoxDecoration(
                          color: Colors.green,
                          border: Border.all(color: Colors.white, width: 2),
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          chat.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          chat.time,
                          style: TextStyle(
                            color: chat.unreadCount > 0
                                ? const Color(0xFF00A884)
                                : Colors.grey,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        if (chat.isGroup)
                          Padding(
                            padding: const EdgeInsets.only(left: 5),
                            child: Icon(
                              Icons.group,
                              size: 16,
                              color: Colors.grey[600],
                            ),
                          ),
                        Expanded(
                          child: Text(
                            chat.message,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: chat.unreadCount > 0
                                  ? Colors.black
                                  : Colors.grey[600],
                            ),
                          ),
                        ),
                        if (chat.unreadCount > 0)
                          Container(
                            padding: const EdgeInsets.all(6),
                            decoration: const BoxDecoration(
                              color: Color(0xFF00A884),
                              shape: BoxShape.circle,
                            ),
                            child: Text(
                              chat.unreadCount.toString(),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Update lib/models/chat_model.dart
class ChatModel {
  final String name;
  final String message;
  final String time;
  final String avatarUrl;
  final int unreadCount;
  final bool isPinned;
  final bool isOnline;
  final bool isGroup;
  final DateTime lastSeen;

  ChatModel({
    required this.name,
    required this.message,
    required this.time,
    required this.avatarUrl,
    this.unreadCount = 0,
    this.isPinned = false,
    this.isOnline = false,
    this.isGroup = false,
    required this.lastSeen,
  });
}
