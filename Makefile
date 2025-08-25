# 🚀 Flutter Multi-Environment Makefile
# Enterprise-level build and run commands for different environments

.PHONY: help dev staging prod build-all clean install test format lint analyze

# Default target
help:
	@echo "🚀 Flutter Multi-Environment Commands"
	@echo ""
	@echo "📱 Run Commands:"
	@echo "  make dev      - Run development environment"
	@echo "  make staging  - Run staging environment"  
	@echo "  make prod     - Run production environment"
	@echo ""
	@echo "🏗️  Build Commands:"
	@echo "  make build-dev     - Build development APK"
	@echo "  make build-staging - Build staging APK"
	@echo "  make build-prod    - Build production APK"
	@echo "  make build-all     - Build all environments"
	@echo ""
	@echo "🧪 Development Commands:"
	@echo "  make install  - Install dependencies"
	@echo "  make test     - Run all tests"
	@echo "  make format   - Format code"
	@echo "  make lint     - Run linter"
	@echo "  make analyze  - Analyze code"
	@echo "  make clean    - Clean build files"
	@echo ""

# === RUN COMMANDS ===

dev:
	@echo "🛠️  Starting Development Environment..."
	@echo "📱 Target: lib/main_dev.dart"
	@echo "🌍 Environment: Development"
	@echo "🔗 API: https://dev-api.pixelzlab.com"
	@echo ""
	flutter run -t lib/main_dev.dart --flavor dev --dart-define=ENVIRONMENT=dev

staging:
	@echo "🔄 Starting Staging Environment..."
	@echo "📱 Target: lib/main_staging.dart"
	@echo "🌍 Environment: Staging"
	@echo "🔗 API: https://staging-api.pixelzlab.com"
	@echo ""
	flutter run -t lib/main_staging.dart --flavor staging --dart-define=ENVIRONMENT=staging

prod:
	@echo "🏭 Starting Production Environment..."
	@echo "📱 Target: lib/main_prod.dart"
	@echo "🌍 Environment: Production"
	@echo "🔗 API: https://api.pixelzlab.com"
	@echo "⚠️  WARNING: This is PRODUCTION mode!"
	@echo ""
	flutter run -t lib/main_prod.dart --flavor production --dart-define=ENVIRONMENT=production

# === BUILD COMMANDS ===

build-dev:
	@echo "🛠️  Building Development APK..."
	flutter build apk -t lib/main_dev.dart --flavor dev --dart-define=ENVIRONMENT=dev --release
	@echo "✅ Development APK built successfully!"

build-staging:
	@echo "🔄 Building Staging APK..."
	flutter build apk -t lib/main_staging.dart --flavor staging --dart-define=ENVIRONMENT=staging --release
	@echo "✅ Staging APK built successfully!"

build-prod:
	@echo "🏭 Building Production APK..."
	flutter build apk -t lib/main_prod.dart --flavor production --dart-define=ENVIRONMENT=production --release
	@echo "✅ Production APK built successfully!"

build-all:
	@echo "🏗️  Building All Environments..."
	@mkdir -p build/releases
	
	@echo ""
	@echo "🛠️  Building Development APK..."
	flutter build apk -t lib/main_dev.dart --flavor dev --dart-define=ENVIRONMENT=dev --release
	@cp build/app/outputs/flutter-apk/app-dev-release.apk build/releases/app-dev.apk || true
	@echo "✅ Development APK: build/releases/app-dev.apk"
	
	@echo ""
	@echo "🔄 Building Staging APK..."
	flutter build apk -t lib/main_staging.dart --flavor staging --dart-define=ENVIRONMENT=staging --release
	@cp build/app/outputs/flutter-apk/app-staging-release.apk build/releases/app-staging.apk || true
	@echo "✅ Staging APK: build/releases/app-staging.apk"
	
	@echo ""
	@echo "🏭 Building Production APK..."
	flutter build apk -t lib/main_prod.dart --flavor production --dart-define=ENVIRONMENT=production --release
	@cp build/app/outputs/flutter-apk/app-production-release.apk build/releases/app-production.apk || true
	@echo "✅ Production APK: build/releases/app-production.apk"
	
	@echo ""
	@echo "🎉 All builds completed!"
	@echo "📁 Check build/releases/ folder for APK files"

# === DEVELOPMENT COMMANDS ===

install:
	@echo "📦 Installing dependencies..."
	flutter pub get
	flutter pub deps
	@echo "✅ Dependencies installed!"

test:
	@echo "🧪 Running tests..."
	flutter test --coverage
	@echo "✅ Tests completed!"

format:
	@echo "🎨 Formatting code..."
	dart format lib/ test/
	@echo "✅ Code formatted!"

lint:
	@echo "🔍 Running linter..."
	flutter analyze
	@echo "✅ Linting completed!"

analyze:
	@echo "📊 Analyzing code..."
	flutter analyze --fatal-infos
	dart pub deps
	@echo "✅ Analysis completed!"

clean:
	@echo "🧹 Cleaning build files..."
	flutter clean
	flutter pub get
	@echo "✅ Clean completed!"

# === iOS BUILD COMMANDS (Bonus) ===

build-ios-dev:
	@echo "🍎 Building iOS Development..."
	flutter build ios -t lib/main_dev.dart --flavor dev --dart-define=ENVIRONMENT=dev --release

build-ios-staging:
	@echo "🍎 Building iOS Staging..."
	flutter build ios -t lib/main_staging.dart --flavor staging --dart-define=ENVIRONMENT=staging --release

build-ios-prod:
	@echo "🍎 Building iOS Production..."
	flutter build ios -t lib/main_prod.dart --flavor production --dart-define=ENVIRONMENT=production --release

# === RELEASE COMMANDS ===

release-dev:
	@echo "🚀 Creating Development Release..."
	make build-dev
	@echo "📱 Development release ready for testing!"

release-staging:
	@echo "🚀 Creating Staging Release..."
	make build-staging
	@echo "📱 Staging release ready for QA!"

release-prod:
	@echo "🚀 Creating Production Release..."
	make build-prod
	@echo "📱 Production release ready for store!" 