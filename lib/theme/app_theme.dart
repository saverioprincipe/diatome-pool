import 'package:flutter/material.dart';

abstract final class AppColors {
  static const navy = Color(0xFF071A46);
  static const blue = Color(0xFF1264D9);
  static const sky = Color(0xFF65BDF5);
  static const cyan = Color(0xFF31AEEA);
  static const background = Color(0xFFF5F8FC);
  static const success = Color(0xFF20B96B);
  static const secondary = Color(0xFF7886A2);
  static const border = Color(0xFFE5ECF4);
  static const softBlue = Color(0xFFEAF3FF);
  static const softGreen = Color(0xFFEAF8F0);
}

abstract final class AppTheme {
  // Color getters used throughout the app
  static const textSecondary = AppColors.secondary;
  static const lightGray = Color(0xFFF0F2F5);
  static const aqua = AppColors.cyan;
  static const dark = AppColors.navy;
  static const success = AppColors.success;

  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.blue,
        brightness: Brightness.light,
      ),
      textTheme: const TextTheme(
        headlineSmall: TextStyle(
          color: AppColors.navy,
          fontSize: 22,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.35,
        ),
        titleLarge: TextStyle(
          color: AppColors.navy,
          fontSize: 18,
          fontWeight: FontWeight.w700,
        ),
        bodyLarge: TextStyle(
          color: AppColors.navy,
          fontSize: 16,
        ),
        bodyMedium: TextStyle(
          color: AppColors.secondary,
          fontSize: 14,
        ),
      ),
    );
  }
}
