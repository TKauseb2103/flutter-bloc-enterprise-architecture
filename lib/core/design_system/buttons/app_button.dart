import 'package:flutter/material.dart';
import '../colors/app_colors.dart';
import '../spacing/app_spacing.dart';
import '../typography/app_typography.dart';

/// Enterprise-level button system with multiple variants and sizes
/// Provides consistent button styling across the entire application
enum AppButtonVariant {
  primary, // Solid primary color
  secondary, // Outlined secondary
  tertiary, // Text only
  success, // Success actions
  warning, // Warning actions
  error, // Destructive actions
  info, // Informational actions
  ghost, // Transparent background
}

enum AppButtonSize {
  small, // 32px height
  medium, // 40px height (default)
  large, // 48px height
  extraLarge, // 56px height
}

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.size = AppButtonSize.medium,
    this.isLoading = false,
    this.isDisabled = false,
    this.isFullWidth = false,
    this.icon,
    this.iconPosition = IconPosition.leading,
    this.customColor,
    this.borderRadius,
    this.elevation,
  });

  final String text;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final AppButtonSize size;
  final bool isLoading;
  final bool isDisabled;
  final bool isFullWidth;
  final IconData? icon;
  final IconPosition iconPosition;
  final Color? customColor;
  final BorderRadius? borderRadius;
  final double? elevation;

  @override
  Widget build(BuildContext context) {
    final textStyle = _getTextStyle();
    final buttonHeight = _getHeight();

    Widget buttonContent = _buildButtonContent(textStyle);

    if (isFullWidth) {
      buttonContent = SizedBox(
        width: double.infinity,
        height: buttonHeight,
        child: buttonContent,
      );
    } else {
      buttonContent = SizedBox(
        height: buttonHeight,
        child: buttonContent,
      );
    }

    return buttonContent;
  }

  Widget _buildButtonContent(TextStyle textStyle) {
    if (variant == AppButtonVariant.tertiary ||
        variant == AppButtonVariant.ghost) {
      return TextButton(
        onPressed: _getOnPressed(),
        style: _getButtonStyle(null),
        child: _buildContent(textStyle),
      );
    } else if (variant == AppButtonVariant.secondary) {
      return OutlinedButton(
        onPressed: _getOnPressed(),
        style: _getButtonStyle(null),
        child: _buildContent(textStyle),
      );
    } else {
      return ElevatedButton(
        onPressed: _getOnPressed(),
        style: _getButtonStyle(null),
        child: _buildContent(textStyle),
      );
    }
  }

  Widget _buildContent(TextStyle textStyle) {
    if (isLoading) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: _getIconSize(),
            height: _getIconSize(),
            child: CircularProgressIndicator(
              strokeWidth: 2.0,
              valueColor: AlwaysStoppedAnimation(_getLoadingColor()),
            ),
          ),
          AppSpacing.widthSM,
          Text(text, style: textStyle),
        ],
      );
    }

    if (icon != null) {
      final iconWidget = Icon(
        icon,
        size: _getIconSize(),
        color: textStyle.color,
      );

      if (iconPosition == IconPosition.leading) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            iconWidget,
            AppSpacing.widthSM,
            Text(text, style: textStyle),
          ],
        );
      } else {
        return Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(text, style: textStyle),
            AppSpacing.widthSM,
            iconWidget,
          ],
        );
      }
    }

    return Text(text, style: textStyle);
  }

  ButtonStyle _getButtonStyle(BuildContext? context) {
    final colors = _getColors();
    final radius = borderRadius ?? _getDefaultBorderRadius();
    final buttonElevation = elevation ?? _getDefaultElevation();

    return ButtonStyle(
      backgroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return colors.disabledBackground;
        }
        if (states.contains(WidgetState.pressed)) {
          return colors.pressedBackground;
        }
        if (states.contains(WidgetState.hovered)) {
          return colors.hoveredBackground;
        }
        return colors.backgroundColor;
      }),
      foregroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return colors.disabledForeground;
        }
        return colors.foregroundColor;
      }),
      overlayColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.pressed)) {
          return colors.pressedOverlay;
        }
        if (states.contains(WidgetState.hovered)) {
          return colors.hoveredOverlay;
        }
        return null;
      }),
      side: WidgetStateProperty.resolveWith((states) {
        if (variant == AppButtonVariant.secondary) {
          if (states.contains(WidgetState.disabled)) {
            return BorderSide(color: colors.disabledBorder ?? AppColors.border);
          }
          return BorderSide(color: colors.borderColor ?? AppColors.border);
        }
        return null;
      }),
      shape: WidgetStateProperty.all(
        RoundedRectangleBorder(borderRadius: radius),
      ),
      elevation: WidgetStateProperty.all(buttonElevation),
      padding: WidgetStateProperty.all(_getPadding()),
      minimumSize: WidgetStateProperty.all(Size.zero),
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );
  }

  VoidCallback? _getOnPressed() {
    if (isDisabled || isLoading) return null;
    return onPressed;
  }

  _ButtonColors _getColors() {
    final baseColor = customColor ?? _getVariantColor();

    switch (variant) {
      case AppButtonVariant.primary:
        return _ButtonColors(
          backgroundColor: baseColor,
          foregroundColor: AppColors.onPrimary,
          hoveredBackground: _darken(baseColor, 0.1),
          pressedBackground: _darken(baseColor, 0.2),
          disabledBackground: AppColors.neutral300,
          disabledForeground: AppColors.neutral500,
          hoveredOverlay: AppColors.withOpacity(AppColors.neutral0, 0.1),
          pressedOverlay: AppColors.withOpacity(AppColors.neutral0, 0.2),
        );

      case AppButtonVariant.secondary:
        return _ButtonColors(
          backgroundColor: Colors.transparent,
          foregroundColor: baseColor,
          borderColor: baseColor,
          hoveredBackground: AppColors.withOpacity(baseColor, 0.1),
          pressedBackground: AppColors.withOpacity(baseColor, 0.2),
          disabledBackground: Colors.transparent,
          disabledForeground: AppColors.neutral500,
          disabledBorder: AppColors.neutral300,
          hoveredOverlay: AppColors.withOpacity(baseColor, 0.05),
          pressedOverlay: AppColors.withOpacity(baseColor, 0.1),
        );

      case AppButtonVariant.tertiary:
      case AppButtonVariant.ghost:
        return _ButtonColors(
          backgroundColor: Colors.transparent,
          foregroundColor: baseColor,
          hoveredBackground: AppColors.withOpacity(baseColor, 0.1),
          pressedBackground: AppColors.withOpacity(baseColor, 0.2),
          disabledBackground: Colors.transparent,
          disabledForeground: AppColors.neutral500,
          hoveredOverlay: AppColors.withOpacity(baseColor, 0.05),
          pressedOverlay: AppColors.withOpacity(baseColor, 0.1),
        );

      default:
        return _ButtonColors(
          backgroundColor: baseColor,
          foregroundColor: AppColors.onPrimary,
          hoveredBackground: _darken(baseColor, 0.1),
          pressedBackground: _darken(baseColor, 0.2),
          disabledBackground: AppColors.neutral300,
          disabledForeground: AppColors.neutral500,
          hoveredOverlay: AppColors.withOpacity(AppColors.neutral0, 0.1),
          pressedOverlay: AppColors.withOpacity(AppColors.neutral0, 0.2),
        );
    }
  }

  Color _getVariantColor() {
    switch (variant) {
      case AppButtonVariant.primary:
        return AppColors.primary500;
      case AppButtonVariant.secondary:
        return AppColors.secondary500;
      case AppButtonVariant.success:
        return AppColors.success500;
      case AppButtonVariant.warning:
        return AppColors.warning500;
      case AppButtonVariant.error:
        return AppColors.error500;
      case AppButtonVariant.info:
        return AppColors.info500;
      case AppButtonVariant.tertiary:
      case AppButtonVariant.ghost:
        return AppColors.primary500;
    }
  }

  TextStyle _getTextStyle() {
    final baseStyle = _getBaseTextStyle();
    final colors = _getColors();

    return baseStyle.copyWith(color: colors.foregroundColor);
  }

  TextStyle _getBaseTextStyle() {
    switch (size) {
      case AppButtonSize.small:
        return AppTypography.buttonSmall;
      case AppButtonSize.medium:
        return AppTypography.buttonMedium;
      case AppButtonSize.large:
      case AppButtonSize.extraLarge:
        return AppTypography.buttonLarge;
    }
  }

  double _getHeight() {
    switch (size) {
      case AppButtonSize.small:
        return AppSpacing.buttonHeightSM;
      case AppButtonSize.medium:
        return AppSpacing.buttonHeightMD;
      case AppButtonSize.large:
        return AppSpacing.buttonHeightLG;
      case AppButtonSize.extraLarge:
        return AppSpacing.buttonHeightXL;
    }
  }

  EdgeInsets _getPadding() {
    switch (size) {
      case AppButtonSize.small:
        return AppSpacing.paddingHorizontalSM;
      case AppButtonSize.medium:
        return AppSpacing.paddingHorizontalMD;
      case AppButtonSize.large:
      case AppButtonSize.extraLarge:
        return AppSpacing.paddingHorizontalLG;
    }
  }

  double _getIconSize() {
    switch (size) {
      case AppButtonSize.small:
        return AppSpacing.iconSizeXS;
      case AppButtonSize.medium:
        return AppSpacing.iconSizeSM;
      case AppButtonSize.large:
      case AppButtonSize.extraLarge:
        return AppSpacing.iconSizeMD;
    }
  }

  BorderRadius _getDefaultBorderRadius() {
    switch (size) {
      case AppButtonSize.small:
        return AppSpacing.borderRadiusSM;
      case AppButtonSize.medium:
        return AppSpacing.borderRadiusMD;
      case AppButtonSize.large:
      case AppButtonSize.extraLarge:
        return AppSpacing.borderRadiusLG;
    }
  }

  double _getDefaultElevation() {
    switch (variant) {
      case AppButtonVariant.primary:
      case AppButtonVariant.success:
      case AppButtonVariant.warning:
      case AppButtonVariant.error:
      case AppButtonVariant.info:
        return AppSpacing.elevationSM;
      case AppButtonVariant.secondary:
      case AppButtonVariant.tertiary:
      case AppButtonVariant.ghost:
        return AppSpacing.elevationNone;
    }
  }

  Color _getLoadingColor() {
    final colors = _getColors();
    return colors.foregroundColor;
  }

  Color _darken(Color color, double amount) {
    final hsl = HSLColor.fromColor(color);
    return hsl
        .withLightness((hsl.lightness - amount).clamp(0.0, 1.0))
        .toColor();
  }
}

enum IconPosition {
  leading,
  trailing,
}

class _ButtonColors {
  const _ButtonColors({
    required this.backgroundColor,
    required this.foregroundColor,
    this.borderColor,
    this.hoveredBackground,
    this.pressedBackground,
    this.disabledBackground,
    this.disabledForeground,
    this.disabledBorder,
    this.hoveredOverlay,
    this.pressedOverlay,
  });

  final Color backgroundColor;
  final Color foregroundColor;
  final Color? borderColor;
  final Color? hoveredBackground;
  final Color? pressedBackground;
  final Color? disabledBackground;
  final Color? disabledForeground;
  final Color? disabledBorder;
  final Color? hoveredOverlay;
  final Color? pressedOverlay;
}

// ===== CONVENIENCE CONSTRUCTORS =====

extension AppButtonExtensions on AppButton {
  /// Create a primary button
  static AppButton primary({
    Key? key,
    required String text,
    required VoidCallback? onPressed,
    AppButtonSize size = AppButtonSize.medium,
    bool isLoading = false,
    bool isDisabled = false,
    bool isFullWidth = false,
    IconData? icon,
    IconPosition iconPosition = IconPosition.leading,
  }) {
    return AppButton(
      key: key,
      text: text,
      onPressed: onPressed,
      variant: AppButtonVariant.primary,
      size: size,
      isLoading: isLoading,
      isDisabled: isDisabled,
      isFullWidth: isFullWidth,
      icon: icon,
      iconPosition: iconPosition,
    );
  }

  /// Create a secondary button
  static AppButton secondary({
    Key? key,
    required String text,
    required VoidCallback? onPressed,
    AppButtonSize size = AppButtonSize.medium,
    bool isLoading = false,
    bool isDisabled = false,
    bool isFullWidth = false,
    IconData? icon,
    IconPosition iconPosition = IconPosition.leading,
  }) {
    return AppButton(
      key: key,
      text: text,
      onPressed: onPressed,
      variant: AppButtonVariant.secondary,
      size: size,
      isLoading: isLoading,
      isDisabled: isDisabled,
      isFullWidth: isFullWidth,
      icon: icon,
      iconPosition: iconPosition,
    );
  }

  /// Create a success button
  static AppButton success({
    Key? key,
    required String text,
    required VoidCallback? onPressed,
    AppButtonSize size = AppButtonSize.medium,
    bool isLoading = false,
    bool isDisabled = false,
    bool isFullWidth = false,
    IconData? icon,
    IconPosition iconPosition = IconPosition.leading,
  }) {
    return AppButton(
      key: key,
      text: text,
      onPressed: onPressed,
      variant: AppButtonVariant.success,
      size: size,
      isLoading: isLoading,
      isDisabled: isDisabled,
      isFullWidth: isFullWidth,
      icon: icon,
      iconPosition: iconPosition,
    );
  }

  /// Create an error/destructive button
  static AppButton error({
    Key? key,
    required String text,
    required VoidCallback? onPressed,
    AppButtonSize size = AppButtonSize.medium,
    bool isLoading = false,
    bool isDisabled = false,
    bool isFullWidth = false,
    IconData? icon,
    IconPosition iconPosition = IconPosition.leading,
  }) {
    return AppButton(
      key: key,
      text: text,
      onPressed: onPressed,
      variant: AppButtonVariant.error,
      size: size,
      isLoading: isLoading,
      isDisabled: isDisabled,
      isFullWidth: isFullWidth,
      icon: icon,
      iconPosition: iconPosition,
    );
  }
}
