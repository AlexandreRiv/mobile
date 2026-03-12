import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  // --- Couleurs ---
  static const Color primaryColor = Color(0xFFCC0000); // rouge Pokémon
  static const Color accentColor = Color(0xFFFFCB05);  // jaune Pokémon

  // --- Thème clair ---
  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorSchemeSeed: primaryColor,
    appBarTheme: const AppBarTheme(
      backgroundColor: primaryColor,
      foregroundColor: Colors.white,
      elevation: 2,
    ),
    scaffoldBackgroundColor: const Color(0xFFF5F5F5),
  );

  // --- Thème sombre ---
  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorSchemeSeed: primaryColor,
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF1A1A1A),
      foregroundColor: Colors.white,
      elevation: 2,
    ),
    scaffoldBackgroundColor: const Color(0xFF121212),
  );
}

