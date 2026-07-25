import 'package:flutter/material.dart';

class AppTheme {
  // Colors
  static const Color background = Color(0xFFF5F8F7); // Grigio chiarissimo caldo
  static const Color dark = Color(0xFF18363B); // Blu petrolio
  static const Color aqua = Color(0xFF72BEC1); // Acqua
  static const Color accentGreen = Color(0xFF5FA599); // Verde acqua
  static const Color lightGray = Color(0xFFEEF1F0); // Grigio chiarissimo per card
  static const Color textSecondary = Color(0xFF708387); // Grigio per testi secondari
  static const Color success = Color(0xFF6BA587); // Verde per stato OK

  static ThemeData lightTheme() {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: aqua,
        brightness: Brightness.light,
      ),
      fontFamily: 'Arial',
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          color: dark,
          fontSize: 32,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.5, // Spaziatura elegante per il brand
        ),
        headlineLarge: TextStyle(
          color: dark,
          fontSize: 28,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.5,
        ),
        headlineMedium: TextStyle(
          color: dark,
          fontSize: 24,
          fontWeight: FontWeight.w600,
        ),
        headlineSmall: TextStyle(
          color: dark,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
        titleLarge: TextStyle(
          color: dark,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
        bodyLarge: TextStyle(
          color: dark,
          fontSize: 16,
          fontWeight: FontWeight.w400,
        ),
        bodyMedium: TextStyle(
          color: textSecondary,
          fontSize: 14,
          fontWeight: FontWeight.w400,
        ),
        bodySmall: TextStyle(
          color: textSecondary,
          fontSize: 12,
          fontWeight: FontWeight.w400,
        ),
        labelLarge: TextStyle(
          color: dark,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
