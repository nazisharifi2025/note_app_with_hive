import 'package:flutter/material.dart';
import 'package:note_app_with_hive/pages/theme/dark_mode.dart';
import 'package:note_app_with_hive/pages/theme/light_mode.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeData _themeData = lightMode;
  ThemeData get themedata => _themeData;
  bool get isDarkMode => _themeData == darkMode;
  set themeData(ThemeData themeData) {
    _themeData = themeData;
    notifyListeners();
  }

  void toggelTheme() {
    if (_themeData == lightMode) {
      _themeData = darkMode;
    } else {
      _themeData = lightMode;
    }
    notifyListeners();
  }
  // void toggelTheme() {
  //   if (_themeData == lightMode) {
  //     _themeData = darkMode;
  //   } else {
  //     _themeData = lightMode;
  //   }
  //   notifyListeners();
  // }
  // void toggelTheme() {
  //   if (_themeData == lightMode) {
  //     _themeData = darkMode;
  //   } else {
  //     _themeData = lightMode;
  //   }
  //   notifyListeners();
  // }
}
