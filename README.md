# Flutter BLoC Clean Architecture Project

A comprehensive Flutter application demonstrating Clean Architecture principles with BLoC pattern for state management. This project showcases enterprise-level architecture with multi-environment support, comprehensive testing, and modern development practices.

## 🏗️ Project Architecture

This project follows **Clean Architecture** with clear separation of concerns and multi-environment configuration:

```
lib/
├── core/                    # Core Infrastructure
│   ├── api/                 # API Service Layer
│   ├── common/              # Common Components & Utilities
│   ├── config/              # App Configuration Management
│   │   ├── app_config.dart  # Environment configurations
│   │   └── app_config.g.dart # Generated config
│   ├── constants/           # App Constants
│   │   ├── api_endpoints.dart
│   │   ├── app_constants.dart
│   │   └── storage_keys.dart
│   ├── database/            # Database Layer
│   ├── design_system/       # Design System Components
│   │   ├── buttons/         # Button components
│   │   ├── colors/          # Color schemes
│   │   ├── spacing/         # Spacing system
│   │   ├── text_fields/     # Input components
│   │   └── typography/      # Typography system
│   ├── di/                  # Dependency Injection
│   │   ├── injection_container.dart
│   │   └── service_locator.dart
│   ├── error/               # Error Handling
│   ├── logging/             # Logging System
│   ├── network/             # Network Layer
│   │   ├── dio_client.dart  # HTTP client
│   │   └── network_info.dart
│   ├── storage/             # Storage Services
│   ├── usecases/            # Base Use Cases
│   └── utils/               # Utilities & Extensions
├── features/                # Feature Modules
│   ├── auth/                # Authentication Feature
│   │   ├── data/            # Data Layer
│   │   │   ├── datasources/ # Remote & Local Data Sources
│   │   │   ├── models/      # Data Models
│   │   │   └── repositories/ # Repository Implementations
│   │   ├── domain/          # Domain Layer
│   │   │   ├── entities/    # Business Entities
│   │   │   ├── repositories/ # Repository Contracts
│   │   │   └── usecases/    # Business Use Cases
│   │   └── presentation/    # Presentation Layer
│   │       ├── bloc/        # BLoC State Management
│   │       ├── pages/       # UI Pages
│   │       └── widgets/     # UI Components
│   └── home/                # Home Feature
├── l10n/                    # Internationalization
│   ├── app_en.arb          # English translations
│   ├── app_es.arb          # Spanish translations
│   └── app_localizations.dart
├── main.dart                # Default entry point
├── main_common.dart         # Common app logic
├── main_dev.dart           # Development entry point
├── main_staging.dart       # Staging entry point
└── main_prod.dart          # Production entry point
```

## 🚀 Features & Tech Stack

### Core Features
- **Multi-Environment Support**: Development, Staging, Production
- **Clean Architecture**: Separation of presentation, domain, and data layers
- **BLoC Pattern**: Reactive state management with flutter_bloc
- **Dependency Injection**: Using GetIt + Riverpod for service location
- **Internationalization**: Support for multiple languages (English, Spanish)
- **Theme Support**: Light and dark themes with Material Design 3
- **Comprehensive Testing**: Unit, Widget, and Integration tests
- **Enterprise Architecture**: Scalable and maintainable code structure

### Key Dependencies
```yaml
# State Management & Architecture
flutter_bloc: ^8.1.6              # BLoC pattern implementation
bloc: ^8.1.4                      # Core BLoC library
flutter_riverpod: ^2.5.1          # Modern DI framework
riverpod_annotation: ^2.3.5       # Code generation for Riverpod

# Dependency Injection
get_it: ^7.7.0                    # Service locator

# HTTP & Networking
dio: ^5.4.3+1                     # HTTP client
pretty_dio_logger: ^1.4.0         # Request/Response logging
dio_cache_interceptor: ^3.5.0     # HTTP caching
connectivity_plus: ^6.0.3         # Network connectivity

# Code Generation & Serialization
freezed: ^3.0.0-0.0.dev          # Data classes generation
json_annotation: ^4.9.0          # JSON serialization
riverpod_generator: ^2.6.4       # Riverpod code generation
build_runner: ^2.4.14            # Code generation runner

# Storage & Database
flutter_secure_storage: ^9.2.3   # Secure storage
shared_preferences: ^2.5.3       # Simple key-value storage
sqflite: ^2.4.2                  # SQLite database
path_provider: ^2.1.4            # File system paths

# UI & UX
google_fonts: ^6.2.0             # Custom fonts
cached_network_image: ^3.4.1     # Image caching
flutter_localizations: SDK       # Internationalization
cupertino_icons: ^1.0.6          # iOS style icons

# Development & Testing
bloc_test: ^9.0.0                # BLoC testing utilities
mocktail: ^1.0.4                 # Mocking framework
flutter_lints: ^3.0.0            # Linting rules
logger: ^2.0.2+1                 # Logging utilities
```

## 🛠️ Development Setup

### Prerequisites
- **Flutter SDK**: `>=3.3.0 <4.0.0`
- **Dart SDK**: Latest stable version
- **IDE**: VS Code or Android Studio with Flutter plugins
- **Device**: Android/iOS device or emulator

### Installation & Setup

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd Flutter-Bloc-Clean-Coding
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate required code**
   ```bash
   # Generate all code (Freezed, JSON, Riverpod)
   flutter packages pub run build_runner build --delete-conflicting-outputs
   
   # For development with file watching
   flutter packages pub run build_runner watch --delete-conflicting-outputs
   ```

4. **Generate localization files**
   ```bash
   flutter gen-l10n
   ```

5. **Verify installation**
   ```bash
   flutter doctor
   flutter analyze
   flutter test
   ```

## 🌍 Multi-Environment Configuration

### Available Environments

#### Development Environment
```bash
# Run development environment
flutter run -t lib/main_dev.dart --flavor dev --dart-define=ENVIRONMENT=dev

# Using scripts
./scripts/run_dev.sh debug    # Debug mode
./scripts/run_dev.sh release  # Release mode
```
- **API Endpoint**: `https://dev-api.pixelzlab.com`
- **Features**: Full logging, debug tools enabled
- **Purpose**: Development and testing

#### Staging Environment
```bash
# Run staging environment
flutter run -t lib/main_staging.dart --flavor staging --dart-define=ENVIRONMENT=staging

# Using scripts
./scripts/run_staging.sh debug    # Debug mode
./scripts/run_staging.sh release  # Release mode
```
- **API Endpoint**: `https://staging-api.pixelzlab.com`
- **Features**: Limited logging, pre-production testing
- **Purpose**: QA and client review

#### Production Environment
```bash
# Run production environment
flutter run -t lib/main_prod.dart --flavor production --dart-define=ENVIRONMENT=production

# Using scripts
./scripts/run_prod.sh debug    # Debug mode (not recommended)
./scripts/run_prod.sh release  # Release mode
```
- **API Endpoint**: `https://api.pixelzlab.com`
- **Features**: Minimal logging, optimized performance
- **Purpose**: Live production app

### VS Code Debug Configurations

The project includes pre-configured debug options in VS Code:

- **Debug Dev** - Development environment in debug mode
- **Release Dev** - Development environment in release mode
- **Debug Staging** - Staging environment in debug mode
- **Release Staging** - Staging environment in release mode
- **Debug Prod** - Production environment in debug mode
- **Release Prod** - Production environment in release mode

**Usage**: Press `F5` or `Run > Start Debugging` and select your desired configuration.

## 📱 Building for Production

### Android Builds

```bash
# Debug APK
flutter build apk --debug -t lib/main_prod.dart --flavor production

# Release APK
flutter build apk --release -t lib/main_prod.dart --flavor production

# App Bundle for Play Store
flutter build appbundle --release -t lib/main_prod.dart --flavor production

# Build with specific environment
flutter build apk --release -t lib/main_staging.dart --flavor staging --dart-define=ENVIRONMENT=staging
```

### iOS Builds

```bash
# Debug build
flutter build ios --debug -t lib/main_prod.dart --flavor production

# Release build
flutter build ios --release -t lib/main_prod.dart --flavor production

# Build with specific environment
flutter build ios --release -t lib/main_staging.dart --flavor staging --dart-define=ENVIRONMENT=staging
```

### Build Scripts

Use the included build scripts for consistent builds:

```bash
# Build all environments and modes
./scripts/build_all.sh

# Individual environment builds
./scripts/run_dev.sh release
./scripts/run_staging.sh release
./scripts/run_prod.sh release
```

## 🧪 Testing Strategy

### Running Tests

```bash
# Run all tests
flutter test

# Run tests with coverage
flutter test --coverage

# Run specific test files
flutter test test/features/auth/domain/usecases/login_usecase_test.dart

# Run tests in specific directory
flutter test test/features/auth/

# Integration tests
flutter drive --target=test_driver/app.dart
```

### Test Structure

```
test/
├── features/
│   └── auth/
│       ├── domain/
│       │   ├── entities/
│       │   │   └── user_entity_test.dart
│       │   └── usecases/
│       │       └── login_usecase_test.dart
│       └── presentation/
│           └── bloc/
│               └── auth_bloc_test.dart
└── helpers/
    └── test_helpers.dart
```

### Test Categories

- **Unit Tests**: Business logic, use cases, repositories
- **Widget Tests**: UI components and pages
- **Integration Tests**: End-to-end user flows
- **BLoC Tests**: State management testing with bloc_test

## 🔧 Essential Flutter Commands

### Development Commands

```bash
# Basic setup
flutter doctor                                    # Check Flutter installation
flutter pub get                                   # Install dependencies
flutter pub upgrade                               # Upgrade dependencies
flutter pub outdated                              # Check for outdated packages

# Code generation
flutter packages pub run build_runner build --delete-conflicting-outputs    # Generate code once
flutter packages pub run build_runner watch --delete-conflicting-outputs    # Watch for changes
flutter packages pub run build_runner clean                                 # Clean generated files

# Localization
flutter gen-l10n                                  # Generate localization files

# Analysis and quality
flutter analyze                                   # Static analysis
flutter format .                                  # Format code
flutter test                                      # Run tests
flutter test --coverage                           # Run tests with coverage

# Cleaning
flutter clean                                     # Clean build files
flutter pub cache clean                           # Clean pub cache
```

### Build Commands

```bash
# Development builds
flutter run                                       # Default debug build
flutter run --release                            # Release mode
flutter run --profile                            # Profile mode
flutter run -t lib/main_dev.dart                # Specific entry point

# Production builds
flutter build apk                                # Android APK
flutter build appbundle                          # Android App Bundle
flutter build ios                                # iOS build
flutter build web                                # Web build

# Platform-specific commands
flutter build apk --split-per-abi               # Split APKs by architecture
flutter build ios --release --no-codesign       # iOS without code signing
flutter build web --release --web-renderer canvaskit  # Web with CanvasKit
```

### Debugging Commands

```bash
# Device management
flutter devices                                  # List connected devices
flutter emulators                               # List available emulators
flutter emulators --launch <emulator_id>        # Launch emulator

# Debugging tools
flutter logs                                     # View device logs
flutter screenshot                              # Take screenshot
flutter attach                                  # Attach to running app

# Performance analysis
flutter run --profile                           # Profile mode for performance
flutter drive --profile                         # Performance testing
```

## 📊 Project Architecture Details

### Clean Architecture Layers

1. **Presentation Layer** (`features/*/presentation/`)
   - **Pages**: UI screens and navigation
   - **Widgets**: Reusable UI components  
   - **BLoC**: State management and business logic coordination

2. **Domain Layer** (`features/*/domain/`)
   - **Entities**: Core business objects
   - **Use Cases**: Business logic operations
   - **Repositories**: Data access contracts

3. **Data Layer** (`features/*/data/`)
   - **Models**: Data transfer objects
   - **Data Sources**: Remote (API) and Local (Database) data access
   - **Repository Implementations**: Concrete repository implementations

4. **Core Layer** (`core/`)
   - **Infrastructure**: DI, networking, storage, logging
   - **Design System**: UI components and theming
   - **Common**: Shared utilities and base classes

### Dependency Injection Flow

```dart
// Initialization in main.dart
await InjectionContainer.init();

// Service access
final authRepository = ServiceLocator.authRepository;
final loginUseCase = ServiceLocator.loginUseCase;

// BLoC creation
final authBloc = ServiceLocator.createAuthBloc();
```

### Environment Configuration

```dart
// Environment-specific configuration
AppConfig.development    // Development settings
AppConfig.staging       // Staging settings  
AppConfig.production    // Production settings

// Feature flags
final isFeatureEnabled = config.isFeatureEnabled('darkMode');
```

## 🌐 Internationalization

### Supported Languages
- **English (en)**: Default language
- **Spanish (es)**: Secondary language

### Adding New Languages

1. **Create translation file**
   ```bash
   # Add new .arb file
   touch lib/l10n/app_fr.arb  # For French
   ```

2. **Update l10n.yaml**
   ```yaml
   arb-dir: lib/l10n
   template-arb-file: app_en.arb
   output-localization-file: app_localizations.dart
   ```

3. **Generate localization files**
   ```bash
   flutter gen-l10n
   ```

4. **Use in code**
   ```dart
   Text(AppLocalizations.of(context)!.hello)
   ```

## 🎨 Design System

### Theme Configuration
- **Material Design 3**: Modern design system
- **Light Theme**: Default appearance
- **Dark Theme**: System-based dark mode
- **Custom Colors**: Brand-specific color palette
- **Typography**: Google Fonts integration

### Component Usage
```dart
// Using design system components
AppButton.primary(
  text: 'Login',
  onPressed: () {},
)

AppTextField(
  label: 'Email',
  validator: EmailValidator(),
)
```

## 🚀 Deployment

### Continuous Integration

```yaml
# .github/workflows/ci.yml example
name: CI/CD Pipeline
on: [push, pull_request]
jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: subosito/flutter-action@v2
      - run: flutter pub get
      - run: flutter packages pub run build_runner build --delete-conflicting-outputs
      - run: flutter test --coverage
      - run: flutter build apk --release
```

### Release Process

1. **Staging Deployment**
   ```bash
   flutter build appbundle --release -t lib/main_staging.dart --flavor staging
   ```

2. **Production Deployment**
   ```bash
   flutter build appbundle --release -t lib/main_prod.dart --flavor production
   ```

3. **Version Management**
   ```bash
   # Update version in pubspec.yaml
   version: 1.0.1+2
   
   # Build with version
   flutter build appbundle --build-name=1.0.1 --build-number=2
   ```

## 📚 Learning Resources

- [Flutter BLoC Documentation](https://bloclibrary.dev/)
- [Clean Architecture by Uncle Bob](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)
- [Flutter Best Practices](https://flutter.dev/docs/development/best-practices)
- [Riverpod Documentation](https://riverpod.dev/)
- [Dependency Injection with GetIt](https://pub.dev/packages/get_it)

## 🤝 Contributing

1. **Fork the repository**
2. **Create feature branch**: `git checkout -b feature/new-feature`
3. **Run code generation**: `flutter packages pub run build_runner build --delete-conflicting-outputs`
4. **Run tests**: `flutter test`
5. **Commit changes**: `git commit -am 'Add new feature'`
6. **Push to branch**: `git push origin feature/new-feature`
7. **Submit Pull Request**

### Development Guidelines

- Follow Clean Architecture principles
- Write comprehensive tests for new features
- Use BLoC pattern for state management
- Implement proper error handling
- Add internationalization support
- Follow the established code style

## 🐛 Troubleshooting

### Common Issues

```bash
# Code generation issues
flutter packages pub run build_runner clean
flutter packages pub run build_runner build --delete-conflicting-outputs

# Dependency conflicts
flutter pub deps
flutter pub cache repair

# Platform-specific issues
flutter clean
flutter pub get
flutter run
```

### Performance Optimization

```bash
# Analyze bundle size
flutter build apk --analyze-size

# Profile app performance  
flutter run --profile

# Check for unnecessary rebuilds
flutter run --trace-widget-builds
```

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 👨‍💻 Author

Enterprise Flutter application demonstrating Clean Architecture with BLoC pattern, multi-environment support, and modern development practices.

---

**Note**: This project serves as a comprehensive example of enterprise Flutter development. Adapt the architecture and patterns to your specific needs while maintaining the core principles of Clean Architecture and separation of concerns.

