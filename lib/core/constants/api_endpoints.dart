/// API Endpoints Constants
///
/// Centralized API endpoint definitions for all features.
/// This ensures consistency and makes endpoint changes easier to manage.
library;

/// API endpoint paths
class ApiEndpoints {
  // Private constructor to prevent instantiation
  ApiEndpoints._();

  // =============================================================================
  // BASE PATHS
  // =============================================================================

  /// API base path with version
  static const String _baseApi = '/api/v1';

  /// Authentication base path
  static const String _authBase = '$_baseApi/auth';

  /// User management base path
  static const String _userBase = '$_baseApi/users';

  /// Content base path
  static const String _contentBase = '$_baseApi/content';

  // =============================================================================
  // AUTHENTICATION ENDPOINTS
  // =============================================================================

  /// Login endpoint
  static const String login = '$_authBase/login';

  /// Logout endpoint
  static const String logout = '$_authBase/logout';

  /// Register endpoint
  static const String register = '$_authBase/register';

  /// Refresh token endpoint
  static const String refreshToken = '$_authBase/refresh';

  /// Reset password endpoint
  static const String resetPassword = '$_authBase/reset-password';

  /// Change password endpoint
  static const String changePassword = '$_authBase/change-password';

  /// Verify email endpoint
  static const String verifyEmail = '$_authBase/verify-email';

  /// Get current user endpoint
  static const String currentUser = '$_authBase/me';

  // =============================================================================
  // USER MANAGEMENT ENDPOINTS
  // =============================================================================

  /// User profile endpoint
  static const String userProfile = '$_userBase/profile';

  /// Update profile endpoint
  static const String updateProfile = '$_userBase/profile';

  /// User preferences endpoint
  static const String userPreferences = '$_userBase/preferences';

  /// User avatar upload endpoint
  static const String uploadAvatar = '$_userBase/avatar';

  // =============================================================================
  // CONTENT ENDPOINTS (Example for future features)
  // =============================================================================

  /// Get popular content
  static const String popularContent = '$_contentBase/popular';

  /// Search content
  static String searchContent(String query) => '$_contentBase/search?q=$query';

  /// Get content by ID
  static String contentById(String id) => '$_contentBase/$id';

  /// Content categories
  static const String contentCategories = '$_contentBase/categories';

  // =============================================================================
  // UTILITY METHODS
  // =============================================================================

  /// Build endpoint with path parameters
  static String buildPath(String baseEndpoint, Map<String, String> params) {
    String endpoint = baseEndpoint;
    params.forEach((key, value) {
      endpoint = endpoint.replaceAll('{$key}', value);
    });
    return endpoint;
  }

  /// Build endpoint with query parameters
  static String buildQuery(
      String baseEndpoint, Map<String, String> queryParams) {
    if (queryParams.isEmpty) return baseEndpoint;

    final queryString =
        queryParams.entries.map((e) => '${e.key}=${e.value}').join('&');

    return '$baseEndpoint?$queryString';
  }

  // =============================================================================
  // HEALTH & MONITORING ENDPOINTS
  // =============================================================================

  /// Health check endpoint
  static const String health = '/health';

  /// API status endpoint
  static const String status = '/status';

  /// Version endpoint
  static const String version = '/version';
}
