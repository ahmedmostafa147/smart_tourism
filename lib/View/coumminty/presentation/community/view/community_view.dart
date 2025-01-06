// lib/View/community/presentation/screens/community_view.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';
import 'package:smart_tourism/View/coumminty/presentation/chat/cubit/chats_cubit.dart';

import '../../../../../Core/utils/constants/images.dart';
import '../../../../../injection_container.dart';
import '../../all_user_avaliable/view/all_user_available_view.dart';
import '../../chat/view/chats_view.dart';

class CommunityView extends StatefulWidget {
  const CommunityView({
    Key? key,
  }) : super(key: key);

  @override
  State<CommunityView> createState() => _CommunityViewState();
}

class _CommunityViewState extends State<CommunityView> {
  PersistentTabController? _controller;

  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _controller = PersistentTabController(initialIndex: 0);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Widget> _buildScreens() => [
        BlocProvider(
          create: (context) => sl<ChatCubit>(),
          child: const ChatsView(),
        ),
        BlocProvider(
          create: (context) => sl<ChatCubit>(),
          child: const ChatsView(),
        ),
        AllUserAvailableView()
      ];

  List<PersistentBottomNavBarItem> _navBarsItems() => [
        PersistentBottomNavBarItem(
          textStyle: TextStyle(
              fontSize: 12.sp, fontFamily: "Mano", fontWeight: FontWeight.w600),
          title: "Chat",
          icon: ImageIcon(
            AssetImage(
              Assets.imagesHouseBlank,
            ),
          ),
          activeColorPrimary: Colors.teal,
          inactiveColorPrimary: Colors.grey,
        ),
        PersistentBottomNavBarItem(
          textStyle: TextStyle(
              fontSize: 12.sp, fontFamily: "Mano", fontWeight: FontWeight.w600),
          title: "Groups",
          icon: ImageIcon(
            AssetImage(
              Assets.imagesSearch,
            ),
          ),
          activeColorPrimary: Colors.teal,
          inactiveColorPrimary: Colors.grey,
        ),
        PersistentBottomNavBarItem(
          textStyle: TextStyle(
              fontSize: 12.sp, fontFamily: "Mano", fontWeight: FontWeight.w600),
          title: "People",
          icon: ImageIcon(
            AssetImage(Assets.imagesBusiness),
          ),
          activeColorPrimary: Colors.teal,
          inactiveColorPrimary: Colors.grey,
        ),
      ];

  @override
  Widget build(BuildContext context) {
    return WillPopScope.new(
        onWillPop: () async {
          Navigator.pop(context);
          return true;
        },
        child: PersistentTabView(
          context,
          controller: _controller,
          screens: _buildScreens(),
          items: _navBarsItems(),
          navBarHeight: 60.h,
          bottomScreenMargin: 60.h,
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          navBarStyle: NavBarStyle.style9,
        ));
  }
}
