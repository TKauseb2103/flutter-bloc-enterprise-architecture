#!/bin/bash

# 🛠️ Run Staging Environment - Debug Mode
# This script runs the app in staging mode with debug configuration

echo "🛠️  Starting Staging Environment (Debug Mode)..."
echo "📱 Target: lib/main_staging.dart"
echo "🌍 Environment: Staging"
echo "🔧 Mode: Debug"
echo "🔗 API: https://staging-api.pixelzlab.com"
echo ""

# Run Flutter app with staging main file in debug mode
flutter run -t lib/main_staging.dart --flavor staging --dart-define=ENVIRONMENT=staging --debug 