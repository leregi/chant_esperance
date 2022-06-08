import 'dart:ffi';

import 'package:chant_esperance/utils/global_preference.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class GlobalStateProvider with ChangeNotifier {
  GlobalPreference globalPreference = GlobalPreference();

  bool _darkTheme = false;
  double _customFontSize = 14.5;

  // double get customeFontSize => _customFontSize;
  bool get darkTheme => _darkTheme;

  double get customFontSize => _customFontSize;

  set customFontSize(double value) {
    _customFontSize = value;
    globalPreference.setThemeFontSize(value);
    notifyListeners();
  }

  set darkTheme(bool value) {
    _darkTheme = value;
    globalPreference.setDarkTheme(value);
    notifyListeners();
  }
}
