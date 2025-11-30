import 'package:flutter/material.dart';

class ApplicationThemeManager {
  static ThemeData lightThemeData = ThemeData(
    appBarTheme: AppBarTheme(backgroundColor: Colors.transparent),
    scaffoldBackgroundColor: Colors.transparent,
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: Color(0xFF242424),
      type: BottomNavigationBarType.fixed,
      selectedItemColor: Color(0xFF242424),
      showUnselectedLabels: false,
      unselectedItemColor: Color(0xFFF8F8F8),
      selectedIconTheme: IconThemeData(size: 35, color: Color(0xFF242424)),
      unselectedIconTheme: IconThemeData(size: 25, color: Color(0xFFF8F8F8)),
    ),
    textTheme: TextTheme(
      titleLarge: TextStyle(
        fontSize: 30,
        color: Colors.black87,
        fontWeight: FontWeight.bold,
        fontFamily: "El Messiri",
      ),
      bodyLarge: TextStyle(
        fontSize: 25,
        color: Colors.black87,
        fontWeight: FontWeight.w500,
        fontFamily: "El Messiri",
      ),
      bodyMedium: TextStyle(
        fontSize: 25,
        color: Colors.black87,
        fontWeight: FontWeight.w400,
        fontFamily: "El Messiri",
      ),
      bodySmall: TextStyle(
        fontSize: 20,
        color: Colors.black87,
        fontWeight: FontWeight.w400,
        fontFamily: "El Messiri",
      ),
      displaySmall: TextStyle(
        fontSize: 16,
        color: Colors.black87,
        fontWeight: FontWeight.w400,
        fontFamily: "El Messiri",
      ),
    ),
  );
}
