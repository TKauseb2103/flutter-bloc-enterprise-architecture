#!/bin/bash

# 🛠️ Run Development Environment - Debug Mode
# This script runs the app in development mode with debug configuration

echo "🛠️  Starting Development Environment (Debug Mode)..."
echo "📱 Target: lib/main_dev.dart"
echo "🌍 Environment: Development"
echo "🔧 Mode: Debug"
echo "🔗 API: https://dev-api.pixelzlab.com"
echo ""

# Run Flutter app with development main file in debug mode
flutter run -t lib/main_dev.dart --flavor dev --dart-define=ENVIRONMENT=dev --debug 