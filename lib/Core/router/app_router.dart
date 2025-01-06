import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:smart_tourism/View/Favorite/favorite.dart';
import 'package:smart_tourism/View/Profile/Information%20Screen.dart';
import 'package:smart_tourism/View/Search/home_search.dart';
import 'package:smart_tourism/View/auth/domain/entites/auth_user_entites.dart';
import 'package:smart_tourism/View/coumminty/presentation/chat/view/chats_view.dart';
import 'package:smart_tourism/View/coumminty/presentation/community/view/community_view.dart';
import '../../View/Plan/plan.dart';
import '../../View/Splash/splash_screen.dart';
import '../../View/auth/presentation/register/view/register.dart';
import '../../View/auth/presentation/login/view/login.dart';
import '../../View/Home/home.dart';
import '../../View/Search/result_search.dart';
import '../../View/coumminty/presentation/all_user_avaliable/view/all_user_available_view.dart';
import '../../View/coumminty/presentation/messages/view/messages.dart';
import '../../widget/bottom_navigation_bar.dart';

class AppRouter {
  // Constants for route paths
  static const String splash = "/";
  static const String register = "/register";
  static const String login = "/login";
  static const String bottomNavBar = "/bottomNavBar";
  static const String home = "/home";
  static const String searchView = "/search";
  static const String resultSearch = "/resultSearch";
  static const String plan = "/plan";
  static const String favorites = "/favorites";
  static const String profile = "/profile";
  static const String community = "/community";
  static const String chat = "/chat";
  static const String group = "/group";
  static const String messages = "/messages";
  static const String allUserAvailable = "/allUserAvailable";
  static const String messagesView = "/messagesView";

  // GoRouter configuration
  static final GoRouter router = GoRouter(
    initialLocation: splash,
    routes: [
      // Splash Screen
      GoRoute(
        path: splash,
        builder: (context, state) => MyCustomSplashScreen(),
      ),

      // Auth Routes
      GoRoute(
        path: register,
        builder: (context, state) => RegisterView(),
      ),
      GoRoute(
        path: login,
        builder: (context, state) => LoginView(),
      ),

      GoRoute(
        path: bottomNavBar,
        builder: (context, state) => const NavBar(),
      ),
// Main App Routes
      GoRoute(
        path: home,
        builder: (context, state) => const HomeView(),
      ),
      GoRoute(
        path: searchView,
        builder: (context, state) => SearchView(),
      ),
      GoRoute(
        path: plan,
        builder: (context, state) => const Plan(),
      ),
      GoRoute(
        path: favorites,
        builder: (context, state) => FavoritesView(),
      ),
      GoRoute(
        path: profile,
        builder: (context, state) => Profile(),
      ),
      // Search Routes
      GoRoute(
        path: resultSearch,
        builder: (context, state) => const ResultSearch(),
      ),
      GoRoute(
        path: community,
        builder: (context, state) => CommunityView(),
      ),
      GoRoute(
        path: chat,
        builder: (context, state) => ChatsView(),
      ),
      GoRoute(
        path: allUserAvailable,
        builder: (context, state) => AllUserAvailableView(),
      ),
      GoRoute(
        path: '/messagesView',
        builder: (context, state) {
          final user = state.extra as AuthUserEntites?;
          return MessagesView(user: user!);
        },
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Text('No route defined for ${state.uri.toString()}'),
      ),
    ),
  );
}
