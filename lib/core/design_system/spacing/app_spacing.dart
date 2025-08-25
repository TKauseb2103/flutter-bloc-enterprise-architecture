import 'package:flutter/material.dart';

/// Enterprise-level spacing system for consistent layouts
/// Provides standardized spacing tokens throughout the application
class AppSpacing {
  AppSpacing._(); // Private constructor

  // ===== SPACING TOKENS =====
  static const double none = 0.0;
  static const double xs = 4.0; // Extra small
  static const double sm = 8.0; // Small
  static const double md = 16.0; // Medium (base spacing)
  static const double lg = 24.0; // Large
  static const double xl = 32.0; // Extra large
  static const double xxl = 48.0; // Extra extra large
  static const double xxxl = 64.0; // Extra extra extra large

  // ===== SEMANTIC SPACING =====
  static const double elementSpacing = sm; // 8px - Between elements
  static const double sectionSpacing = md; // 16px - Between sections
  static const double pageSpacing = lg; // 24px - Page margins
  static const double blockSpacing = xl; // 32px - Between major blocks
  static const double modalSpacing = xxl; // 48px - Modal/dialog spacing

  // ===== PADDING TOKENS =====
  static const EdgeInsets paddingXS = EdgeInsets.all(xs);
  static const EdgeInsets paddingSM = EdgeInsets.all(sm);
  static const EdgeInsets paddingMD = EdgeInsets.all(md);
  static const EdgeInsets paddingLG = EdgeInsets.all(lg);
  static const EdgeInsets paddingXL = EdgeInsets.all(xl);
  static const EdgeInsets paddingXXL = EdgeInsets.all(xxl);

  // Horizontal padding
  static const EdgeInsets paddingHorizontalXS =
      EdgeInsets.symmetric(horizontal: xs);
  static const EdgeInsets paddingHorizontalSM =
      EdgeInsets.symmetric(horizontal: sm);
  static const EdgeInsets paddingHorizontalMD =
      EdgeInsets.symmetric(horizontal: md);
  static const EdgeInsets paddingHorizontalLG =
      EdgeInsets.symmetric(horizontal: lg);
  static const EdgeInsets paddingHorizontalXL =
      EdgeInsets.symmetric(horizontal: xl);

  // Vertical padding
  static const EdgeInsets paddingVerticalXS =
      EdgeInsets.symmetric(vertical: xs);
  static const EdgeInsets paddingVerticalSM =
      EdgeInsets.symmetric(vertical: sm);
  static const EdgeInsets paddingVerticalMD =
      EdgeInsets.symmetric(vertical: md);
  static const EdgeInsets paddingVerticalLG =
      EdgeInsets.symmetric(vertical: lg);
  static const EdgeInsets paddingVerticalXL =
      EdgeInsets.symmetric(vertical: xl);

  // ===== MARGIN TOKENS =====
  static const EdgeInsets marginXS = EdgeInsets.all(xs);
  static const EdgeInsets marginSM = EdgeInsets.all(sm);
  static const EdgeInsets marginMD = EdgeInsets.all(md);
  static const EdgeInsets marginLG = EdgeInsets.all(lg);
  static const EdgeInsets marginXL = EdgeInsets.all(xl);
  static const EdgeInsets marginXXL = EdgeInsets.all(xxl);

  // ===== SIZE TOKENS =====
  static const double iconSizeXS = 16.0;
  static const double iconSizeSM = 20.0;
  static const double iconSizeMD = 24.0;
  static const double iconSizeLG = 32.0;
  static const double iconSizeXL = 48.0;

  static const double buttonHeightSM = 32.0;
  static const double buttonHeightMD = 40.0;
  static const double buttonHeightLG = 48.0;
  static const double buttonHeightXL = 56.0;

  static const double inputHeightSM = 32.0;
  static const double inputHeightMD = 40.0;
  static const double inputHeightLG = 48.0;
  static const double inputHeightXL = 56.0;

  // ===== RADIUS TOKENS =====
  static const double radiusNone = 0.0;
  static const double radiusXS = 2.0;
  static const double radiusSM = 4.0;
  static const double radiusMD = 8.0;
  static const double radiusLG = 12.0;
  static const double radiusXL = 16.0;
  static const double radiusXXL = 24.0;
  static const double radiusRound = 999.0; // For circular elements

  static const BorderRadius borderRadiusXS =
      BorderRadius.all(Radius.circular(radiusXS));
  static const BorderRadius borderRadiusSM =
      BorderRadius.all(Radius.circular(radiusSM));
  static const BorderRadius borderRadiusMD =
      BorderRadius.all(Radius.circular(radiusMD));
  static const BorderRadius borderRadiusLG =
      BorderRadius.all(Radius.circular(radiusLG));
  static const BorderRadius borderRadiusXL =
      BorderRadius.all(Radius.circular(radiusXL));
  static const BorderRadius borderRadiusXXL =
      BorderRadius.all(Radius.circular(radiusXXL));

  // ===== ELEVATION TOKENS =====
  static const double elevationNone = 0.0;
  static const double elevationXS = 1.0;
  static const double elevationSM = 2.0;
  static const double elevationMD = 4.0;
  static const double elevationLG = 8.0;
  static const double elevationXL = 12.0;
  static const double elevationXXL = 16.0;

  // ===== GRID SYSTEM =====
  static const double gridUnit = 8.0; // Base grid unit
  static const int maxColumns = 12; // Grid columns

  // Container max widths
  static const double containerXS = 480.0;
  static const double containerSM = 640.0;
  static const double containerMD = 768.0;
  static const double containerLG = 1024.0;
  static const double containerXL = 1280.0;
  static const double containerXXL = 1536.0;

  // ===== UTILITY METHODS =====

  /// Get EdgeInsets with custom values
  static EdgeInsets only({
    double top = 0.0,
    double right = 0.0,
    double bottom = 0.0,
    double left = 0.0,
  }) {
    return EdgeInsets.only(
      top: top,
      right: right,
      bottom: bottom,
      left: left,
    );
  }

  /// Get symmetric EdgeInsets
  static EdgeInsets symmetric({
    double horizontal = 0.0,
    double vertical = 0.0,
  }) {
    return EdgeInsets.symmetric(
      horizontal: horizontal,
      vertical: vertical,
    );
  }

  /// Get BorderRadius with custom radius
  static BorderRadius radius(double value) {
    return BorderRadius.circular(value);
  }

  /// Get BorderRadius with different values for each corner
  static BorderRadius radiusOnly({
    double topLeft = 0.0,
    double topRight = 0.0,
    double bottomRight = 0.0,
    double bottomLeft = 0.0,
  }) {
    return BorderRadius.only(
      topLeft: Radius.circular(topLeft),
      topRight: Radius.circular(topRight),
      bottomRight: Radius.circular(bottomRight),
      bottomLeft: Radius.circular(bottomLeft),
    );
  }

  /// Get SizedBox with height
  static SizedBox height(double value) {
    return SizedBox(height: value);
  }

  /// Get SizedBox with width
  static SizedBox width(double value) {
    return SizedBox(width: value);
  }

  /// Get square SizedBox
  static SizedBox square(double value) {
    return SizedBox(width: value, height: value);
  }

  /// Common height spacers
  static Widget get heightXS => height(xs);
  static Widget get heightSM => height(sm);
  static Widget get heightMD => height(md);
  static Widget get heightLG => height(lg);
  static Widget get heightXL => height(xl);
  static Widget get heightXXL => height(xxl);

  /// Common width spacers
  static Widget get widthXS => width(xs);
  static Widget get widthSM => width(sm);
  static Widget get widthMD => width(md);
  static Widget get widthLG => width(lg);
  static Widget get widthXL => width(xl);
  static Widget get widthXXL => width(xxl);

  /// Get responsive padding based on screen size
  static EdgeInsets responsivePadding(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    if (screenWidth < containerSM) {
      return paddingMD; // Mobile
    } else if (screenWidth < containerLG) {
      return paddingLG; // Tablet
    } else {
      return paddingXL; // Desktop
    }
  }

  /// Get responsive margin based on screen size
  static EdgeInsets responsiveMargin(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    if (screenWidth < containerSM) {
      return marginMD; // Mobile
    } else if (screenWidth < containerLG) {
      return marginLG; // Tablet
    } else {
      return marginXL; // Desktop
    }
  }
}
