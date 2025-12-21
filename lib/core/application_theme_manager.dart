import 'package:flutter/material.dart';

class ApplicationThemeManager {
  static const Color primaryColor = Color(0xFF242424);
  static const Color primaryDarkColor = Color(0xffFACC1D);
  static ThemeData lightThemeData = ThemeData(
    primaryColor: primaryColor,
    appBarTheme: const AppBarTheme(backgroundColor: Colors.transparent),
    scaffoldBackgroundColor: Colors.transparent,
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Color(0xFFB7935F),
      // لون الباكجراوند
      type: BottomNavigationBarType.fixed,
      selectedItemColor: Color(0xFF242424),
      showUnselectedLabels: false,
      unselectedItemColor: primaryColor,
      selectedIconTheme: IconThemeData(size: 35, color: Color(0xFF242424)),
      unselectedIconTheme: IconThemeData(size: 25, color: Color(0xFFF8F8F8)),
    ),
    textTheme: const TextTheme(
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
    dividerColor: primaryColor,
  );
  static ThemeData darkThemeData = ThemeData(
    primaryColor: primaryColor,
    appBarTheme: AppBarTheme(backgroundColor: Colors.transparent),
    scaffoldBackgroundColor: Colors.transparent,
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Color(0xFF141A2E),
      type: BottomNavigationBarType.fixed,
      selectedItemColor: primaryDarkColor,
      showUnselectedLabels: false,
      unselectedItemColor: primaryDarkColor,
      selectedIconTheme: IconThemeData(size: 35, color: primaryDarkColor),
      unselectedIconTheme: IconThemeData(size: 25, color: Color(0xFFF8F8F8)),
    ),
    textTheme: const TextTheme(
      titleLarge: TextStyle(
        fontSize: 30,
        color: Colors.white,
        fontWeight: FontWeight.bold,
        fontFamily: "El Messiri",
      ),
      bodyLarge: TextStyle(
        fontSize: 25,
        color: Colors.white,
        fontWeight: FontWeight.w500,
        fontFamily: "El Messiri",
      ),
      bodyMedium: TextStyle(
        fontSize: 25,
        color: Colors.white,
        fontWeight: FontWeight.w400,
        fontFamily: "El Messiri",
      ),
      bodySmall: TextStyle(
        fontSize: 20,
        color: Colors.white,
        fontWeight: FontWeight.w400,
        fontFamily: "El Messiri",
      ),
      displaySmall: TextStyle(
        fontSize: 16,
        color: Colors.white,
        fontWeight: FontWeight.w400,
        fontFamily: "El Messiri",
      ),
    ),
    dividerColor: primaryDarkColor,
  );
}
