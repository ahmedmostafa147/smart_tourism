import 'package:flutter/material.dart';
import 'package:smart_tourism/View/coumminty/call/call_list.dart';
import 'package:smart_tourism/View/coumminty/chat/chat_list.dart';
import 'package:smart_tourism/View/coumminty/groubs/groups_list.dart';
import 'package:smart_tourism/View/coumminty/status/status_list.dart';

class CommunityHome extends StatelessWidget {
  final List<Tab> tabs = const [
    Tab(text: 'CHATS'),
    Tab(text: 'GROUPS'), // إضافة تبويب المجموعات
    Tab(text: 'STATUS'),
    Tab(text: 'CALLS'),
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      initialIndex: 1,
      child: Scaffold(
        appBar: AppBar(
          actions: [
            IconButton(icon: const Icon(Icons.search), onPressed: () {}),
            PopupMenuButton(
              itemBuilder: (context) => [
                const PopupMenuItem(child: Text('New group')),
                const PopupMenuItem(child: Text('New broadcast')),
                const PopupMenuItem(child: Text('WhatsApp Web')),
                const PopupMenuItem(child: Text('Starred messages')),
                const PopupMenuItem(child: Text('Settings')),
              ],
            ),
          ],
          bottom: TabBar(
            tabs: tabs,
            isScrollable: true,
          ),
        ),
        body: TabBarView(
          children: [
            ChatList(),
            GroupsList(),
            StatusList(),
            CallsList(),
          ],
        ),
      ),
    );
  }
}
