import 'package:flutter/material.dart';

class SenalVialTheme {
  static const Color primaryAmber = Color(0xFFF59E0B); // Amarillo vial preventivo
  static const Color darkAsphalt = Color(0xFF1E293B);  // Gris oscuro operativo
  static const Color regulatoryBlue = Color(0xFF1D4ED8); // Azul informativo
  static const Color surfaceLight = Color(0xFFF8FAFC);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryAmber,
        primary: darkAsphalt,
        secondary: primaryAmber,
        tertiary: regulatoryBlue,
        surface: surfaceLight,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: darkAsphalt,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 2,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryAmber,
          foregroundColor: darkAsphalt,
          textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}