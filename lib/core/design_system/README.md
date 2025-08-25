# 🎨 Enterprise Design System

## 📖 Overview

This is a comprehensive Design System built for enterprise Flutter applications. It provides a consistent, scalable, and maintainable way to build user interfaces across the entire application.

## 🏗️ Architecture

```
lib/core/design_system/
├── colors/                 # Color tokens and palettes
│   └── app_colors.dart     # Complete color system
├── typography/             # Text styles and font system
│   └── app_typography.dart # Typography tokens
├── spacing/                # Layout and spacing system
│   └── app_spacing.dart    # Spacing, sizing, and layout tokens
├── buttons/                # Button components
│   └── app_button.dart     # Comprehensive button system
├── text_fields/            # Input components
│   └── app_text_field.dart # Text field system
├── examples/               # Usage examples
├── design_system.dart      # Barrel file for easy imports
└── README.md              # This documentation
```

## 🚀 Quick Start

### 1. Import the Design System

```dart
import 'package:your_app/core/design_system/design_system.dart';
```

### 2. Use Components

```dart
// Buttons
AppButtonExtensions.primary(
  text: 'Save Changes',
  onPressed: () {},
)

// Text Fields
AppTextFieldExtensions.email(
  label: 'Email Address',
  onChanged: (value) {},
)

// Colors & Typography
Container(
  padding: AppSpacing.paddingMD,
  decoration: BoxDecoration(
    color: AppColors.primary500,
    borderRadius: AppSpacing.borderRadiusMD,
  ),
  child: Text(
    'Hello World',
    style: AppTypography.titleMedium,
  ),
)
```

## 🎨 Design Tokens

### Colors

#### Primary Colors
```dart
AppColors.primary50   // Lightest
AppColors.primary100
AppColors.primary200
AppColors.primary300
AppColors.primary400
AppColors.primary500  // Main primary color
AppColors.primary600
AppColors.primary700
AppColors.primary800
AppColors.primary900  // Darkest
```

#### Semantic Colors
```dart
AppColors.success500  // Green
AppColors.warning500  // Orange
AppColors.error500    // Red
AppColors.info500     // Blue
```

#### Neutral Colors
```dart
AppColors.neutral0    // Pure white
AppColors.neutral100  // Light gray
AppColors.neutral500  // Medium gray
AppColors.neutral900  // Dark gray
AppColors.neutral1000 // Pure black
```

### Typography

#### Display Styles (Large headings)
```dart
AppTypography.displayLarge   // 57px
AppTypography.displayMedium  // 45px
AppTypography.displaySmall   // 36px
```

#### Headline Styles
```dart
AppTypography.headlineLarge  // 32px
AppTypography.headlineMedium // 28px
AppTypography.headlineSmall  // 24px
```

#### Title Styles
```dart
AppTypography.titleLarge     // 22px
AppTypography.titleMedium    // 16px
AppTypography.titleSmall     // 14px
```

#### Body Styles
```dart
AppTypography.bodyLarge      // 16px
AppTypography.bodyMedium     // 14px
AppTypography.bodySmall      // 12px
```

#### Label Styles
```dart
AppTypography.labelLarge     // 14px
AppTypography.labelMedium    // 12px
AppTypography.labelSmall     // 11px
```

### Spacing

#### Spacing Tokens
```dart
AppSpacing.xs    // 4px
AppSpacing.sm    // 8px
AppSpacing.md    // 16px (base)
AppSpacing.lg    // 24px
AppSpacing.xl    // 32px
AppSpacing.xxl   // 48px
AppSpacing.xxxl  // 64px
```

#### Padding & Margin
```dart
AppSpacing.paddingXS         // EdgeInsets.all(4)
AppSpacing.paddingMD         // EdgeInsets.all(16)
AppSpacing.paddingHorizontalLG // EdgeInsets.symmetric(horizontal: 24)
AppSpacing.paddingVerticalSM   // EdgeInsets.symmetric(vertical: 8)
```

#### Border Radius
```dart
AppSpacing.borderRadiusXS    // 2px
AppSpacing.borderRadiusSM    // 4px
AppSpacing.borderRadiusMD    // 8px
AppSpacing.borderRadiusLG    // 12px
AppSpacing.borderRadiusXL    // 16px
```

#### Elevation
```dart
AppSpacing.elevationNone     // 0
AppSpacing.elevationSM       // 2
AppSpacing.elevationMD       // 4
AppSpacing.elevationLG       // 8
```

## 🔘 Button Component

### Basic Usage

```dart
// Primary button
AppButtonExtensions.primary(
  text: 'Save',
  onPressed: () {},
)

// Secondary button
AppButtonExtensions.secondary(
  text: 'Cancel',
  onPressed: () {},
)

// Success button
AppButtonExtensions.success(
  text: 'Confirm',
  onPressed: () {},
)

// Error/Destructive button
AppButtonExtensions.error(
  text: 'Delete',
  onPressed: () {},
)
```

### Advanced Usage

```dart
AppButton(
  text: 'Custom Button',
  variant: AppButtonVariant.primary,
  size: AppButtonSize.large,
  isLoading: false,
  isDisabled: false,
  isFullWidth: true,
  icon: Icons.star,
  iconPosition: IconPosition.leading,
  onPressed: () {},
)
```

### Button Variants
- `AppButtonVariant.primary` - Solid primary color
- `AppButtonVariant.secondary` - Outlined style
- `AppButtonVariant.tertiary` - Text only
- `AppButtonVariant.success` - Success actions
- `AppButtonVariant.warning` - Warning actions
- `AppButtonVariant.error` - Destructive actions
- `AppButtonVariant.info` - Informational actions
- `AppButtonVariant.ghost` - Transparent background

### Button Sizes
- `AppButtonSize.small` - 32px height
- `AppButtonSize.medium` - 40px height (default)
- `AppButtonSize.large` - 48px height
- `AppButtonSize.extraLarge` - 56px height

### Button States
- Normal state
- Loading state (`isLoading: true`)
- Disabled state (`isDisabled: true`)
- With icons (`icon: Icons.star`)
- Full width (`isFullWidth: true`)

## 📝 Text Field Component

### Basic Usage

```dart
// Email field
AppTextFieldExtensions.email(
  label: 'Email Address',
  hint: 'Enter your email',
  onChanged: (value) {},
)

// Password field
AppTextFieldExtensions.password(
  label: 'Password',
  hint: 'Enter your password',
  onChanged: (value) {},
)

// Search field
AppTextFieldExtensions.search(
  hint: 'Search...',
  onChanged: (value) {},
)

// Multiline field
AppTextFieldExtensions.multiline(
  label: 'Comments',
  hint: 'Enter your comments',
  maxLines: 4,
  maxLength: 500,
  showCounter: true,
)
```

### Advanced Usage

```dart
AppTextField(
  label: 'Custom Field',
  hint: 'Enter value',
  helperText: 'This field is required',
  errorText: 'Please enter a valid value',
  prefixIcon: Icon(Icons.person),
  suffixIcon: Icon(Icons.clear),
  variant: AppTextFieldVariant.outlined,
  size: AppTextFieldSize.medium,
  isRequired: true,
  showCounter: false,
  maxLength: 100,
  keyboardType: TextInputType.text,
  textInputAction: TextInputAction.next,
  validator: (value) => value?.isEmpty ?? true ? 'Required' : null,
  onChanged: (value) {},
  onSubmitted: (value) {},
)
```

### Text Field Variants
- `AppTextFieldVariant.outlined` - Default outlined style
- `AppTextFieldVariant.filled` - Filled background style
- `AppTextFieldVariant.underlined` - Underlined style

### Text Field Sizes
- `AppTextFieldSize.small` - 32px height
- `AppTextFieldSize.medium` - 40px height (default)
- `AppTextFieldSize.large` - 48px height
- `AppTextFieldSize.extraLarge` - 56px height

### Text Field Features
- Built-in validation states
- Error messages
- Helper text
- Character counter
- Required field indicator (*)
- Focus states with color changes
- Prefix and suffix icons
- Password visibility toggle

## 📏 Layout Utilities

### Responsive Padding

```dart
Container(
  padding: AppSpacing.responsivePadding(context),
  child: YourWidget(),
)
```

### Spacer Widgets

```dart
Column(
  children: [
    Text('First item'),
    AppSpacing.heightMD, // SizedBox(height: 16)
    Text('Second item'),
    AppSpacing.heightLG, // SizedBox(height: 24)
    Text('Third item'),
  ],
)

Row(
  children: [
    Text('First'),
    AppSpacing.widthSM, // SizedBox(width: 8)
    Text('Second'),
  ],
)
```

### Custom Spacing

```dart
// Custom EdgeInsets
AppSpacing.only(top: 16, bottom: 8)
AppSpacing.symmetric(horizontal: 24, vertical: 12)

// Custom BorderRadius
AppSpacing.radius(12)
AppSpacing.radiusOnly(topLeft: 8, topRight: 8)

// Custom SizedBox
AppSpacing.height(20)
AppSpacing.width(50)
AppSpacing.square(40)
```

## 🎯 Best Practices

### 1. **Consistency**
- Always use design tokens instead of hardcoded values
- Use semantic color names (`AppColors.primary500` not `Color(0xFF2196F3)`)
- Use typography styles instead of custom `TextStyle`

### 2. **Accessibility**
- Ensure sufficient color contrast
- Use semantic button variants
- Provide descriptive labels for form fields

### 3. **Performance**
- Use `const` constructors when possible
- Import only what you need from the design system
- Cache color schemes for theme switching

### 4. **Maintainability**
- Use the barrel file for imports
- Follow naming conventions
- Document custom modifications

## ❌ Anti-Patterns

### Don't do this:
```dart
// ❌ Hardcoded values
Container(
  padding: EdgeInsets.all(16),
  decoration: BoxDecoration(
    color: Color(0xFF2196F3),
    borderRadius: BorderRadius.circular(8),
  ),
  child: Text(
    'Hello',
    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
  ),
)

// ❌ Custom button styles
ElevatedButton(
  style: ElevatedButton.styleFrom(
    backgroundColor: Colors.blue,
    foregroundColor: Colors.white,
  ),
  onPressed: () {},
  child: Text('Button'),
)
```

### Do this instead:
```dart
// ✅ Using design system
Container(
  padding: AppSpacing.paddingMD,
  decoration: BoxDecoration(
    color: AppColors.primary500,
    borderRadius: AppSpacing.borderRadiusMD,
  ),
  child: Text(
    'Hello',
    style: AppTypography.titleMedium,
  ),
)

// ✅ Using design system components
AppButtonExtensions.primary(
  text: 'Button',
  onPressed: () {},
)
```

## 🔄 Migration Guide

### From Old System to Design System

1. **Replace Colors**
   ```dart
   // Old
   Colors.blue → AppColors.primary500
   Colors.red → AppColors.error500
   Colors.grey → AppColors.neutral500
   ```

2. **Replace Typography**
   ```dart
   // Old
   TextStyle(fontSize: 24, fontWeight: FontWeight.bold)
   // New
   AppTypography.headlineSmall
   ```

3. **Replace Spacing**
   ```dart
   // Old
   EdgeInsets.all(16) → AppSpacing.paddingMD
   SizedBox(height: 8) → AppSpacing.heightSM
   BorderRadius.circular(12) → AppSpacing.borderRadiusLG
   ```

4. **Replace Components**
   ```dart
   // Old
   ElevatedButton(...) → AppButtonExtensions.primary(...)
   TextFormField(...) → AppTextFieldExtensions.email(...)
   ```

## 🧪 Testing

### Unit Testing Components

```dart
testWidgets('AppButton should render correctly', (tester) async {
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: AppButtonExtensions.primary(
          text: 'Test Button',
          onPressed: () {},
        ),
      ),
    ),
  );

  expect(find.text('Test Button'), findsOneWidget);
  expect(find.byType(ElevatedButton), findsOneWidget);
});
```

### Golden Tests

```dart
testWidgets('Design system golden test', (tester) async {
  await tester.pumpWidget(MyDesignSystemShowcase());
  await expectLater(
    find.byType(MyDesignSystemShowcase),
    matchesGoldenFile('design_system_showcase.png'),
  );
});
```

## 📱 Platform Considerations

### Material Design 3 Compliance
- All components follow Material Design 3 guidelines
- Support for dynamic color schemes
- Proper elevation and shadow systems

### iOS Adaptation
- Components automatically adapt to platform conventions
- Cupertino-style interactions where appropriate
- Platform-specific font rendering

### Web Support
- Responsive design tokens
- Proper hover and focus states
- Keyboard navigation support

## 🔧 Customization

### Theme Integration

```dart
// In your MaterialApp
MaterialApp(
  theme: ThemeData(
    colorScheme: AppColors.lightColorScheme,
    textTheme: AppTypography.textTheme,
    useMaterial3: true,
  ),
  darkTheme: ThemeData(
    colorScheme: AppColors.darkColorScheme,
    textTheme: AppTypography.darkTextTheme,
    useMaterial3: true,
  ),
  home: MyHomePage(),
)
```

### Custom Components

When creating new components, follow these patterns:

```dart
class MyCustomComponent extends StatelessWidget {
  const MyCustomComponent({
    super.key,
    required this.title,
    this.subtitle,
    this.onTap,
  });

  final String title;
  final String? subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppSpacing.paddingMD,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppSpacing.borderRadiusMD,
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTypography.titleMedium),
          if (subtitle != null) ...[
            AppSpacing.heightXS,
            Text(subtitle!, style: AppTypography.bodySmall),
          ],
        ],
      ),
    );
  }
}
```

## 📈 Future Enhancements

### Planned Components
- [ ] Cards and surfaces
- [ ] Dialogs and modals
- [ ] Navigation components
- [ ] Data display components
- [ ] Form validation system
- [ ] Animation tokens
- [ ] Icon system
- [ ] Layout grids

### Advanced Features
- [ ] Theme builder tool
- [ ] Component playground
- [ ] Accessibility testing tools
- [ ] Performance monitoring
- [ ] Design token documentation generator

## 🤝 Contributing

### Adding New Components
1. Follow the existing patterns
2. Use design tokens consistently
3. Add comprehensive documentation
4. Include usage examples
5. Write tests
6. Update this README

### Design Token Updates
1. Update in the source file
2. Test across all components
3. Update documentation
4. Consider backward compatibility

---

**🎨 Happy building with the Enterprise Design System! 🚀** 