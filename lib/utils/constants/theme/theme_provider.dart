import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final appThemeStateNotifier = ChangeNotifierProvider((ref) => ThemeProvider());

class ThemeProvider extends ChangeNotifier {
  bool isDark = true;

  ThemeMode get themeMode {
    return isDark ? ThemeMode.dark : ThemeMode.light;
  }

  changeTheme(bool darkMode) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    await prefs.setBool('darkMode', darkMode);

    isDark = darkMode;
    notifyListeners();
  }

  initialize() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    isDark = prefs.getBool('darkMode') ?? false;
    notifyListeners();
  }
}
