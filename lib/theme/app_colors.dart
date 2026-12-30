import 'package:flutter/material.dart';

/// Centralized color palette for the THIRUVILA traditional Indian theme.
///
/// Built around deep maroon, royal gold, warm cream, and pure white.
abstract final class AppColors {
  // Core brand colors — Deep Maroon
  static const Color maroon = Color(0xFF5B0F1A);
  static const Color maroonDark = Color(0xFF3E0810);
  static const Color maroonLight = Color(0xFF7D1E2C);
  static const Color maroonSoft = Color(0xFFF2E2E4);

  // Core accent colors — Royal Gold
  static const Color gold = Color(0xFFC9A227);
  static const Color goldBright = Color(0xFFE0BD52);
  static const Color goldDark = Color(0xFF9A7612);
  static const Color goldSoft = Color(0xFFF5E9C3);
  static const Color goldBorder = Color(0xFFD8BE6C);

  // Core neutral colors — Cream & White
  static const Color cream = Color(0xFFFBF6EC);
  static const Color creamWarm = Color(0xFFF3EAD8);
  static const Color creamBorder = Color(0xFFE4D5BC);
  static const Color white = Color(0xFFFFFFFF);

  // Dark mode surfaces (deep maroon-tinted charcoal)
  static const Color darkBackground = Color(0xFF170B0D);
  static const Color darkSurface = Color(0xFF231114);
  static const Color darkSurfaceElevated = Color(0xFF2E171B);
  static const Color darkBorder = Color(0xFF4F2B30);

  // Text colors
  static const Color textPrimaryLight = Color(0xFF2A1215);
  static const Color textSecondaryLight = Color(0xFF6B534E);
  static const Color textPrimaryDark = Color(0xFFF8F1E4);
  static const Color textSecondaryDark = Color(0xFFCBBBA4);

  // Semantic colors harmonized with the palette
  static const Color success = Color(0xFF2E6B47);
  static const Color warning = Color(0xFFB87A14);
  static const Color error = Color(0xFFA61C28);
  static const Color errorDark = Color(0xFFE57373);
}
