#!/bin/bash

# 🚀 Run Production Environment - Release Mode
# This script runs the app in production mode with release configuration

echo "🚀 Starting Production Environment (Release Mode)..."
echo "📱 Target: lib/main_prod.dart"
echo "🌍 Environment: Production"
echo "🔧 Mode: Release"
echo "🔗 API: https://api.pixelzlab.com"
echo "⚠️  WARNING: This is PRODUCTION mode!"
echo ""

# Run Flutter app with production main file in release mode
flutter run -t lib/main_prod.dart --flavor production --dart-define=ENVIRONMENT=production --release 