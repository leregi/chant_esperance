import 'package:flutter/material.dart';

class Styles {
  static ThemeData themeData(bool isDarkTheme, BuildContext context) {
    return ThemeData(
      primaryColor: isDarkTheme ? Colors.black : Colors.white,
      scaffoldBackgroundColor: isDarkTheme ? const Color(0xFF121212) : Colors.white,
      brightness: isDarkTheme ? Brightness.dark : Brightness.light,
      fontFamily: 'FairPlay',
      appBarTheme: AppBarTheme(
        elevation: 0.0,
        backgroundColor: isDarkTheme ? const Color(0xFF121212) : Colors.white,
        foregroundColor: isDarkTheme ? Colors.white : Colors.black,
        iconTheme: IconThemeData(
          color: isDarkTheme ? Colors.white : Colors.black,
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: isDarkTheme ? const Color(0xFF121212) : Colors.white,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
      ),
      cardColor: isDarkTheme ? const Color(0xFF1E1E1E) : Colors.white,
      dividerColor: isDarkTheme ? Colors.grey[800] : Colors.grey[200],
      colorScheme: isDarkTheme
          ? const ColorScheme.dark(
              primary: Colors.white,
              secondary: Color(0xFFE0A639),
            )
          : const ColorScheme.light(
              primary: Colors.black,
              secondary: Color(0xFFE0A639),
            ),
    );
  }
}
