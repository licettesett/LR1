import 'package:flutter/material.dart';

class AppColors {
  static const Color green = Color(0xFF4CAF50);
  static const Color lightGreen = Color(0xFFE8F5E9);
  static const Color yellow = Color(0xFFFCDD3D);
  static const Color error = Color(0xFFEF4343);
  static const Color white = Color(0xFFFFFFFF);
  static const Color main = Color(0xFF252849);
  static const Color secondary = Color(0xFF3B3E5B);
  static const Color secondary2 = Color(0xFF7C7E92);
  static const Color inactiveBlack = Color(0x8F7C7E92);
  static const Color background = Color(0xFFF5F5F5);
  static const Color dark = Color(0xFF1A1A20);

  // Динамические цвета для тёмной темы
  static Color surface(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark 
        ? main 
        : white;
  }

  static Color textColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark 
        ? white 
        : main;
  }

  static Color cardBackground(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark 
        ? secondary 
        : background;
  }
}