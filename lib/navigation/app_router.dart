import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pw1/feature/splash/presentation/screens/splash_screen.dart';
import 'package:pw1/feature/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:pw1/feature/common/presentation/screens/bottom_nav_screen.dart';
import 'package:pw1/feature/places/presentation/screens/place_detail_screen.dart';
import 'package:pw1/feature/filter/presentation/screens/filter_screen.dart';

class AppRouter {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String home = '/home';
  static const String placeDetail = '/place-detail';
  static const String filter = '/filter';
  
  static final GoRouter router = GoRouter(
    initialLocation: splash,
    routes: [
      GoRoute(
        path: splash,
        name: splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: onboarding,
        name: onboarding,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: home,
        name: home,
        builder: (context, state) => const BottomNavScreen(),
      ),
      GoRoute(
        path: placeDetail,
        name: placeDetail,
        pageBuilder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          return CustomTransitionPage(
            key: state.pageKey,
            child: PlaceDetailScreen(
              title: extra['title'],
              category: extra['category'],
              status: extra['status'],
              description: extra['description'],
              imageUrls: List<String>.from(extra['imageUrls']),
              placeId: extra['placeId'] as int,
              isFavorite: extra['isFavorite'] as bool,
            ),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              return FadeTransition(
                opacity: animation,
                child: child,
              );
            },
          );
        },
      ),
      GoRoute(
        path: filter,
        name: filter,
        pageBuilder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          return CustomTransitionPage(
            key: state.pageKey,
            child: FilterScreen(
              allPlaces: extra['allPlaces'],
              selectedCategories: extra['selectedCategories'] ?? {},
              selectedDistance: extra['selectedDistance'],
            ),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              return FadeTransition(
                opacity: animation,
                child: child,
              );
            },
          );
        },
      ),
    ],
  );
}