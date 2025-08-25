#!/bin/bash

# 🚀 Run Staging Environment
# This script runs the app in staging mode with staging configuration
# Usage: ./run_staging.sh [debug|release] (default: debug)

MODE=${1:-debug}

echo "🔄 Starting Staging Environment..."
echo "📱 Target: lib/main_staging.dart"
echo "🌍 Environment: Staging"
echo "🔧 Mode: $MODE"
echo "🔗 API: https://staging-api.pixelzlab.com"
echo ""

# Run Flutter app with staging main file
if [ "$MODE" == "release" ]; then
    echo "🚀 Running in RELEASE mode..."
    flutter run -t lib/main_staging.dart --flavor staging --dart-define=ENVIRONMENT=staging --release
else
    echo "🛠️  Running in DEBUG mode..."
    flutter run -t lib/main_staging.dart --flavor staging --dart-define=ENVIRONMENT=staging --debug
fi 