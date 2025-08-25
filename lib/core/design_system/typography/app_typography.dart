import 'package:flutter/material.dart';
import '../colors/app_colors.dart';

/// Enterprise-level typography system following Material Design 3 guidelines
/// Provides consistent text styles across the entire application
class AppTypography {
  AppTypography._(); // Private constructor

  // ===== FONT FAMILIES =====
  static const String primaryFontFamily =
      'Inter'; // Will fallback to system font
  static const String secondaryFontFamily = 'Roboto';
  static const String monoFontFamily = 'JetBrains Mono';

  // ===== FONT WEIGHTS =====
  static const FontWeight thin = FontWeight.w100;
  static const FontWeight light = FontWeight.w300;
  static const FontWeight regular = FontWeight.w400;
  static const FontWeight medium = FontWeight.w500;
  static const FontWeight semiBold = FontWeight.w600;
  static const FontWeight bold = FontWeight.w700;
  static const FontWeight extraBold = FontWeight.w800;
  static const FontWeight black = FontWeight.w900;

  // ===== DISPLAY STYLES (Large headings) =====
  static const TextStyle displayLarge = TextStyle(
    fontFamily: primaryFontFamily,
    fontSize: 57.0,
    fontWeight: regular,
    letterSpacing: -0.25,
    height: 1.12,
    color: AppColors.onSurface,
  );

  static const TextStyle displayMedium = TextStyle(
    fontFamily: primaryFontFamily,
    fontSize: 45.0,
    fontWeight: regular,
    letterSpacing: 0.0,
    height: 1.16,
    color: AppColors.onSurface,
  );

  static const TextStyle displaySmall = TextStyle(
    fontFamily: primaryFontFamily,
    fontSize: 36.0,
    fontWeight: regular,
    letterSpacing: 0.0,
    height: 1.22,
    color: AppColors.onSurface,
  );

  // ===== HEADLINE STYLES =====
  static const TextStyle headlineLarge = TextStyle(
    fontFamily: primaryFontFamily,
    fontSize: 32.0,
    fontWeight: regular,
    letterSpacing: 0.0,
    height: 1.25,
    color: AppColors.onSurface,
  );

  static const TextStyle headlineMedium = TextStyle(
    fontFamily: primaryFontFamily,
    fontSize: 28.0,
    fontWeight: regular,
    letterSpacing: 0.0,
    height: 1.29,
    color: AppColors.onSurface,
  );

  static const TextStyle headlineSmall = TextStyle(
    fontFamily: primaryFontFamily,
    fontSize: 24.0,
    fontWeight: regular,
    letterSpacing: 0.0,
    height: 1.33,
    color: AppColors.onSurface,
  );

  // ===== TITLE STYLES =====
  static const TextStyle titleLarge = TextStyle(
    fontFamily: primaryFontFamily,
    fontSize: 22.0,
    fontWeight: regular,
    letterSpacing: 0.0,
    height: 1.27,
    color: AppColors.onSurface,
  );

  static const TextStyle titleMedium = TextStyle(
    fontFamily: primaryFontFamily,
    fontSize: 16.0,
    fontWeight: medium,
    letterSpacing: 0.15,
    height: 1.5,
    color: AppColors.onSurface,
  );

  static const TextStyle titleSmall = TextStyle(
    fontFamily: primaryFontFamily,
    fontSize: 14.0,
    fontWeight: medium,
    letterSpacing: 0.1,
    height: 1.43,
    color: AppColors.onSurface,
  );

  // ===== BODY STYLES =====
  static const TextStyle bodyLarge = TextStyle(
    fontFamily: primaryFontFamily,
    fontSize: 16.0,
    fontWeight: regular,
    letterSpacing: 0.5,
    height: 1.5,
    color: AppColors.onSurface,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontFamily: primaryFontFamily,
    fontSize: 14.0,
    fontWeight: regular,
    letterSpacing: 0.25,
    height: 1.43,
    color: AppColors.onSurface,
  );

  static const TextStyle bodySmall = TextStyle(
    fontFamily: primaryFontFamily,
    fontSize: 12.0,
    fontWeight: regular,
    letterSpacing: 0.4,
    height: 1.33,
    color: AppColors.onSurfaceVariant,
  );

  // ===== LABEL STYLES =====
  static const TextStyle labelLarge = TextStyle(
    fontFamily: primaryFontFamily,
    fontSize: 14.0,
    fontWeight: medium,
    letterSpacing: 0.1,
    height: 1.43,
    color: AppColors.onSurface,
  );

  static const TextStyle labelMedium = TextStyle(
    fontFamily: primaryFontFamily,
    fontSize: 12.0,
    fontWeight: medium,
    letterSpacing: 0.5,
    height: 1.33,
    color: AppColors.onSurface,
  );

  static const TextStyle labelSmall = TextStyle(
    fontFamily: primaryFontFamily,
    fontSize: 11.0,
    fontWeight: medium,
    letterSpacing: 0.5,
    height: 1.45,
    color: AppColors.onSurface,
  );

  // ===== SEMANTIC STYLES =====

  // Button text styles
  static const TextStyle buttonLarge = TextStyle(
    fontFamily: primaryFontFamily,
    fontSize: 16.0,
    fontWeight: medium,
    letterSpacing: 0.1,
    height: 1.25,
  );

  static const TextStyle buttonMedium = TextStyle(
    fontFamily: primaryFontFamily,
    fontSize: 14.0,
    fontWeight: medium,
    letterSpacing: 0.1,
    height: 1.43,
  );

  static const TextStyle buttonSmall = TextStyle(
    fontFamily: primaryFontFamily,
    fontSize: 12.0,
    fontWeight: medium,
    letterSpacing: 0.5,
    height: 1.33,
  );

  // Input text styles
  static const TextStyle inputText = TextStyle(
    fontFamily: primaryFontFamily,
    fontSize: 16.0,
    fontWeight: regular,
    letterSpacing: 0.5,
    height: 1.5,
    color: AppColors.onSurface,
  );

  static const TextStyle inputLabel = TextStyle(
    fontFamily: primaryFontFamily,
    fontSize: 12.0,
    fontWeight: medium,
    letterSpacing: 0.4,
    height: 1.33,
    color: AppColors.onSurfaceVariant,
  );

  static const TextStyle inputHint = TextStyle(
    fontFamily: primaryFontFamily,
    fontSize: 16.0,
    fontWeight: regular,
    letterSpacing: 0.5,
    height: 1.5,
    color: AppColors.onSurfaceVariant,
  );

  static const TextStyle inputError = TextStyle(
    fontFamily: primaryFontFamily,
    fontSize: 12.0,
    fontWeight: regular,
    letterSpacing: 0.4,
    height: 1.33,
    color: AppColors.error500,
  );

  // Code text styles
  static const TextStyle codeText = TextStyle(
    fontFamily: monoFontFamily,
    fontSize: 14.0,
    fontWeight: regular,
    letterSpacing: 0.0,
    height: 1.43,
    color: AppColors.onSurface,
  );

  // Link text styles
  static const TextStyle linkText = TextStyle(
    fontFamily: primaryFontFamily,
    fontSize: 14.0,
    fontWeight: medium,
    letterSpacing: 0.25,
    height: 1.43,
    color: AppColors.primary500,
    decoration: TextDecoration.underline,
    decorationColor: AppColors.primary500,
  );

  // ===== UTILITY METHODS =====

  /// Get TextTheme for Material Design
  static TextTheme get textTheme => const TextTheme(
        displayLarge: displayLarge,
        displayMedium: displayMedium,
        displaySmall: displaySmall,
        headlineLarge: headlineLarge,
        headlineMedium: headlineMedium,
        headlineSmall: headlineSmall,
        titleLarge: titleLarge,
        titleMedium: titleMedium,
        titleSmall: titleSmall,
        bodyLarge: bodyLarge,
        bodyMedium: bodyMedium,
        bodySmall: bodySmall,
        labelLarge: labelLarge,
        labelMedium: labelMedium,
        labelSmall: labelSmall,
      );

  /// Get dark theme TextTheme
  static TextTheme get darkTextTheme => textTheme.apply(
        bodyColor: AppColors.darkOnSurface,
        displayColor: AppColors.darkOnSurface,
      );

  /// Apply color to any text style
  static TextStyle withColor(TextStyle style, Color color) {
    return style.copyWith(color: color);
  }

  /// Apply weight to any text style
  static TextStyle withWeight(TextStyle style, FontWeight weight) {
    return style.copyWith(fontWeight: weight);
  }

  /// Apply size to any text style
  static TextStyle withSize(TextStyle style, double size) {
    return style.copyWith(fontSize: size);
  }

  /// Apply multiple properties to any text style
  static TextStyle customize(
    TextStyle style, {
    Color? color,
    FontWeight? fontWeight,
    double? fontSize,
    double? letterSpacing,
    double? height,
    TextDecoration? decoration,
    Color? decorationColor,
  }) {
    return style.copyWith(
      color: color,
      fontWeight: fontWeight,
      fontSize: fontSize,
      letterSpacing: letterSpacing,
      height: height,
      decoration: decoration,
      decorationColor: decorationColor,
    );
  }
}
