import 'package:flutter/material.dart';

import '../constants/app_constants.dart';

/// Centralized Material 3 Theme for Brewora Application.
class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme {
    final colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: AppConstants.espresso,
      onPrimary: AppConstants.cream,
      primaryContainer: AppConstants.caramel,
      onPrimaryContainer: AppConstants.espresso,
      secondary: AppConstants.mocha,
      onSecondary: Colors.white,
      secondaryContainer: AppConstants.cream,
      onSecondaryContainer: AppConstants.espresso,
      tertiary: AppConstants.sageGreen,
      onTertiary: Colors.white,
      error: AppConstants.errorRed,
      onError: Colors.white,
      surface: AppConstants.surfaceWhite,
      onSurface: AppConstants.textPrimary,
      surfaceContainerHighest: AppConstants.cream,
      onSurfaceVariant: AppConstants.textSecondary,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppConstants.backgroundLight,
      fontFamily: null, // Default system font suitable for university project
      appBarTheme: const AppBarTheme(
        backgroundColor: AppConstants.espresso,
        foregroundColor: AppConstants.cream,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontSize: 20.0,
          fontWeight: FontWeight.bold,
          color: AppConstants.cream,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppConstants.espresso,
          foregroundColor: AppConstants.cream,
          minimumSize: const Size(double.infinity, 50.0),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              AppConstants.borderRadiusMedium,
            ),
          ),
          textStyle: const TextStyle(
            fontSize: 16.0,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppConstants.espresso,
          side: const BorderSide(color: AppConstants.espresso, width: 1.5),
          minimumSize: const Size(double.infinity, 50.0),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              AppConstants.borderRadiusMedium,
            ),
          ),
          textStyle: const TextStyle(
            fontSize: 16.0,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      cardTheme: CardThemeData(
        color: AppConstants.surfaceWhite,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.borderRadiusLarge),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppConstants.surfaceWhite,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppConstants.paddingMedium,
          vertical: AppConstants.paddingMedium,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
          borderSide: const BorderSide(color: AppConstants.caramel),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
          borderSide: BorderSide(
            color: AppConstants.caramel.withValues(alpha: 0.5),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
          borderSide: const BorderSide(
            color: AppConstants.espresso,
            width: 2.0,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
          borderSide: const BorderSide(color: AppConstants.errorRed),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
          borderSide: const BorderSide(
            color: AppConstants.errorRed,
            width: 2.0,
          ),
        ),
        labelStyle: const TextStyle(color: AppConstants.textSecondary),
        hintStyle: TextStyle(
          color: AppConstants.textSecondary.withValues(alpha: 0.7),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppConstants.cream,
        selectedColor: AppConstants.espresso,
        secondarySelectedColor: AppConstants.espresso,
        labelStyle: const TextStyle(color: AppConstants.textPrimary),
        secondaryLabelStyle: const TextStyle(color: AppConstants.cream),
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
        ),
      ),
    );
  }
}
