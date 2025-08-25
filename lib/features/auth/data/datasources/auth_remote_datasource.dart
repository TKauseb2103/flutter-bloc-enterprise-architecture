import '../../../../core/error/failures.dart';
import '../../../../core/utils/result.dart';
import '../models/user_model.dart';

/// Abstract interface for authentication remote data source
abstract class AuthRemoteDataSource {
  /// Login with email and password
  Future<Result<UserModel, Failure>> login({
    required String email,
    required String password,
    bool rememberMe = false,
  });

  /// Logout current user
  Future<Result<void, Failure>> logout();

  /// Register new user
  Future<Result<UserModel, Failure>> register({
    required String email,
    required String password,
    String? firstName,
    String? lastName,
  });

  /// Get current user from server
  Future<Result<UserModel, Failure>> getCurrentUser();

  /// Refresh authentication token
  Future<Result<UserModel, Failure>> refreshToken();

  /// Reset password
  Future<Result<void, Failure>> resetPassword(String email);

  /// Change password
  Future<Result<void, Failure>> changePassword({
    required String currentPassword,
    required String newPassword,
  });

  /// Update user profile
  Future<Result<UserModel, Failure>> updateProfile({
    String? firstName,
    String? lastName,
    String? avatar,
    Map<String, dynamic>? metadata,
  });

  /// Verify email
  Future<Result<void, Failure>> verifyEmail(String token);
}
