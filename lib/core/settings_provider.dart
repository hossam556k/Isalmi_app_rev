import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsProvider extends ChangeNotifier {
  String currentLanguage = "en";
  ThemeMode currentThemeMode = ThemeMode.light;

  SettingsProvider() {
    loadSettings();
  }

  /// تغيير اللغة
  void changeCurrentLanguage(String newLanguage) async {
    if (currentLanguage == newLanguage) return;

    currentLanguage = newLanguage;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    prefs.setString('language', newLanguage);
  }

  /// تغيير الثيم
  void changeCurrentThemeMode(ThemeMode newThemeMode) async {
    if (currentThemeMode == newThemeMode) return;

    currentThemeMode = newThemeMode;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    prefs.setBool('isDark', newThemeMode == ThemeMode.dark);
  }

  /// تحميل الإعدادات عند فتح الأبلكيشن
  void loadSettings() async {
    final prefs = await SharedPreferences.getInstance();

    currentLanguage = prefs.getString('language') ?? "en";

    bool isDark = prefs.getBool('isDark') ?? false;
    currentThemeMode = isDark ? ThemeMode.dark : ThemeMode.light;

    notifyListeners();
  }

  String getHomeBackground() {
    return currentThemeMode == ThemeMode.dark
        ? "assets/images/home_dark_background.png"
        : "assets/images/bg3.png";
  }

  String getSplash() {
    return currentThemeMode == ThemeMode.dark
        ? "assets/images/splash – 1.png"
        : "assets/images/Group 8@3x.png";
  }

  bool isDark() {
    return currentThemeMode == ThemeMode.dark;
  }
}
