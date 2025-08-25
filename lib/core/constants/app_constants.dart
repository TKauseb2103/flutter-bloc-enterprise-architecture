/// Application constants and configuration values
class AppConstants {
  // Private constructor to prevent instantiation
  AppConstants._();

  /// API Configuration
  static const String apiVersion = 'v1';
  static const int apiTimeoutSeconds = 30;
  static const int refreshTokenTimeoutSeconds = 10;
  static const int maxRetryAttempts = 3;
  static const Duration retryDelay = Duration(seconds: 2);

  /// Cache Configuration
  static const Duration defaultCacheExpiry = Duration(hours: 1);
  static const Duration longCacheExpiry = Duration(days: 7);
  static const Duration shortCacheExpiry = Duration(minutes: 15);
  static const int maxCacheSize = 100; // MB
  static const String cacheKey = 'app_cache';

  /// Database Configuration
  static const String databaseName = 'app_database.db';
  static const int databaseVersion = 1;

  /// Security Configuration
  static const int sessionTimeoutMinutes = 30;
  static const int maxLoginAttempts = 5;
  static const Duration lockoutDuration = Duration(minutes: 15);
  static const int passwordMinLength = 8;
  static const int otpLength = 6;
  static const Duration otpExpiry = Duration(minutes: 5);

  /// UI Configuration
  static const Duration animationDuration = Duration(milliseconds: 300);
  static const Duration shortAnimationDuration = Duration(milliseconds: 150);
  static const Duration longAnimationDuration = Duration(milliseconds: 500);
  static const double borderRadius = 12.0;
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;

  /// HTTP Status Codes
  static const int httpStatusOk = 200;
  static const int httpStatusCreated = 201;
  static const int httpStatusNoContent = 204;
  static const int httpStatusBadRequest = 400;
  static const int httpStatusUnauthorized = 401;
  static const int httpStatusForbidden = 403;
  static const int httpStatusNotFound = 404;
  static const int httpStatusConflict = 409;
  static const int httpStatusUnprocessableEntity = 422;
  static const int httpStatusTooManyRequests = 429;
  static const int httpStatusInternalServerError = 500;

  /// Feature Flags
  static const String biometricAuthFeature = 'biometric_auth';
  static const String darkModeFeature = 'dark_mode';
  static const String pushNotificationsFeature = 'push_notifications';
  static const String analyticsFeature = 'analytics';
  static const String crashReportingFeature = 'crash_reporting';

  /// Analytics Events
  static const String loginEvent = 'login';
  static const String logoutEvent = 'logout';
  static const String signupEvent = 'signup';
  static const String passwordResetEvent = 'password_reset';
  static const String profileUpdateEvent = 'profile_update';
  static const String appOpenEvent = 'app_open';
  static const String errorOccurredEvent = 'error_occurred';

  /// Error Messages
  static const String networkErrorMessage =
      'Network connection error. Please check your internet connection.';
  static const String serverErrorMessage =
      'Server error. Please try again later.';
  static const String unknownErrorMessage =
      'An unexpected error occurred. Please try again.';
  static const String authenticationErrorMessage =
      'Authentication failed. Please login again.';
  static const String validationErrorMessage =
      'Please check your input and try again.';
  static const String permissionDeniedMessage =
      'Permission denied. Please check your settings.';

  /// Validation Patterns
  static const String emailPattern =
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
  static const String phonePattern = r'^\+?[1-9]\d{1,14}$';
  static const String passwordPattern =
      r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]';

  /// Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;
  static const int minPageSize = 5;

  /// Logging
  static const String logTag = 'FlutterApp';
  static const bool enableLogging = true;
  static const bool enableNetworkLogging = true;
  static const bool enableAnalyticsLogging = true;
}
