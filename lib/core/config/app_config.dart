
library;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../main_common.dart';
part 'app_config.g.dart';
enum Environment {
  development,
  staging,
  production;

  bool get isDevelopment => this == Environment.development;
  bool get isStaging => this == Environment.staging;
  bool get isProduction => this == Environment.production;
}

class AppConfig {
  final Environment environment;
  final String baseUrl;
  final String apiVersion;
  final bool enableLogging;
  final bool enableAnalytics;
  final bool enableCrashReporting;
  final Duration apiTimeout;
  final int maxRetryAttempts;
  final String databaseName;
  final Map<String, bool> features;

  const AppConfig({
    required this.environment,
    required this.baseUrl,
    required this.apiVersion,
    required this.enableLogging,
    required this.enableAnalytics,
    required this.enableCrashReporting,
    required this.apiTimeout,
    required this.maxRetryAttempts,
    required this.databaseName,
    required this.features,
  });

  /// Check if a feature is enabled
  bool isFeatureEnabled(String feature) {
    return features[feature] ?? false;
  }

  /// Get feature value
  bool getFeature(String feature) {
    return features[feature] ?? false;
  }

  /// Development configuration
  static const AppConfig development = AppConfig(
    environment: Environment.development,
    baseUrl: 'https://dev-api.pixelzlab.com',
    apiVersion: 'v1',
    enableLogging: true,
    enableAnalytics: false,
    enableCrashReporting: false,
    apiTimeout: Duration(seconds: 60),
    maxRetryAttempts: 5,
    databaseName: 'flutter_clean_dev.db',
    features: {
      'biometric_auth': true,
      'dark_mode': true,
      'push_notifications': false,
      'analytics': false,
      'crash_reporting': false,
      'debug_menu': true,
      'mock_data': true,
      'verbose_logging': true,
      'network_inspector': true,
      'api_cache': true,
    },
  );

  /// Staging configuration
  static const AppConfig staging = AppConfig(
    environment: Environment.staging,
    baseUrl: 'https://staging-api.pixelzlab.com',
    apiVersion: 'v1',
    enableLogging: true,
    enableAnalytics: true,
    enableCrashReporting: true,
    apiTimeout: Duration(seconds: 60),
    maxRetryAttempts: 3,
    databaseName: 'flutter_clean_staging.db',
    features: {
      'biometric_auth': true,
      'dark_mode': true,
      'push_notifications': true,
      'analytics': true,
      'crash_reporting': true,
      'debug_menu': true,
      'mock_data': false,
      'verbose_logging': true,
      'network_inspector': true,
      'api_cache': true,
    },
  );

  /// Production configuration
  static const AppConfig production = AppConfig(
    environment: Environment.production,
    baseUrl: 'https://api.pixelzlab.com',
    apiVersion: 'v1',
    enableLogging: false,
    enableAnalytics: true,
    enableCrashReporting: true,
    apiTimeout: Duration(seconds: 30),
    maxRetryAttempts: 2,
    databaseName: 'flutter_clean_prod.db',
    features: {
      'biometric_auth': true,
      'dark_mode': true,
      'push_notifications': true,
      'analytics': true,
      'crash_reporting': true,
      'debug_menu': false,
      'mock_data': false,
      'verbose_logging': false,
      'network_inspector': false,
      'api_cache': false,
    },
  );
}

/// App Config Provider
///
/// Provides the current app configuration based on environment.
@riverpod
AppConfig appConfig(Ref ref) {
  // In a real app, you might determine this from build configuration
  // For now, we'll use development as default
  const environment = String.fromEnvironment(
    'ENVIRONMENT',
    defaultValue: 'development',
  );

  switch (environment.toLowerCase()) {
    case 'staging':
      return AppConfig.staging;
    case 'production':
      return AppConfig.production;
    case 'development':
    default:
      return AppConfig.development;
  }
}

/// Environment Provider
///
/// Provides the current environment.
@riverpod
Environment environment(Ref ref) {
  return AppConfigManager.current.environment;
}

/// Feature Flag Provider
///
/// Provides whether a specific feature is enabled.
@riverpod
bool isFeatureEnabled(Ref ref, String feature) {
  return AppConfigManager.current.isFeatureEnabled(feature);
}
