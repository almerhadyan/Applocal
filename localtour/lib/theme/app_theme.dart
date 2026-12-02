import 'package:flutter/material.dart';

const Color ink = Color(0xFF33241D);
const Color burntOrange = Color(0xFFC65D2E);
const Color pumpkin = Color(0xFFE58B45);
const Color cream = Color(0xFFFFF8F0);
const Color muted = Color(0xFF85766C);

class AppTheme {
  static ThemeData get light => ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: cream,
    colorScheme: ColorScheme.fromSeed(
      seedColor: burntOrange,
      primary: burntOrange,
      surface: cream,
    ),
    textTheme: const TextTheme(
      headlineSmall: TextStyle(
        color: ink,
        fontSize: 26,
        fontWeight: FontWeight.w800,
        height: 1.15,
      ),
      titleLarge: TextStyle(
        color: ink,
        fontSize: 20,
        fontWeight: FontWeight.w800,
      ),
      titleMedium: TextStyle(
        color: ink,
        fontSize: 16,
        fontWeight: FontWeight.w700,
      ),
      bodyMedium: TextStyle(color: muted, height: 1.5),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Color(0xFFF0E8DE)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: burntOrange, width: 1.5),
      ),
    ),
  );
}
