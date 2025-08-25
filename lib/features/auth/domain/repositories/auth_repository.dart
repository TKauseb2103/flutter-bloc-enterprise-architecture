import '../../../../core/error/failures.dart';
import '../../../../core/utils/result.dart';
import '../entities/user_entity.dart';

/// Authentication repository interface for domain layer
abstract class AuthRepository {
  /// Login with email and password
  Future<Result<UserEntity, Failure>> login({
    required String email,
    required String password,
    bool rememberMe = false,
  });

  /// Logout current user
  Future<Result<void, Failure>> logout();

  /// Register new user
  Future<Result<UserEntity, Failure>> register({
    required String email,
    required String password,
    String? firstName,
    String? lastName,
  });

  /// Get current user
  Future<Result<UserEntity, Failure>> getCurrentUser();

  /// Refresh authentication token
  Future<Result<UserEntity, Failure>> refreshToken();

  /// Reset password
  Future<Result<void, Failure>> resetPassword(String email);

  /// Change password
  Future<Result<void, Failure>> changePassword({
    required String currentPassword,
    required String newPassword,
  });

  /// Update user profile
  Future<Result<UserEntity, Failure>> updateProfile({
    String? firstName,
    String? lastName,
    String? avatar,
    Map<String, dynamic>? metadata,
  });

  /// Verify email
  Future<Result<void, Failure>> verifyEmail(String token);

  /// Check if user is authenticated
  Future<bool> isAuthenticated();

  /// Get stored authentication token
  Future<String?> getAuthToken();

  /// Clear all authentication data
  Future<Result<void, Failure>> clearAuthData();
}
