// lib/theme/app_theme.dart

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  AppColors._();

  static const background   = Color(0xFF08080F);
  static const surface      = Color(0xFF111119);
  static const surfaceUp    = Color(0xFF1C1C27);
  static const border       = Color(0xFF242433);
  static const borderLight  = Color(0xFF2E2E42);

  static const gold         = Color(0xFFE8C97A);
  static const goldGlow     = Color(0x33E8C97A);
  static const goldDim      = Color(0xFF8A7545);

  static const textPrimary  = Color(0xFFF4F3FA);
  static const textSecond   = Color(0xFF8888A8);
  static const textMuted    = Color(0xFF3E3E58);

  static const heart        = Color(0xFFFF6B8A);
}

class AppTheme {
  AppTheme._();

  static ThemeData get dark {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: const ColorScheme.dark(
        background: AppColors.background,
        surface: AppColors.surface,
        primary: AppColors.gold,
        onPrimary: AppColors.background,
        onSurface: AppColors.textPrimary,
      ),
      textTheme: GoogleFonts.cormorantTextTheme().apply(
        bodyColor: AppColors.textPrimary,
        displayColor: AppColors.textPrimary,
      ),
    );
  }
}
