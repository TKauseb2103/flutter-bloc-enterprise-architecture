#!/bin/bash

# 🚀 Run Development Environment
# This script runs the app in development mode with dev configuration
# Usage: ./run_dev.sh [debug|release] (default: debug)

MODE=${1:-debug}

echo "🛠️  Starting Development Environment..."
echo "📱 Target: lib/main_dev.dart"
echo "🌍 Environment: Development"
echo "🔧 Mode: $MODE"
echo "🔗 API: https://dev-api.pixelzlab.com"
echo ""

# Run Flutter app with development main file
if [ "$MODE" == "release" ]; then
    echo "🚀 Running in RELEASE mode..."
    flutter run -t lib/main_dev.dart --flavor dev --dart-define=ENVIRONMENT=dev --release
else
    echo "🛠️  Running in DEBUG mode..."
    flutter run -t lib/main_dev.dart --flavor dev --dart-define=ENVIRONMENT=dev --debug
fi 