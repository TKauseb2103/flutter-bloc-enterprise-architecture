import 'package:flutter/material.dart';

/// Enterprise-level color system following Material Design 3 guidelines
/// This class provides semantic color tokens for consistent theming across the app
class AppColors {
  AppColors._(); // Private constructor to prevent instantiation

  // ===== PRIMARY COLORS =====
  static const Color primary50 = Color(0xFFE3F2FD);
  static const Color primary100 = Color(0xFFBBDEFB);
  static const Color primary200 = Color(0xFF90CAF9);
  static const Color primary300 = Color(0xFF64B5F6);
  static const Color primary400 = Color(0xFF42A5F5);
  static const Color primary500 = Color(0xFF2196F3); // Main primary
  static const Color primary600 = Color(0xFF1E88E5);
  static const Color primary700 = Color(0xFF1976D2);
  static const Color primary800 = Color(0xFF1565C0);
  static const Color primary900 = Color(0xFF0D47A1);

  // ===== SECONDARY COLORS =====
  static const Color secondary50 = Color(0xFFF3E5F5);
  static const Color secondary100 = Color(0xFFE1BEE7);
  static const Color secondary200 = Color(0xFFCE93D8);
  static const Color secondary300 = Color(0xFFBA68C8);
  static const Color secondary400 = Color(0xFFAB47BC);
  static const Color secondary500 = Color(0xFF9C27B0); // Main secondary
  static const Color secondary600 = Color(0xFF8E24AA);
  static const Color secondary700 = Color(0xFF7B1FA2);
  static const Color secondary800 = Color(0xFF6A1B9A);
  static const Color secondary900 = Color(0xFF4A148C);

  // ===== NEUTRAL COLORS =====
  static const Color neutral0 = Color(0xFFFFFFFF); // Pure white
  static const Color neutral50 = Color(0xFFFAFAFA);
  static const Color neutral100 = Color(0xFFF5F5F5);
  static const Color neutral200 = Color(0xFFEEEEEE);
  static const Color neutral300 = Color(0xFFE0E0E0);
  static const Color neutral400 = Color(0xFFBDBDBD);
  static const Color neutral500 = Color(0xFF9E9E9E);
  static const Color neutral600 = Color(0xFF757575);
  static const Color neutral700 = Color(0xFF616161);
  static const Color neutral800 = Color(0xFF424242);
  static const Color neutral900 = Color(0xFF212121);
  static const Color neutral1000 = Color(0xFF000000); // Pure black

  // ===== SEMANTIC COLORS =====

  // Success colors
  static const Color success50 = Color(0xFFE8F5E8);
  static const Color success100 = Color(0xFFC8E6C9);
  static const Color success500 = Color(0xFF4CAF50); // Main success
  static const Color success700 = Color(0xFF388E3C);
  static const Color success900 = Color(0xFF1B5E20);

  // Warning colors
  static const Color warning50 = Color(0xFFFFF8E1);
  static const Color warning100 = Color(0xFFFFECB3);
  static const Color warning500 = Color(0xFFFF9800); // Main warning
  static const Color warning700 = Color(0xFFF57C00);
  static const Color warning900 = Color(0xFFE65100);

  // Error colors
  static const Color error50 = Color(0xFFFFEBEE);
  static const Color error100 = Color(0xFFFFCDD2);
  static const Color error300 = Color(0xFFEF5350);
  static const Color error500 = Color(0xFFF44336); // Main error
  static const Color error700 = Color(0xFFD32F2F);
  static const Color error900 = Color(0xFFB71C1C);

  // Info colors
  static const Color info50 = Color(0xFFE1F5FE);
  static const Color info100 = Color(0xFFB3E5FC);
  static const Color info500 = Color(0xFF03A9F4); // Main info
  static const Color info700 = Color(0xFF0288D1);
  static const Color info900 = Color(0xFF01579B);

  // ===== FUNCTIONAL COLORS =====

  // Surface colors
  static const Color surface = neutral0;
  static const Color surfaceVariant = neutral50;
  static const Color surfaceContainer = neutral100;
  static const Color surfaceContainerHigh = neutral200;

  // Background colors
  static const Color background = neutral0;
  static const Color backgroundDim = neutral50;

  // Text colors
  static const Color onSurface = neutral900;
  static const Color onSurfaceVariant = neutral700;
  static const Color onBackground = neutral900;
  static const Color onPrimary = neutral0;
  static const Color onSecondary = neutral0;
  static const Color onError = neutral0;
  static const Color onSuccess = neutral0;
  static const Color onWarning = neutral900;
  static const Color onInfo = neutral0;

  // Border colors
  static const Color border = neutral300;
  static const Color borderFocus = primary500;
  static const Color borderError = error500;
  static const Color borderSuccess = success500;
  static const Color borderWarning = warning500;

  // Shadow colors
  static const Color shadow = Color(0x1A000000); // 10% black
  static const Color shadowLight = Color(0x0D000000); // 5% black
  static const Color shadowHeavy = Color(0x33000000); // 20% black

  // ===== DARK THEME COLORS =====

  // Dark surface colors
  static const Color darkSurface = Color(0xFF121212);
  static const Color darkSurfaceVariant = Color(0xFF1E1E1E);
  static const Color darkSurfaceContainer = Color(0xFF2C2C2C);
  static const Color darkBackground = Color(0xFF000000);

  // Dark text colors
  static const Color darkOnSurface = Color(0xFFE0E0E0);
  static const Color darkOnSurfaceVariant = Color(0xFFB0B0B0);
  static const Color darkOnBackground = Color(0xFFFFFFFF);

  // ===== UTILITY METHODS =====

  /// Get color with opacity
  static Color withOpacity(Color color, double opacity) {
    return color.withValues(alpha: opacity);
  }

  /// Get color scheme for light theme
  static ColorScheme get lightColorScheme => ColorScheme.fromSeed(
        seedColor: primary500,
        brightness: Brightness.light,
        primary: primary500,
        secondary: secondary500,
        error: error500,
        surface: surface,
        onPrimary: onPrimary,
        onSecondary: onSecondary,
        onError: onError,
        onSurface: onSurface,
      );

  /// Get color scheme for dark theme
  static ColorScheme get darkColorScheme => ColorScheme.fromSeed(
        seedColor: primary500,
        brightness: Brightness.dark,
        primary: primary300, // Lighter primary for dark theme
        secondary: secondary300,
        error: error300,
        surface: darkSurface,
        onPrimary: neutral900,
        onSecondary: neutral900,
        onError: neutral900,
        onSurface: darkOnSurface,
      );

  /// Semantic color getters for easy access
  static Color get primaryColor => primary500;
  static Color get secondaryColor => secondary500;
  static Color get successColor => success500;
  static Color get warningColor => warning500;
  static Color get errorColor => error500;
  static Color get infoColor => info500;
}
