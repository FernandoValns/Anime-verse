import 'package:anime_verse/screens/favorite_screen.dart';
import 'package:anime_verse/screens/home_screen.dart';
import 'package:anime_verse/screens/profile_screen.dart';
import 'package:anime_verse/screens/signin_screen.dart';
import 'package:anime_verse/screens/signup_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../screens/detail_screen.dart';
import '../widgets/bottom_navigation_shell.dart';

class AppRoutes {
  static const String signIn = '/sign-in';
  static const String signUp = '/sign-up';
  static const String home = '/home';
  static const String favorites = '/favorites';
  static const String profile = '/profile';
  static const String details = '/details';
}
final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();



GoRouter createRouter(){
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/sign-in',
    routes: [
      GoRoute(
      path: '/sign-in',
      name: "Sign-in",
      builder: (context, state) => SignInScreen()
    ),
      GoRoute(
      path: '/sign-up',
      name: "Sign-Up",
      builder: (context, state) => SignUpScreen()
    ),
      GoRoute(
      path: '/details/:id',
      name: "Detail",
      builder: (context, state) {
        final animeId= state.pathParameters['id'] ?? '';
        return DetailScreen(animeId: animeId);
      }
    ),

      StatefulShellRoute.indexedStack(
        builder: (context, state, child) {
          return BottomNavigationShell(navigationShell: child);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                name: 'home',
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/favorites',
                name: 'favorite',
                builder: (context, state) => const FavoriteScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                name: 'profile',
                builder: (context, state) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}