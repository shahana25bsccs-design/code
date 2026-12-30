import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Typography definitions for THIRUVILA.
///
/// Uses a regal serif face for display and heading styles paired with a clean,
/// readable default sans-serif face for body and control labels.
abstract final class AppTextStyles {
  static const String displayFontFamily = 'serif';

  static TextTheme get lightTextTheme => _buildTextTheme(
    primary: AppColors.textPrimaryLight,
    secondary: AppColors.textSecondaryLight,
  );

  static TextTheme get darkTextTheme => _buildTextTheme(
    primary: AppColors.textPrimaryDark,
    secondary: AppColors.textSecondaryDark,
  );

  /// Title style used in AppBars and prominent section headers.
  static TextStyle appBarTitle(Color color) => TextStyle(
    fontFamily: displayFontFamily,
    fontSize: 20,
    fontWeight: FontWeight.w700,
    letterSpacing: 1.2,
    color: color,
  );

  /// Text style used on primary and secondary buttons.
  static const TextStyle button = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.6,
  );

  static TextTheme _buildTextTheme({
    required Color primary,
    required Color secondary,
  }) {
    return TextTheme(
      displayLarge: TextStyle(
        fontFamily: displayFontFamily,
        fontSize: 40,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.5,
        height: 1.15,
        color: primary,
      ),
      displayMedium: TextStyle(
        fontFamily: displayFontFamily,
        fontSize: 32,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.4,
        height: 1.2,
        color: primary,
      ),
      displaySmall: TextStyle(
        fontFamily: displayFontFamily,
        fontSize: 26,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.3,
        height: 1.25,
        color: primary,
      ),
      headlineLarge: TextStyle(
        fontFamily: displayFontFamily,
        fontSize: 24,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.3,
        height: 1.25,
        color: primary,
      ),
      headlineMedium: TextStyle(
        fontFamily: displayFontFamily,
        fontSize: 21,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.25,
        height: 1.3,
        color: primary,
      ),
      headlineSmall: TextStyle(
        fontFamily: displayFontFamily,
        fontSize: 18,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.2,
        height: 1.3,
        color: primary,
      ),
      titleLarge: TextStyle(
        fontFamily: displayFontFamily,
        fontSize: 19,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.2,
        height: 1.3,
        color: primary,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.15,
        height: 1.35,
        color: primary,
      ),
      titleSmall: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.15,
        height: 1.35,
        color: secondary,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.15,
        height: 1.5,
        color: primary,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.15,
        height: 1.45,
        color: primary,
      ),
      bodySmall: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.2,
        height: 1.4,
        color: secondary,
      ),
      labelLarge: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.5,
        color: primary,
      ),
      labelMedium: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.4,
        color: secondary,
      ),
      labelSmall: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.5,
        color: secondary,
      ),
    );
  }
}
