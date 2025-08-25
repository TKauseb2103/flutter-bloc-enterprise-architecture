#!/bin/bash

# 🚀 Run Production Environment
# This script runs the app in production mode with production configuration
# Usage: ./run_prod.sh [debug|release] (default: debug)

MODE=${1:-debug}

echo "🏭 Starting Production Environment..."
echo "📱 Target: lib/main_prod.dart"
echo "🌍 Environment: Production"
echo "🔧 Mode: $MODE"
echo "🔗 API: https://api.pixelzlab.com"
echo "⚠️  WARNING: This is PRODUCTION mode!"
echo ""

# Run Flutter app with production main file
if [ "$MODE" == "release" ]; then
    echo "🚀 Running in RELEASE mode..."
    flutter run -t lib/main_prod.dart --flavor production --dart-define=ENVIRONMENT=production --release
else
    echo "🛠️  Running in DEBUG mode..."
    flutter run -t lib/main_prod.dart --flavor production --dart-define=ENVIRONMENT=production --debug
fi 