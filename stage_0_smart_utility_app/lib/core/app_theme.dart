import 'package:flutter/material.dart';
import 'constants/app_colors.dart';

/// AppTheme class defines the overall theme of the application.

class AppTheme {
  AppTheme._();   // Private constructor to prevent instantiation

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,

      // Define the color scheme for our brand seed
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primaryIndigo,
        primary: AppColors.primaryIndigo,
        surface: AppColors.backgroundSlate,
        onSurface: AppColors.textDark,
        error: AppColors.errorRred,
      ),
      
       // Global Text Styling
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          color: AppColors.textDark,
          fontWeight: FontWeight.bold,
          fontSize: 24,
        ),
        
        bodyLarge: TextStyle(
          color: AppColors.textDark,
          fontSize: 16,
        ),
        
        bodyMedium: TextStyle(
          color: AppColors.textGrey,
          fontSize: 14,
        ),
      ),

      // Input Field Theme
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surfaceWhite,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.textGrey),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.textGrey.withValues(alpha: 0.3)),
        ),
        focusedBorder: OutlineInputBorder (
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.primaryIndigo, width: 2),
        ),
      ),
      
      // Card Style
      cardTheme: CardThemeData(
        color: AppColors.surfaceWhite,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
}