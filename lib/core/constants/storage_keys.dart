/// Storage Keys Constants
///
/// Centralized storage key definitions for all features.
/// This ensures consistency and prevents key conflicts.
library;

/// Storage key definitions
class StorageKeys {
  // Private constructor to prevent instantiation
  StorageKeys._();

  // =============================================================================
  // AUTHENTICATION KEYS
  // =============================================================================

  /// Authentication token key
  static const String authToken = 'auth_token';

  /// Refresh token key
  static const String refreshToken = 'refresh_token';

  /// Cached user data key
  static const String cachedUser = 'cached_user';

  /// Remember me preference key
  static const String rememberMe = 'remember_me';

  /// Biometric enabled key
  static const String biometricEnabled = 'biometric_enabled';

  /// Last login timestamp key
  static const String lastLogin = 'last_login';

  // =============================================================================
  // USER PREFERENCES
  // =============================================================================

  /// Theme preference key
  static const String themePreference = 'theme_preference';

  /// Language preference key
  static const String languagePreference = 'language_preference';

  /// Font size preference key
  static const String fontSizePreference = 'font_size_preference';

  /// User preferences key
  static const String userPreferences = 'user_preferences';

  // =============================================================================
  // APP STATE KEYS
  // =============================================================================

  /// First launch flag key
  static const String firstLaunch = 'is_first_launch';

  /// Onboarding completed key
  static const String onboardingCompleted = 'onboarding_completed';

  /// Tutorial completed key
  static const String tutorialCompleted = 'tutorial_completed';

  /// App version key (for migration purposes)
  static const String appVersion = 'app_version';

  // =============================================================================
  // NOTIFICATION KEYS
  // =============================================================================

  /// Notification settings key
  static const String notificationSettings = 'notification_settings';

  /// Push notification token key
  static const String pushNotificationToken = 'push_notification_token';

  /// Notification permissions key
  static const String notificationPermissions = 'notification_permissions';

  // =============================================================================
  // CACHE KEYS
  // =============================================================================

  /// General app cache key
  static const String appCache = 'app_cache';

  /// Image cache key
  static const String imageCache = 'image_cache';

  /// API response cache key
  static const String apiCache = 'api_cache';

  /// Search history cache key
  static const String searchHistory = 'search_history';

  // =============================================================================
  // ANALYTICS & TRACKING KEYS
  // =============================================================================

  /// Analytics enabled key
  static const String analyticsEnabled = 'analytics_enabled';

  /// Crash reporting enabled key
  static const String crashReportingEnabled = 'crash_reporting_enabled';

  /// Usage statistics key
  static const String usageStatistics = 'usage_statistics';

  /// User session data key
  static const String sessionData = 'session_data';

  // =============================================================================
  // SECURITY KEYS
  // =============================================================================

  /// Device ID key
  static const String deviceId = 'device_id';

  /// Security settings key
  static const String securitySettings = 'security_settings';

  /// Failed login attempts key
  static const String failedLoginAttempts = 'failed_login_attempts';

  /// Account lockout time key
  static const String accountLockoutTime = 'account_lockout_time';

  // =============================================================================
  // FEATURE-SPECIFIC KEYS
  // =============================================================================

  /// Content preferences key
  static const String contentPreferences = 'content_preferences';

  /// Favorite items key
  static const String favoriteItems = 'favorite_items';

  /// Recently viewed key
  static const String recentlyViewed = 'recently_viewed';

  /// Download settings key
  static const String downloadSettings = 'download_settings';

  // =============================================================================
  // UTILITY METHODS
  // =============================================================================

  /// Generate user-specific key
  static String userSpecificKey(String baseKey, String userId) {
    return '${baseKey}_$userId';
  }

  /// Generate feature-specific key
  static String featureKey(String feature, String key) {
    return '${feature}_$key';
  }

  /// Generate timestamped key
  static String timestampedKey(String baseKey) {
    return '${baseKey}_${DateTime.now().millisecondsSinceEpoch}';
  }
}
