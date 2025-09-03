import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MyTheme with ChangeNotifier {
  static const Color lightPrimaryColor = Colors.blue;
  static const Color lightBGColor = Colors.white;
  static const Color darkPrimaryColor = Colors.orangeAccent;
  static const Color darkBGColor = Colors.black;
  static const String themeKey = "isDarkTheme";

  bool _isDark = true;
  bool get isDark => _isDark;

  static final ThemeData lightTheme = ThemeData(
    colorScheme: ColorScheme.light(),
    appBarTheme: AppBarTheme(
      backgroundColor: lightPrimaryColor,
      foregroundColor: lightBGColor,
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: lightPrimaryColor,
      foregroundColor: lightBGColor,
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    colorScheme: ColorScheme.dark(),
    appBarTheme: AppBarTheme(
      backgroundColor: darkPrimaryColor,
      foregroundColor: darkBGColor,
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: darkPrimaryColor,
      foregroundColor: darkBGColor,
    ),
  );

  MyTheme() {
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    _isDark = prefs.getBool(themeKey) ?? true;
    notifyListeners();
  }

  toggleTheme() async {
    _isDark = !_isDark;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(themeKey, _isDark);
    notifyListeners();
  }
}
