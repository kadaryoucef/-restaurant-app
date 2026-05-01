import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return _buildTheme(
      Brightness.light,
      AppColors.primary,
      AppColors.onPrimary,
      AppColors.background,
      AppColors.onBackground,
      AppColors.surface,
      AppColors.onSurface,
    );
  }

  static ThemeData get darkTheme {
    return _buildTheme(
      Brightness.dark,
      AppColors.primary,
      AppColors.onPrimary,
      AppColors.darkBackground,
      AppColors.darkOnBackground,
      AppColors.darkSurface,
      AppColors.darkOnSurface,
    );
  }

  static ThemeData _buildTheme(
    Brightness brightness,
    Color primary,
    Color onPrimary,
    Color background,
    Color onBackground,
    Color surface,
    Color onSurface,
  ) {
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primary,
        brightness: brightness,
        primary: primary,
        onPrimary: onPrimary,
        surface: surface,
        onSurface: onSurface,
        background: background,
        onBackground: onBackground,
        error: AppColors.error,
      ),
      textTheme: GoogleFonts.interTextTheme().copyWith(
        displayLarge: GoogleFonts.plusJakartaSans(
          fontWeight: FontWeight.w900,
          color: onBackground,
        ),
        displayMedium: GoogleFonts.plusJakartaSans(
          fontWeight: FontWeight.w700,
          color: onBackground,
        ),
        headlineLarge: GoogleFonts.plusJakartaSans(
          fontWeight: FontWeight.w900,
          color: onBackground,
        ),
        headlineMedium: GoogleFonts.plusJakartaSans(
          fontWeight: FontWeight.w700,
          color: onBackground,
        ),
        titleLarge: GoogleFonts.plusJakartaSans(
          fontWeight: FontWeight.w700,
          color: onBackground,
        ),
        bodyLarge: GoogleFonts.inter(
          fontWeight: FontWeight.w400,
          color: onBackground,
        ),
        bodyMedium: GoogleFonts.inter(
          fontWeight: FontWeight.w400,
          color: onBackground,
        ),
      ),
      scaffoldBackgroundColor: background,
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        shape: const CraveCardShape(),
      ),
    );
  }
}

class CraveCardShape extends RoundedRectangleBorder {
  const CraveCardShape()
      : super(
          borderRadius: const BorderRadius.only(
            topRight: Radius.circular(48),
            bottomLeft: Radius.circular(48),
            topLeft: Radius.circular(24),
            bottomRight: Radius.circular(24),
          ),
        );
}
