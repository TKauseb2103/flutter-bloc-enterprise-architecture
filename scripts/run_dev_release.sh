#!/bin/bash

# 🚀 Run Development Environment - Release Mode
# This script runs the app in development mode with release configuration

echo "🚀 Starting Development Environment (Release Mode)..."
echo "📱 Target: lib/main_dev.dart"
echo "🌍 Environment: Development"
echo "🔧 Mode: Release"
echo "🔗 API: https://dev-api.pixelzlab.com"
echo ""

# Run Flutter app with development main file in release mode
flutter run -t lib/main_dev.dart --flavor dev --dart-define=ENVIRONMENT=dev --release 