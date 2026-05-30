import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'colors/app_colors.dart';

class BottomNavigationBarWidget extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BottomNavigationBarWidget({
    required this.currentIndex,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: isDark ? AppColors.main : AppColors.white,
        selectedItemColor: AppColors.green,
        unselectedItemColor: AppColors.inactiveBlack,
        selectedLabelStyle: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
        unselectedLabelStyle: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w400,
        ),
        currentIndex: currentIndex,
        onTap: onTap,
        elevation: 0,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: [
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              'assets/icons/bottom_navigation/list_full.svg',
              colorFilter: const ColorFilter.mode(AppColors.inactiveBlack, BlendMode.srcIn),
              width: 24,
              height: 24,
            ),
            activeIcon: SvgPicture.asset(
              'assets/icons/bottom_navigation/list_full.svg',
              colorFilter: const ColorFilter.mode(AppColors.yellow, BlendMode.srcIn),
              width: 24,
              height: 24,
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              'assets/icons/bottom_navigation/heart.svg',
              colorFilter: const ColorFilter.mode(AppColors.inactiveBlack, BlendMode.srcIn),
              width: 24,
              height: 24,
            ),
            activeIcon: SvgPicture.asset(
              'assets/icons/bottom_navigation/heart.svg',
              colorFilter: const ColorFilter.mode(AppColors.yellow, BlendMode.srcIn),
              width: 24,
              height: 24,
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              'assets/icons/bottom_navigation/settings.svg',
              colorFilter: const ColorFilter.mode(AppColors.inactiveBlack, BlendMode.srcIn),
              width: 24,
              height: 24,
            ),
            activeIcon: SvgPicture.asset(
              'assets/icons/bottom_navigation/settings.svg',
              colorFilter: const ColorFilter.mode(AppColors.yellow, BlendMode.srcIn),
              width: 24,
              height: 24,
            ),
            label: '',
          ),
        ],
      ),
    );
  }
}