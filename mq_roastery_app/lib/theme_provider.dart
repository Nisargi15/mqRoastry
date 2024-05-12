import 'package:flutter/material.dart';
import "package:mq_roastery_app/themes.dart";
import 'package:mq_roastery_app/app.dart'; // Import app.dart to access navigatorKey

class ThemeProvider with ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system; // Default to system theme

  ThemeMode getThemeMode() => _themeMode;

  void setThemeMode(ThemeMode themeMode) {
    _themeMode = themeMode;
    notifyListeners();
  }

  ThemeData getTheme() {
    if (_themeMode == ThemeMode.light) return lightTheme;
    if (_themeMode == ThemeMode.dark) return darkTheme;
     if (navigatorKey.currentContext == null) {
    return lightTheme; // or darkTheme based on your preference or a saved preference
  }
    return MediaQuery.of(navigatorKey.currentContext!).platformBrightness == Brightness.light // Access navigatorKey from app.dart
        ? lightTheme
        : darkTheme;
  }
}