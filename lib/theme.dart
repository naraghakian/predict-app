import 'package:flutter/material.dart';

ThemeData buildPredictTheme() {
  const navy = Color(0xFF0B2545);
  const lightPurple = Color(0xFF8A7BFF);
  return ThemeData(
    primaryColor: navy,
    colorScheme: ColorScheme.fromSeed(
      seedColor: lightPurple,
      primary: navy,
      secondary: lightPurple,
      surface: Colors.white,
    ),
    scaffoldBackgroundColor: const Color(0xFFF6F8FB),
    appBarTheme: const AppBarTheme(
      backgroundColor: navy,
      elevation: 0,
      centerTitle: true,
    ),
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: navy,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
    textTheme: const TextTheme(
      titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
      bodyMedium: TextStyle(fontSize: 15),
      bodySmall: TextStyle(fontSize: 13, color: Colors.black87),
    ),
  );
}
