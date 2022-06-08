// ignore_for_file: constant_identifier_names

import 'package:shared_preferences/shared_preferences.dart';

class GlobalPreference {
  static const THEME_STATUS = "THEMESTATUS";
  static const THEME_FONT_SIZE = "THEME_FONT_SIZE";

  setDarkTheme(bool value) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setBool(THEME_STATUS, value);
  }

  setThemeFontSize(double value) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setDouble(THEME_FONT_SIZE, value);
  }

  Future<bool> getTheme() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool(THEME_STATUS) ?? false;
  }

  Future<double> getThemeFontSize() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getDouble(THEME_FONT_SIZE) ?? 14.0;
  }
}
