#!/bin/bash

# 🚀 Run Staging Environment - Release Mode
# This script runs the app in staging mode with release configuration

echo "🚀 Starting Staging Environment (Release Mode)..."
echo "📱 Target: lib/main_staging.dart"
echo "🌍 Environment: Staging"
echo "🔧 Mode: Release"
echo "🔗 API: https://staging-api.pixelzlab.com"
echo ""

# Run Flutter app with staging main file in release mode
flutter run -t lib/main_staging.dart --flavor staging --dart-define=ENVIRONMENT=staging --release 