import 'package:flutter/material.dart';

/// Etalem brand palette, pulled straight from the wireframes.
class AppColors {
  AppColors._();

  static const Color primary = Color(0xFFE6117A); // brand pink/magenta
  static const Color primaryLight = Color(0xFFFCE4EF); // pale pink fill
  static const Color background = Color(0xFF141416); // dark canvas behind cards
  static const Color card = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF1A1A1E);
  static const Color textSecondary = Color(0xFF6F6F76);
  static const Color textMuted = Color(0xFF9A9AA1);
  static const Color border = Color(0xFFE3E3E7);
  static const Color borderSelected = primary;
  static const Color trackInactive = Color(0xFFF0E4EA);
}

class AppTheme {
  AppTheme._();

  static ThemeData get theme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        primary: AppColors.primary,
        brightness: Brightness.light,
      ),
      fontFamily: 'Roboto',
      textTheme: const TextTheme(
        headlineSmall: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
          height: 1.25,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          color: AppColors.textSecondary,
          height: 1.4,
        ),
        labelLarge: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
      ),
    );
  }
}
