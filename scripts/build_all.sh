#!/bin/bash

# 🏗️ Build All Environments
# This script builds APKs for all environments

echo "🏗️  Building All Environments..."
echo ""

# Create build directory
mkdir -p build/releases

# Build Development APK
echo "🛠️  Building Development APK..."
flutter build apk -t lib/main_dev.dart --flavor dev --dart-define=ENVIRONMENT=dev --release
cp build/app/outputs/flutter-apk/app-dev-release.apk build/releases/app-dev.apk
echo "✅ Development APK: build/releases/app-dev.apk"
echo ""

# Build Staging APK
echo "🔄 Building Staging APK..."
flutter build apk -t lib/main_staging.dart --flavor staging --dart-define=ENVIRONMENT=staging --release
cp build/app/outputs/flutter-apk/app-staging-release.apk build/releases/app-staging.apk
echo "✅ Staging APK: build/releases/app-staging.apk"
echo ""

# Build Production APK
echo "🏭 Building Production APK..."
flutter build apk -t lib/main_prod.dart --flavor production --dart-define=ENVIRONMENT=production --release
cp build/app/outputs/flutter-apk/app-production-release.apk build/releases/app-production.apk
echo "✅ Production APK: build/releases/app-production.apk"
echo ""

echo "🎉 All builds completed!"
echo "📁 Check build/releases/ folder for APK files" 