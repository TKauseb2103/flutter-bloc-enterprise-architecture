/// Storage Service using SharedPreferences
///
/// Provides simple key-value storage for app preferences.
/// Uses SharedPreferences for lightweight data storage.
library;

import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../logging/logger.dart';

/// Storage service for simple key-value storage
class StorageService {
  static SharedPreferences? _prefs;
  static final StorageService _instance = StorageService._internal();

  factory StorageService() => _instance;
  StorageService._internal();

  /// Initialize storage
  Future<void> init() async {
    final logger = ConsoleLogger();

    try {
      _prefs = await SharedPreferences.getInstance();
      logger.info('💾 SharedPreferences initialized');
    } catch (e) {
      logger.error('❌ SharedPreferences initialization failed', error: e);
      rethrow;
    }
  }

  /// Get SharedPreferences instance
  SharedPreferences get prefs {
    if (_prefs == null) {
      throw Exception('StorageService not initialized. Call init() first.');
    }
    return _prefs!;
  }

  // =============================================================================
  // STRING OPERATIONS
  // =============================================================================

  /// Save string value
  Future<bool> setString(String key, String value) async {
    try {
      return await prefs.setString(key, value);
    } catch (e) {
      final logger = ConsoleLogger();
      logger.error('❌ Failed to save string: $key', error: e);
      return false;
    }
  }

  /// Get string value
  String? getString(String key, {String? defaultValue}) {
    try {
      return prefs.getString(key) ?? defaultValue;
    } catch (e) {
      final logger = ConsoleLogger();
      logger.error('❌ Failed to get string: $key', error: e);
      return defaultValue;
    }
  }

  // =============================================================================
  // INTEGER OPERATIONS
  // =============================================================================

  /// Save integer value
  Future<bool> setInt(String key, int value) async {
    try {
      return await prefs.setInt(key, value);
    } catch (e) {
      final logger = ConsoleLogger();
      logger.error('❌ Failed to save int: $key', error: e);
      return false;
    }
  }

  /// Get integer value
  int? getInt(String key, {int? defaultValue}) {
    try {
      return prefs.getInt(key) ?? defaultValue;
    } catch (e) {
      final logger = ConsoleLogger();
      logger.error('❌ Failed to get int: $key', error: e);
      return defaultValue;
    }
  }

  // =============================================================================
  // BOOLEAN OPERATIONS
  // =============================================================================

  /// Save boolean value
  Future<bool> setBool(String key, bool value) async {
    try {
      return await prefs.setBool(key, value);
    } catch (e) {
      final logger = ConsoleLogger();
      logger.error('❌ Failed to save bool: $key', error: e);
      return false;
    }
  }

  /// Get boolean value
  bool? getBool(String key, {bool? defaultValue}) {
    try {
      return prefs.getBool(key) ?? defaultValue;
    } catch (e) {
      final logger = ConsoleLogger();
      logger.error('❌ Failed to get bool: $key', error: e);
      return defaultValue;
    }
  }

  // =============================================================================
  // DOUBLE OPERATIONS
  // =============================================================================

  /// Save double value
  Future<bool> setDouble(String key, double value) async {
    try {
      return await prefs.setDouble(key, value);
    } catch (e) {
      final logger = ConsoleLogger();
      logger.error('❌ Failed to save double: $key', error: e);
      return false;
    }
  }

  /// Get double value
  double? getDouble(String key, {double? defaultValue}) {
    try {
      return prefs.getDouble(key) ?? defaultValue;
    } catch (e) {
      final logger = ConsoleLogger();
      logger.error('❌ Failed to get double: $key', error: e);
      return defaultValue;
    }
  }

  // =============================================================================
  // LIST OPERATIONS
  // =============================================================================

  /// Save string list
  Future<bool> setStringList(String key, List<String> value) async {
    try {
      return await prefs.setStringList(key, value);
    } catch (e) {
      final logger = ConsoleLogger();
      logger.error('❌ Failed to save string list: $key', error: e);
      return false;
    }
  }

  /// Get string list
  List<String>? getStringList(String key, {List<String>? defaultValue}) {
    try {
      return prefs.getStringList(key) ?? defaultValue;
    } catch (e) {
      final logger = ConsoleLogger();
      logger.error('❌ Failed to get string list: $key', error: e);
      return defaultValue;
    }
  }

  // =============================================================================
  // JSON OPERATIONS
  // =============================================================================

  /// Save object as JSON
  Future<bool> setJson(String key, Map<String, dynamic> value) async {
    try {
      final jsonString = jsonEncode(value);
      return await setString(key, jsonString);
    } catch (e) {
      final logger = ConsoleLogger();
      logger.error('❌ Failed to save JSON: $key', error: e);
      return false;
    }
  }

  /// Get object from JSON
  Map<String, dynamic>? getJson(String key,
      {Map<String, dynamic>? defaultValue}) {
    try {
      final jsonString = getString(key);
      if (jsonString != null) {
        return jsonDecode(jsonString) as Map<String, dynamic>;
      }
      return defaultValue;
    } catch (e) {
      final logger = ConsoleLogger();
      logger.error('❌ Failed to get JSON: $key', error: e);
      return defaultValue;
    }
  }

  /// Save list of objects as JSON
  Future<bool> setJsonList(String key, List<Map<String, dynamic>> value) async {
    try {
      final jsonString = jsonEncode(value);
      return await setString(key, jsonString);
    } catch (e) {
      final logger = ConsoleLogger();
      logger.error('❌ Failed to save JSON list: $key', error: e);
      return false;
    }
  }

  /// Get list of objects from JSON
  List<Map<String, dynamic>>? getJsonList(String key,
      {List<Map<String, dynamic>>? defaultValue}) {
    try {
      final jsonString = getString(key);
      if (jsonString != null) {
        final decoded = jsonDecode(jsonString) as List;
        return decoded.cast<Map<String, dynamic>>();
      }
      return defaultValue;
    } catch (e) {
      final logger = ConsoleLogger();
      logger.error('❌ Failed to get JSON list: $key', error: e);
      return defaultValue;
    }
  }

  // =============================================================================
  // UTILITY OPERATIONS
  // =============================================================================

  /// Check if key exists
  bool containsKey(String key) {
    try {
      return prefs.containsKey(key);
    } catch (e) {
      final logger = ConsoleLogger();
      logger.error('❌ Failed to check key existence: $key', error: e);
      return false;
    }
  }

  /// Remove value by key
  Future<bool> remove(String key) async {
    try {
      return await prefs.remove(key);
    } catch (e) {
      final logger = ConsoleLogger();
      logger.error('❌ Failed to remove key: $key', error: e);
      return false;
    }
  }

  /// Clear all data
  Future<bool> clear() async {
    try {
      final logger = ConsoleLogger();
      logger.info('🧹 Clearing all SharedPreferences data');
      return await prefs.clear();
    } catch (e) {
      final logger = ConsoleLogger();
      logger.error('❌ Failed to clear SharedPreferences', error: e);
      return false;
    }
  }

  /// Get all keys
  Set<String> getKeys() {
    try {
      return prefs.getKeys();
    } catch (e) {
      final logger = ConsoleLogger();
      logger.error('❌ Failed to get keys', error: e);
      return <String>{};
    }
  }

  /// Reload preferences from disk
  Future<void> reload() async {
    try {
      await prefs.reload();
      final logger = ConsoleLogger();
      logger.info('🔄 SharedPreferences reloaded');
    } catch (e) {
      final logger = ConsoleLogger();
      logger.error('❌ Failed to reload SharedPreferences', error: e);
    }
  }

  // =============================================================================
  // CONVENIENCE METHODS FOR COMMON KEYS
  // =============================================================================

  /// App theme preference
  Future<bool> setTheme(String theme) => setString('app_theme', theme);
  String getTheme() =>
      getString('app_theme', defaultValue: 'system') ?? 'system';

  /// App language preference
  Future<bool> setLanguage(String language) =>
      setString('app_language', language);
  String getLanguage() => getString('app_language', defaultValue: 'en') ?? 'en';

  /// First launch flag
  Future<bool> setFirstLaunch(bool isFirstLaunch) =>
      setBool('is_first_launch', isFirstLaunch);
  bool isFirstLaunch() =>
      getBool('is_first_launch', defaultValue: true) ?? true;

  /// User onboarding completed
  Future<bool> setOnboardingCompleted(bool completed) =>
      setBool('onboarding_completed', completed);
  bool isOnboardingCompleted() =>
      getBool('onboarding_completed', defaultValue: false) ?? false;

  /// Remember login preference
  Future<bool> setRememberLogin(bool remember) =>
      setBool('remember_login', remember);
  bool getRememberLogin() =>
      getBool('remember_login', defaultValue: false) ?? false;

  /// User preferences
  Future<bool> setUserPreferences(Map<String, dynamic> preferences) =>
      setJson('user_preferences', preferences);
  Map<String, dynamic> getUserPreferences() =>
      getJson('user_preferences', defaultValue: {}) ?? {};
}
 