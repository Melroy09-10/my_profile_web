import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';

class AppTheme {
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    primaryColor: AppColors.primary,
    scaffoldBackgroundColor: AppColors.darkBg,
    cardColor: AppColors.darkCard,
    dialogBackgroundColor: AppColors.darkBg,
    textTheme: GoogleFonts.poppinsTextTheme(ThemeData.dark().textTheme)
        .copyWith(
          displayLarge: GoogleFonts.poppins(
            color: AppColors.textPrimaryDark,
            fontWeight: FontWeight.bold,
          ),
          bodyLarge: GoogleFonts.poppins(color: AppColors.textPrimaryDark),
          bodyMedium: GoogleFonts.poppins(color: AppColors.textSecondaryDark),
        ),
    colorScheme: const ColorScheme.dark(
      primary: AppColors.primary,
      secondary: AppColors.secondary,
      surface: AppColors.darkCard,
      onSurface: AppColors.textPrimaryDark,
      background: AppColors.darkBg,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.darkCard,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
    ),
  );

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    primaryColor: AppColors.primary,
    scaffoldBackgroundColor: AppColors.lightBg,
    cardColor: AppColors.lightCard,
    dialogBackgroundColor: AppColors.lightBg,
    textTheme: GoogleFonts.poppinsTextTheme(ThemeData.light().textTheme)
        .copyWith(
          displayLarge: GoogleFonts.poppins(
            color: AppColors.textPrimaryLight,
            fontWeight: FontWeight.bold,
          ),
          bodyLarge: GoogleFonts.poppins(color: AppColors.textPrimaryLight),
          bodyMedium: GoogleFonts.poppins(color: AppColors.textSecondaryLight),
        ),
    colorScheme: const ColorScheme.light(
      primary: AppColors.primary,
      secondary: AppColors.secondary,
      surface: AppColors.lightCard,
      onSurface: AppColors.textPrimaryLight,
      background: AppColors.lightBg,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.lightCard,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
    ),
  );
}
