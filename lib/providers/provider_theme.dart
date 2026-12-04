import 'package:flutter/material.dart';

const _accentColor = Color(0xFFB36BFF);

final ThemeData light = ThemeData(
  colorScheme: ColorScheme.fromSeed(
    seedColor: _accentColor,
    brightness: Brightness.light,
  ),
  useMaterial3: true,
);

final ThemeData dark = ThemeData.dark(useMaterial3: true).copyWith(
  colorScheme: ColorScheme.fromSeed(
    seedColor: _accentColor,
    brightness: Brightness.dark,
  ).copyWith(surface: const Color(0xFF101010)),
  scaffoldBackgroundColor: const Color(0xFF101010),
  appBarTheme: const AppBarTheme(backgroundColor: Color(0xFF151515)),
);

class ThemeNotifier with ChangeNotifier {
  ThemeData _themeData;

  ThemeNotifier(this._themeData);

  ThemeData getTheme() => _themeData;

  void toggleTheme() {
    _themeData = (_themeData == dark) ? light : dark;
    notifyListeners();
  }

  IconData getThemeIcon() {
    return (_themeData == dark) ? Icons.dark_mode : Icons.light_mode;
  }

  String getText() {
    return (_themeData == dark) ? 'Dark' : 'Light';
  }
}
