import '../../../../core/error/failures.dart';
import '../../../../core/utils/result.dart';
import '../models/user_model.dart';

/// Abstract interface for authentication local data source
abstract class AuthLocalDataSource {
  /// Cache user data locally
  Future<Result<void, Failure>> cacheUser(UserModel user);

  /// Get cached user data
  Future<Result<UserModel, Failure>> getCachedUser();

  /// Check if user is cached
  Future<bool> isUserCached();

  /// Clear cached user data
  Future<Result<void, Failure>> clearUser();

  /// Save authentication token
  Future<Result<void, Failure>> saveAuthToken(String token);

  /// Get authentication token
  Future<String?> getAuthToken();

  /// Save refresh token
  Future<Result<void, Failure>> saveRefreshToken(String token);

  /// Get refresh token
  Future<String?> getRefreshToken();

  /// Clear all auth tokens
  Future<Result<void, Failure>> clearTokens();

  /// Check if user is authenticated (has valid token)
  Future<bool> isAuthenticated();

  /// Save remember me preference
  Future<Result<void, Failure>> saveRememberMe(bool rememberMe);

  /// Get remember me preference
  Future<bool> getRememberMe();
}
