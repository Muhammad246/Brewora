import 'package:flutter/material.dart';

/// Centralized application constants for Brewora coffee application.
class AppConstants {
  AppConstants._();

  // Application Identity
  static const String appName = 'Brewora';
  static const String tagline = 'Good days begin with a better brew.';
  static const String currency = 'PKR';
  static const String currencySymbol = 'Rs.';

  /// Formats integer amount into PKR currency string with thousands separators (e.g., "Rs. 2,220").
  static String formatCurrency(int amount) {
    final reg = RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))');
    return '$currencySymbol ${amount.toString().replaceAllMapped(reg, (Match m) => '${m[1]},')}';
  }

  // Color Palette
  static const Color espresso = Color(0xFF38251C);
  static const Color mocha = Color(0xFF805437);
  static const Color caramel = Color(0xFFC99A6B);
  static const Color cream = Color(0xFFF8F2E8);
  static const Color sageGreen = Color(0xFF667B59);

  // Additional Supporting Colors
  static const Color backgroundLight = Color(0xFFFAF7F2);
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF2C1A14);
  static const Color textSecondary = Color(0xFF6E5D54);
  static const Color errorRed = Color(0xFFD32F2F);

  // Padding & Spacing
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double borderRadiusMedium = 12.0;
  static const double borderRadiusLarge = 20.0;
}
