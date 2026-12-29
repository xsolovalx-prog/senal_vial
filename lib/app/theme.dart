import 'package:flutter/material.dart';

/// Sistema visual corporativo de **Señal Vial** basado en Material 3.
///
/// Define la paleta de alto contraste pensada para uso en terreno (ámbar vial,
/// gris asfalto y azul informativo) y estilos base de botones y formularios.
class SenalVialTheme {
  /// Color de acento preventivo para acciones principales y llamados a la acción.
  static const Color primaryAmber = Color(0xFFF59E0B); // Amarillo vial preventivo

  /// Color estructural primario para barras de navegación y tipografía de alto contraste.
  static const Color darkAsphalt = Color(0xFF1E293B);  // Gris oscuro operativo

  /// Color complementario para elementos informativos y de referencia.
  static const Color regulatoryBlue = Color(0xFF1D4ED8); // Azul informativo

  /// Color de fondo claro para mantener legibilidad en exteriores.
  static const Color surfaceLight = Color(0xFFF8FAFC);

  /// Tema claro principal aplicado globalmente en [MaterialApp].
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