import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../colors/app_colors.dart';
import '../spacing/app_spacing.dart';
import '../typography/app_typography.dart';

/// Enterprise-level text field system with multiple variants and validation
enum AppTextFieldVariant {
  outlined, // Default outlined style
  filled, // Filled background style
  underlined, // Underlined style
}

enum AppTextFieldSize {
  small, // 32px height
  medium, // 40px height (default)
  large, // 48px height
  extraLarge, // 56px height
}

class AppTextField extends StatefulWidget {
  const AppTextField({
    super.key,
    this.controller,
    this.initialValue,
    this.label,
    this.hint,
    this.helperText,
    this.errorText,
    this.prefixIcon,
    this.suffixIcon,
    this.onChanged,
    this.onSubmitted,
    this.onTap,
    this.validator,
    this.inputFormatters,
    this.keyboardType,
    this.textInputAction,
    this.obscureText = false,
    this.enabled = true,
    this.readOnly = false,
    this.autofocus = false,
    this.maxLines = 1,
    this.minLines,
    this.maxLength,
    this.variant = AppTextFieldVariant.outlined,
    this.size = AppTextFieldSize.medium,
    this.isRequired = false,
    this.showCounter = false,
    this.borderRadius,
    this.fillColor,
    this.focusNode,
    this.textCapitalization = TextCapitalization.none,
  });

  // Core properties
  final TextEditingController? controller;
  final String? initialValue;
  final String? label;
  final String? hint;
  final String? helperText;
  final String? errorText;

  // Icons
  final Widget? prefixIcon;
  final Widget? suffixIcon;

  // Callbacks
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onTap;
  final FormFieldValidator<String>? validator;

  // Input configuration
  final List<TextInputFormatter>? inputFormatters;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final bool obscureText;
  final bool enabled;
  final bool readOnly;
  final bool autofocus;
  final int maxLines;
  final int? minLines;
  final int? maxLength;

  // Styling
  final AppTextFieldVariant variant;
  final AppTextFieldSize size;
  final bool isRequired;
  final bool showCounter;
  final BorderRadius? borderRadius;
  final Color? fillColor;
  final FocusNode? focusNode;
  final TextCapitalization textCapitalization;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  late final TextEditingController _controller;
  late final FocusNode _focusNode;
  bool _hasError = false;
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _controller =
        widget.controller ?? TextEditingController(text: widget.initialValue);
    _focusNode = widget.focusNode ?? FocusNode();
    _focusNode.addListener(_onFocusChange);
    _hasError = widget.errorText != null;
  }

  @override
  void didUpdateWidget(AppTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.errorText != oldWidget.errorText) {
      setState(() {
        _hasError = widget.errorText != null;
      });
    }
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    }
    if (widget.focusNode == null) {
      _focusNode.dispose();
    } else {
      _focusNode.removeListener(_onFocusChange);
    }
    super.dispose();
  }

  void _onFocusChange() {
    setState(() {
      _isFocused = _focusNode.hasFocus;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.label != null) ...[
          _buildLabel(),
          AppSpacing.heightXS,
        ],
        _buildTextField(),
        if (widget.helperText != null ||
            widget.errorText != null ||
            widget.showCounter) ...[
          AppSpacing.heightXS,
          _buildFooter(),
        ],
      ],
    );
  }

  Widget _buildLabel() {
    return RichText(
      text: TextSpan(
        text: widget.label,
        style: AppTypography.inputLabel.copyWith(
          color: _hasError
              ? AppColors.error500
              : _isFocused
                  ? AppColors.primary500
                  : AppColors.onSurfaceVariant,
        ),
        children: widget.isRequired
            ? [
                TextSpan(
                  text: ' *',
                  style: AppTypography.inputLabel.copyWith(
                    color: AppColors.error500,
                  ),
                ),
              ]
            : null,
      ),
    );
  }

  Widget _buildTextField() {
    final decoration = _getInputDecoration();
    final textStyle = _getTextStyle();

    return SizedBox(
      height: _getHeight(),
      child: TextFormField(
        controller: _controller,
        focusNode: _focusNode,
        style: textStyle,
        decoration: decoration,
        onChanged: widget.onChanged,
        onFieldSubmitted: widget.onSubmitted,
        onTap: widget.onTap,
        validator: widget.validator,
        inputFormatters: widget.inputFormatters,
        keyboardType: widget.keyboardType,
        textInputAction: widget.textInputAction,
        obscureText: widget.obscureText,
        enabled: widget.enabled,
        readOnly: widget.readOnly,
        autofocus: widget.autofocus,
        maxLines: widget.maxLines,
        minLines: widget.minLines,
        maxLength: widget.maxLength,
        textCapitalization: widget.textCapitalization,
        buildCounter: widget.showCounter
            ? null
            : (_, {required currentLength, maxLength, required isFocused}) =>
                null,
      ),
    );
  }

  Widget _buildFooter() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: widget.errorText != null
              ? Text(
                  widget.errorText!,
                  style: AppTypography.inputError,
                )
              : widget.helperText != null
                  ? Text(
                      widget.helperText!,
                      style: AppTypography.bodySmall.copyWith(
                        color: AppColors.onSurfaceVariant,
                      ),
                    )
                  : const SizedBox.shrink(),
        ),
        if (widget.showCounter && widget.maxLength != null) ...[
          AppSpacing.widthSM,
          Text(
            '${_controller.text.length}/${widget.maxLength}',
            style: AppTypography.bodySmall.copyWith(
              color:
                  _hasError ? AppColors.error500 : AppColors.onSurfaceVariant,
            ),
          ),
        ],
      ],
    );
  }

  InputDecoration _getInputDecoration() {
    final colors = _getColors();
    final borderRadius = widget.borderRadius ?? _getDefaultBorderRadius();

    switch (widget.variant) {
      case AppTextFieldVariant.outlined:
        return InputDecoration(
          hintText: widget.hint,
          hintStyle: AppTypography.inputHint,
          prefixIcon: widget.prefixIcon,
          suffixIcon: widget.suffixIcon,
          filled: false,
          contentPadding: _getContentPadding(),
          border: OutlineInputBorder(
            borderRadius: borderRadius,
            borderSide: BorderSide(color: colors.border),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: borderRadius,
            borderSide: BorderSide(color: colors.enabledBorder),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: borderRadius,
            borderSide: BorderSide(color: colors.focusedBorder, width: 2.0),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: borderRadius,
            borderSide: BorderSide(color: colors.errorBorder),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: borderRadius,
            borderSide: BorderSide(color: colors.errorBorder, width: 2.0),
          ),
          disabledBorder: OutlineInputBorder(
            borderRadius: borderRadius,
            borderSide: BorderSide(color: colors.disabledBorder),
          ),
        );

      case AppTextFieldVariant.filled:
        return InputDecoration(
          hintText: widget.hint,
          hintStyle: AppTypography.inputHint,
          prefixIcon: widget.prefixIcon,
          suffixIcon: widget.suffixIcon,
          filled: true,
          fillColor: widget.fillColor ?? colors.fillColor,
          contentPadding: _getContentPadding(),
          border: OutlineInputBorder(
            borderRadius: borderRadius,
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: borderRadius,
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: borderRadius,
            borderSide: BorderSide(color: colors.focusedBorder, width: 2.0),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: borderRadius,
            borderSide: BorderSide(color: colors.errorBorder),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: borderRadius,
            borderSide: BorderSide(color: colors.errorBorder, width: 2.0),
          ),
          disabledBorder: OutlineInputBorder(
            borderRadius: borderRadius,
            borderSide: BorderSide.none,
          ),
        );

      case AppTextFieldVariant.underlined:
        return InputDecoration(
          hintText: widget.hint,
          hintStyle: AppTypography.inputHint,
          prefixIcon: widget.prefixIcon,
          suffixIcon: widget.suffixIcon,
          filled: false,
          contentPadding: _getContentPadding(),
          border: UnderlineInputBorder(
            borderSide: BorderSide(color: colors.border),
          ),
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: colors.enabledBorder),
          ),
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: colors.focusedBorder, width: 2.0),
          ),
          errorBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: colors.errorBorder),
          ),
          focusedErrorBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: colors.errorBorder, width: 2.0),
          ),
          disabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: colors.disabledBorder),
          ),
        );
    }
  }

  TextStyle _getTextStyle() {
    return AppTypography.inputText.copyWith(
      color: widget.enabled ? AppColors.onSurface : AppColors.onSurfaceVariant,
    );
  }

  double _getHeight() {
    if (widget.maxLines > 1) {
      return (widget.maxLines * 24.0) +
          32.0; // Approximate line height + padding
    }

    switch (widget.size) {
      case AppTextFieldSize.small:
        return AppSpacing.inputHeightSM;
      case AppTextFieldSize.medium:
        return AppSpacing.inputHeightMD;
      case AppTextFieldSize.large:
        return AppSpacing.inputHeightLG;
      case AppTextFieldSize.extraLarge:
        return AppSpacing.inputHeightXL;
    }
  }

  EdgeInsets _getContentPadding() {
    switch (widget.size) {
      case AppTextFieldSize.small:
        return AppSpacing.paddingHorizontalSM;
      case AppTextFieldSize.medium:
        return AppSpacing.paddingHorizontalMD;
      case AppTextFieldSize.large:
      case AppTextFieldSize.extraLarge:
        return AppSpacing.paddingHorizontalLG;
    }
  }

  BorderRadius _getDefaultBorderRadius() {
    switch (widget.size) {
      case AppTextFieldSize.small:
        return AppSpacing.borderRadiusSM;
      case AppTextFieldSize.medium:
        return AppSpacing.borderRadiusMD;
      case AppTextFieldSize.large:
      case AppTextFieldSize.extraLarge:
        return AppSpacing.borderRadiusLG;
    }
  }

  _TextFieldColors _getColors() {
    return _TextFieldColors(
      border: AppColors.border,
      enabledBorder: AppColors.border,
      focusedBorder: _hasError ? AppColors.error500 : AppColors.primary500,
      errorBorder: AppColors.error500,
      disabledBorder: AppColors.neutral300,
      fillColor: AppColors.surfaceVariant,
    );
  }
}

class _TextFieldColors {
  const _TextFieldColors({
    required this.border,
    required this.enabledBorder,
    required this.focusedBorder,
    required this.errorBorder,
    required this.disabledBorder,
    required this.fillColor,
  });

  final Color border;
  final Color enabledBorder;
  final Color focusedBorder;
  final Color errorBorder;
  final Color disabledBorder;
  final Color fillColor;
}

// ===== CONVENIENCE CONSTRUCTORS =====

extension AppTextFieldExtensions on AppTextField {
  /// Create an email text field
  static AppTextField email({
    Key? key,
    TextEditingController? controller,
    String? initialValue,
    String? label = 'Email',
    String? hint = 'Enter your email',
    String? helperText,
    String? errorText,
    Widget? prefixIcon,
    Widget? suffixIcon,
    ValueChanged<String>? onChanged,
    ValueChanged<String>? onSubmitted,
    FormFieldValidator<String>? validator,
    bool enabled = true,
    bool isRequired = false,
    AppTextFieldVariant variant = AppTextFieldVariant.outlined,
    AppTextFieldSize size = AppTextFieldSize.medium,
  }) {
    return AppTextField(
      key: key,
      controller: controller,
      initialValue: initialValue,
      label: label,
      hint: hint,
      helperText: helperText,
      errorText: errorText,
      prefixIcon: prefixIcon ?? const Icon(Icons.email_outlined),
      suffixIcon: suffixIcon,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      validator: validator,
      keyboardType: TextInputType.emailAddress,
      textInputAction: TextInputAction.next,
      enabled: enabled,
      isRequired: isRequired,
      variant: variant,
      size: size,
    );
  }

  /// Create a password text field
  static Widget password({
    Key? key,
    TextEditingController? controller,
    String? initialValue,
    String? label = 'Password',
    String? hint = 'Enter your password',
    String? helperText,
    String? errorText,
    Widget? prefixIcon,
    ValueChanged<String>? onChanged,
    ValueChanged<String>? onSubmitted,
    FormFieldValidator<String>? validator,
    bool enabled = true,
    bool isRequired = false,
    AppTextFieldVariant variant = AppTextFieldVariant.outlined,
    AppTextFieldSize size = AppTextFieldSize.medium,
  }) {
    return _PasswordTextField(
      key: key,
      controller: controller,
      initialValue: initialValue,
      label: label,
      hint: hint,
      helperText: helperText,
      errorText: errorText,
      prefixIcon: prefixIcon ?? const Icon(Icons.lock_outlined),
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      validator: validator,
      enabled: enabled,
      isRequired: isRequired,
      variant: variant,
      size: size,
    );
  }

  /// Create a search text field
  static AppTextField search({
    Key? key,
    TextEditingController? controller,
    String? initialValue,
    String? hint = 'Search...',
    String? helperText,
    String? errorText,
    Widget? suffixIcon,
    ValueChanged<String>? onChanged,
    ValueChanged<String>? onSubmitted,
    bool enabled = true,
    AppTextFieldVariant variant = AppTextFieldVariant.outlined,
    AppTextFieldSize size = AppTextFieldSize.medium,
  }) {
    return AppTextField(
      key: key,
      controller: controller,
      initialValue: initialValue,
      hint: hint,
      helperText: helperText,
      errorText: errorText,
      prefixIcon: const Icon(Icons.search),
      suffixIcon: suffixIcon,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      keyboardType: TextInputType.text,
      textInputAction: TextInputAction.search,
      enabled: enabled,
      variant: variant,
      size: size,
    );
  }

  /// Create a multiline text field
  static AppTextField multiline({
    Key? key,
    TextEditingController? controller,
    String? initialValue,
    String? label,
    String? hint,
    String? helperText,
    String? errorText,
    Widget? prefixIcon,
    Widget? suffixIcon,
    ValueChanged<String>? onChanged,
    FormFieldValidator<String>? validator,
    int maxLines = 4,
    int? minLines,
    int? maxLength,
    bool enabled = true,
    bool isRequired = false,
    bool showCounter = false,
    AppTextFieldVariant variant = AppTextFieldVariant.outlined,
    AppTextFieldSize size = AppTextFieldSize.medium,
  }) {
    return AppTextField(
      key: key,
      controller: controller,
      initialValue: initialValue,
      label: label,
      hint: hint,
      helperText: helperText,
      errorText: errorText,
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      onChanged: onChanged,
      validator: validator,
      keyboardType: TextInputType.multiline,
      textInputAction: TextInputAction.newline,
      maxLines: maxLines,
      minLines: minLines,
      maxLength: maxLength,
      enabled: enabled,
      isRequired: isRequired,
      showCounter: showCounter,
      variant: variant,
      size: size,
    );
  }
}

// Password text field with toggle visibility
class _PasswordTextField extends StatefulWidget {
  const _PasswordTextField({
    super.key,
    this.controller,
    this.initialValue,
    this.label,
    this.hint,
    this.helperText,
    this.errorText,
    this.prefixIcon,
    this.onChanged,
    this.onSubmitted,
    this.validator,
    this.enabled = true,
    this.isRequired = false,
    this.variant = AppTextFieldVariant.outlined,
    this.size = AppTextFieldSize.medium,
  });

  final TextEditingController? controller;
  final String? initialValue;
  final String? label;
  final String? hint;
  final String? helperText;
  final String? errorText;
  final Widget? prefixIcon;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final FormFieldValidator<String>? validator;
  final bool enabled;
  final bool isRequired;
  final AppTextFieldVariant variant;
  final AppTextFieldSize size;

  @override
  State<_PasswordTextField> createState() => __PasswordTextFieldState();
}

class __PasswordTextFieldState extends State<_PasswordTextField> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      key: widget.key,
      controller: widget.controller,
      initialValue: widget.initialValue,
      label: widget.label,
      hint: widget.hint,
      helperText: widget.helperText,
      errorText: widget.errorText,
      prefixIcon: widget.prefixIcon,
      suffixIcon: IconButton(
        icon: Icon(
          _obscureText
              ? Icons.visibility_outlined
              : Icons.visibility_off_outlined,
        ),
        onPressed: () {
          setState(() {
            _obscureText = !_obscureText;
          });
        },
      ),
      onChanged: widget.onChanged,
      onSubmitted: widget.onSubmitted,
      validator: widget.validator,
      keyboardType: TextInputType.visiblePassword,
      textInputAction: TextInputAction.done,
      obscureText: _obscureText,
      enabled: widget.enabled,
      isRequired: widget.isRequired,
      variant: widget.variant,
      size: widget.size,
    );
  }
}
