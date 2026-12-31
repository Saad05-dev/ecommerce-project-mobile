import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme {
    final poppins = GoogleFonts.poppins().fontFamily;
    // preload common weights used across the auth screens
    GoogleFonts.poppins(fontWeight: FontWeight.w500);
    GoogleFonts.poppins(fontWeight: FontWeight.w600);

    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.surface,
      fontFamily: poppins,
      colorScheme: const ColorScheme.light(
        primary: AppColors.primary,
        onPrimary: AppColors.onPrimary,
        surface: AppColors.surface,
        onSurface: AppColors.onSurface,
        error: AppColors.error,
      ),
    );
  }
}
