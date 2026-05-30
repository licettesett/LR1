import 'package:flutter/material.dart';
import 'theme_storage.dart';
import 'app_theme.dart';

class ThemeService extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;
  final ThemeStorage _storage = ThemeStorage();

  ThemeMode get themeMode => _themeMode;

  ThemeService() {
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    _themeMode = await _storage.loadThemeMode();
    notifyListeners();
  }

  Future<void> toggleTheme(bool isDark) async {
    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    await _storage.saveThemeMode(_themeMode);
    notifyListeners();
  }
}