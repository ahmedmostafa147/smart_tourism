// lib/screens/group_list_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smart_tourism/View/Home/home.dart';
import 'package:smart_tourism/View/coumminty/chat/chat_list.dart';
import 'package:smart_tourism/View/coumminty/chat/chat_screen.dart';

class GroupsList extends StatelessWidget {
  final List<GroupModel> groups = [
    GroupModel(
      name: "عائلة السعيدة 👨‍👩‍👧‍👦",
      lastMessage: "أحمد: موعدنا اليوم الساعة 7 مساءً",
      time: "9:30 م",
      groupImage: "https://i.pravatar.cc/150?img=3",
      membersCount: 12,
      lastMessageSender: "أحمد",
      description: "مجموعة العائلة للمناسبات والتجمعات",
      pinnedMessage: "موعد الغداء العائلي - الجمعة القادمة",
      admins: ["محمد", "أحمد"],
      isAnnouncement: false,
      unreadCount: 5,
    ),
    GroupModel(
      name: "إعلانات الشركة 📢",
      lastMessage: "مدير: اجتماع مهم غداً صباحاً",
      time: "10:15 ص",
      groupImage: "https://i.pravatar.cc/150?img=4",
      membersCount: 50,
      lastMessageSender: "مدير",
      description: "إعلانات وتحديثات الشركة الرسمية",
      pinnedMessage: "قوانين وتعليمات المجموعة",
      admins: ["مدير"],
      isAnnouncement: true,
      unreadCount: 1,
    ),
    // يمكن إضافة المزيد من المجموعات هنا
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: _buildGroupCategories(),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) => _buildGroupTile(context, groups[index]),
              childCount: groups.length,
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xFF00A884),
        child: const Icon(Icons.group_add),
      ),
    );
  }

  Widget _buildGroupCategories() {
    return Container(
      height: 150.h,
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 15),
        children: [
          _buildCategoryItem("العائلة", Icons.family_restroom, 3),
          _buildCategoryItem("العمل", Icons.work, 2),
          _buildCategoryItem("الأصدقاء", Icons.people, 4),
          _buildCategoryItem("الدراسة", Icons.school, 1),
          _buildCategoryItem("أخرى", Icons.more_horiz, 2),
        ],
      ),
    );
  }

  Widget _buildCategoryItem(String name, IconData icon, int count) {
    return Container(
      width: 80,
      margin: const EdgeInsets.only(right: 15),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF00A884).withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: const Color(0xFF00A884), size: 30),
          ),
          const SizedBox(height: 8),
          Text(
            name,
            style: const TextStyle(fontSize: 12),
            textAlign: TextAlign.center,
          ),
          Text(
            '$count مجموعات',
            style: const TextStyle(fontSize: 11, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildGroupTile(BuildContext context, GroupModel group) {
    return ListTile(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ChatScreen(
              userName: group.name,
              userImage: group.groupImage,
              isGroup: true,
              memberCount: group.membersCount,
              description: group.description,
              admins: group.admins,
            ),
          ),
        );
      },
      leading: Stack(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundImage: NetworkImage(group.groupImage),
          ),
          if (group.isAnnouncement)
            Positioned(
              right: 0,
              bottom: 0,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.blue,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: const Icon(
                  Icons.campaign,
                  size: 12,
                  color: Colors.white,
                ),
              ),
            ),
        ],
      ),
      title: Row(
        children: [
          Expanded(
            child: Text(
              group.name,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Text(
            group.time,
            style: TextStyle(
              fontSize: 12,
              color: group.unreadCount > 0 ? Colors.green : Colors.grey,
            ),
          ),
        ],
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                group.lastMessageSender + ": ",
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Expanded(
                child: Text(
                  group.lastMessage,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 13),
                ),
              ),
              if (group.unreadCount > 0)
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: const BoxDecoration(
                    color: Color(0xFF00A884),
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    group.unreadCount.toString(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                    ),
                  ),
                ),
            ],
          ),
          if (group.pinnedMessage != null)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Row(
                children: [
                  const Icon(Icons.push_pin, size: 14, color: Colors.grey),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      group.pinnedMessage!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

// lib/models/group_model.dart
class GroupModel {
  final String name;
  final String lastMessage;
  final String time;
  final String groupImage;
  final int membersCount;
  final String lastMessageSender;
  final String description;
  final String? pinnedMessage;
  final List<String> admins;
  final bool isAnnouncement;
  final int unreadCount;

  GroupModel({
    required this.name,
    required this.lastMessage,
    required this.time,
    required this.groupImage,
    required this.membersCount,
    required this.lastMessageSender,
    required this.description,
    this.pinnedMessage,
    required this.admins,
    required this.isAnnouncement,
    this.unreadCount = 0,
  });
}
