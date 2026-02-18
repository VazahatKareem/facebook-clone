import 'package:flutter/material.dart';

class AppTheme {
  static const Color facebookBlue = Color(0xFF1877F2);
  static const Color bgGray = Color(0xFFF0F2F5);
  static const Color darkBg = Color(0xFF18191A);
  static const Color darkSurface = Color(0xFF242526);

  static final ThemeData lightTheme = ThemeData(
    primaryColor: facebookBlue,
    scaffoldBackgroundColor: bgGray,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      elevation: 0,
      iconTheme: IconThemeData(color: Colors.black),
      titleTextStyle: TextStyle(
        color: facebookBlue,
        fontSize: 28,
        fontWeight: FontWeight.bold,
      ),
    ),
    colorScheme: ColorScheme.fromSeed(
      seedColor: facebookBlue,
      surface: Colors.white,
    ),
    useMaterial3: true,
  );

  static final ThemeData darkTheme = ThemeData(
    primaryColor: facebookBlue,
    scaffoldBackgroundColor: darkBg,
    appBarTheme: const AppBarTheme(
      backgroundColor: darkSurface,
      elevation: 0,
      iconTheme: IconThemeData(color: Colors.white),
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 28,
        fontWeight: FontWeight.bold,
      ),
    ),
    colorScheme: const ColorScheme.dark(
      primary: facebookBlue,
      surface: darkSurface,
    ),
    useMaterial3: true,
  );
}
