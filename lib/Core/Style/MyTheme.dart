import 'package:flutter/material.dart';

class MyTheme {
  static ThemeMode themeMode = ThemeMode.light;
  static Color lightPrimary = const Color(0xFF5D9CEC);
  static Color darkPrimary = const Color(0xFF5D9CEC);

  static ThemeData lightTheme = ThemeData(
    scaffoldBackgroundColor: const Color(0xFFDFECDB),
    primaryColor: const Color(0xFF5D9CEC),
    canvasColor: Colors.white,
    appBarTheme: AppBarTheme(backgroundColor: Color(0xFF5D9CEC)),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
        elevation: 0,
        backgroundColor: Colors.transparent,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        selectedIconTheme: IconThemeData(color: lightPrimary, size: 30),
        unselectedIconTheme: IconThemeData(color: Colors.grey, size: 30)),
    textTheme: const TextTheme(
        titleLarge: TextStyle(
          fontSize: 30.0,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
        bodyLarge: TextStyle(
          fontSize: 30,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
        bodyMedium: TextStyle(
          fontSize: 20,
          color: Color(0xFF5D9CEC),
        ),
        bodySmall: TextStyle(
            fontSize: 14, color: Colors.black, fontWeight: FontWeight.bold)),
  );
}