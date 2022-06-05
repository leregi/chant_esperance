import 'package:chant_esperance/utils/dark_theme_preference.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class GlobalStateProvider with ChangeNotifier {
  DarkThemePreference darkThemePreference = DarkThemePreference();

  bool _darkTheme = false;

  bool get darkTheme => _darkTheme;

  set darkTheme(bool value) {
    _darkTheme = value;
    darkThemePreference.setDarkTheme(value);
    notifyListeners();
  }
}
