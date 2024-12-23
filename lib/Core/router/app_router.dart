import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:smart_tourism/View/Search/result_search.dart';
import 'package:smart_tourism/View/coumminty/community_home.dart';
import '../../View/Home/home.dart';
import '../../View/Splash/splash_screen.dart';
import '../../View/Survey/result_survey.dart';
import '../../View/Survey/survey.dart';
import '../../widget/BottomNavigationBar/bottom_navigation_bar.dart';

class AppRouter {
  static const String login = '/login';
  static const String groups = '/groups';
  static const String splash = "/";
  static const String register = "/register";
  static const String bottomNaveBar = "/bottomNaveBar";
  static const String profile = "/profile";
  static const String settings = "/settings";
  static const String plan = "/plan";
  static const String favorite = "/favorite";
  static const String survey = "/survey";
  static const String recommendation = "/recommendation";
  static const String placeDetails = "/placeDetails";
  static const String logout = "/logout";
  static const String resultSearch = "/result_search";
  static const String location = "/location";
  static const String ProfilePage = "/profile_screen";
  static const String chatScreen = "/chat_screen";
  static const String home = '/home';
  static const String community = '/community';

  // تعريف الـ GoRouter
  static final GoRouter router = GoRouter(
    initialLocation: splash,
    routes: [
      GoRoute(
        path: home,
        builder: (context, state) => const HomeView(),
      ),
      GoRoute(
        path: splash,
        builder: (context, state) => MyCustomSplashScreen(),
      ),
      GoRoute(
        path: community,
        builder: (context, state) => CommunityHome(),
      ),
      // GoRoute(
      //   path: register,
      //   builder: (context, state) => RegisterView(),
      // ),

      GoRoute(
        path: bottomNaveBar,
        builder: (context, state) => const NavBar(),
      ),
      // GoRoute(
      //   path: profile,
      //   builder: (context, state) => Profile(),
      // ),
      GoRoute(path: resultSearch, builder: (context, state) => ResultSearch()),
      // GoRoute(
      //   path: plan,
      //   builder: (context, state) => Plan(),
      // ),
      GoRoute(
        path: survey,
        builder: (context, state) => Survey(),
      ),
      // GoRoute(
      //   path: logout,
      //   builder: (context, state) => Logout(),
      // ),
      // GoRoute(
      //   path: location,
      //   builder: (context, state) => LocationView(),
      // ),
      // GoRoute(
      //   path: ProfilePage,
      //   builder: (context, state) => ProfilePage(),
      // ),
      // GoRoute(
      //   path: ChatScreen,
      //   builder: (context, state) => ChatScreen(),
      // ),

      // GoRoute(
      //   path: RandomPlacesScreen,
      //   builder: (context, state) => RandomPlacesScreen(),
      // ),
      // GoRoute(
      //   path: RandomRestaurantsScreen,
      //   builder: (context, state) => RandomRestaurantsScreen(),
      // ),
      // GoRoute(
      //   path: RandomHotelsScreen,
      //   builder: (context, state) => RandomHotelsScreen(),
      // ),
      // GoRoute(
      //   path: LocalPlanScreen,
      //   builder: (context, state) => LocalPlanScreen(),
      // ),
      // GoRoute(
      //   path: AddToDoScreen,
      //   builder: (context, state) => AddToDoScreen(),
      // ),
      // GoRoute(
      //   path: TodoHome,
      //   builder: (context, state) => TodoHome(),
      // ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Text('No route defined for ${state.uri.toString()}'),
      ),
    ),
  );
}
