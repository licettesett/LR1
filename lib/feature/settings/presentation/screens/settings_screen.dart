import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pw1/uikit/colors/app_colors.dart';
import 'package:pw1/uikit/typography/app_text_styles.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 16),
            // Заголовок "Настройки"
            const Center(
              child: Text(
                'Настройки',
                style: TextStyle(
                  fontFamily: 'Roboto',
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  height: 24 / 18,
                  color: AppColors.main,
                ),
              ),
            ),
            const SizedBox(height: 24),
            // Первая настройка: Темная тема
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Темная тема',
                    style: TextStyle(
                      fontFamily: 'Roboto',
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      height: 20 / 16,
                      color: AppColors.main,
                    ),
                  ),
                  SizedBox(
                    width: 50,
                    height: 30,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // Фон переключателя
                        Container(
                          width: 50,
                          height: 30,
                          decoration: BoxDecoration(
                            color: _isDarkMode ? AppColors.green : AppColors.inactiveBlack,
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        // Кружок
                        AnimatedPositioned(
                          duration: const Duration(milliseconds: 200),
                          left: _isDarkMode ? 22 : 4,
                          child: Container(
                            width: 22,
                            height: 22,
                            decoration: const BoxDecoration(
                              color: AppColors.white,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Разделитель под первой строкой
            Divider(
              height: 1,
              thickness: 0.5,
              color: AppColors.secondary2.withValues(alpha: 0.3),
              indent: 16,
              endIndent: 16,
            ),
            const SizedBox(height: 16),
            // Вторая настройка: Смотреть туториал
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Смотреть туториал',
                    style: TextStyle(
                      fontFamily: 'Roboto',
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      height: 20 / 16,
                      color: AppColors.main,
                    ),
                  ),
                  SvgPicture.asset(
                    'assets/icons/info.svg',
                    width: 24,
                    height: 24,
                    colorFilter: const ColorFilter.mode(AppColors.green, BlendMode.srcIn),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Разделитель под второй строкой
            Divider(
              height: 1,
              thickness: 0.5,
              color: AppColors.secondary2.withValues(alpha: 0.3),
              indent: 16,
              endIndent: 16,
            ),
          ],
        ),
      ),
    );
  }
}