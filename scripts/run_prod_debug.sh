#!/bin/bash

# 🛠️ Run Production Environment - Debug Mode
# This script runs the app in production mode with debug configuration

echo "🛠️  Starting Production Environment (Debug Mode)..."
echo "📱 Target: lib/main_prod.dart"
echo "🌍 Environment: Production"
echo "🔧 Mode: Debug"
echo "🔗 API: https://api.pixelzlab.com"
echo "⚠️  WARNING: This is PRODUCTION mode!"
echo ""

# Run Flutter app with production main file in debug mode
flutter run -t lib/main_prod.dart --flavor production --dart-define=ENVIRONMENT=production --debug 