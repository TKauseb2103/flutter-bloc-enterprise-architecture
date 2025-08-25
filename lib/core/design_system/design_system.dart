/// 🎨 Enterprise Design System
///
/// This barrel file exports all design system components for easy access.
/// Import this single file to get access to all design tokens and components.
///
/// Usage:
/// ```dart
/// import 'package:app/core/design_system/design_system.dart';
///
/// // Use components directly
/// AppButton.primary(text: 'Click me', onPressed: () {});
/// AppTextField.email(label: 'Email');
/// ```
library;

// === DESIGN TOKENS ===
export 'colors/app_colors.dart';
export 'typography/app_typography.dart';
export 'spacing/app_spacing.dart';

// === COMPONENTS ===
export 'buttons/app_button.dart';
export 'text_fields/app_text_field.dart';

// === ENUMS & TYPES ===
// Re-export commonly used enums for convenience
// Button enums
// AppButtonVariant, AppButtonSize, IconPosition are exported via buttons/app_button.dart

// TextField enums  
// AppTextFieldVariant, AppTextFieldSize are exported via text_fields/app_text_field.dart 