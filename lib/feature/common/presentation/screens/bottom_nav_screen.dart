import 'package:flutter/material.dart';
import 'package:pw1/uikit/bottom_navigation_bar.dart';
import 'package:pw1/uikit/colors/app_colors.dart';
import 'package:pw1/feature/places/presentation/screens/places_screen.dart';
import 'package:pw1/feature/favorites/presentation/screens/favorites_screen.dart';
import 'package:pw1/feature/settings/presentation/screens/settings_screen.dart';

class BottomNavScreen extends StatefulWidget {
  const BottomNavScreen({super.key});

  @override
  State<BottomNavScreen> createState() => _BottomNavScreenState();
}

class _BottomNavScreenState extends State<BottomNavScreen> {
  int _currentIndex = 0;
  final List<GlobalKey<NavigatorState>> _navigatorKeys = [
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>(),
  ];

  void _onTabTapped(int index) {
    if (_currentIndex == index && _navigatorKeys[index].currentState != null) {
      _navigatorKeys[index].currentState?.popUntil((route) => route.isFirst);
    } else {
      setState(() {
        _currentIndex = index;
      });
    }
  }

  Future<bool> _onWillPop() async {
    final isFirstRoute = !await _navigatorKeys[_currentIndex]
        .currentState!
        .maybePop();
    return isFirstRoute;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (!didPop) {
          final shouldPop = await _onWillPop();
          if (shouldPop && mounted) {
            Navigator.of(context).pop();
          }
        }
      },
      child: Scaffold(
        backgroundColor: isDark ? AppColors.main : AppColors.white,
        body: Stack(
          children: [
            _buildOffstageNavigator(0, const PlacesScreen()),
            _buildOffstageNavigator(1, const FavoritesScreen()),
            _buildOffstageNavigator(2, const SettingsScreen()),
          ],
        ),
        bottomNavigationBar: BottomNavigationBarWidget(
          currentIndex: _currentIndex,
          onTap: _onTabTapped,
        ),
      ),
    );
  }

  Widget _buildOffstageNavigator(int index, Widget child) {
    return Offstage(
      offstage: _currentIndex != index,
      child: Navigator(
        key: _navigatorKeys[index],
        onGenerateRoute: (settings) {
          return MaterialPageRoute(
            builder: (context) => child,
          );
        },
      ),
    );
  }
}