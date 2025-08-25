import '../../../../core/error/failures.dart';
import '../../../../core/logging/logger.dart';
import '../../../../core/network/network_info.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_datasource.dart';
import '../datasources/auth_remote_datasource.dart';

/// Implementation of authentication repository
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final AuthLocalDataSource _localDataSource;
  final NetworkInfo _networkInfo;
  final Logger _logger;

  const AuthRepositoryImpl({
    required AuthRemoteDataSource remoteDataSource,
    required AuthLocalDataSource localDataSource,
    required NetworkInfo networkInfo,
    required Logger logger,
  })  : _remoteDataSource = remoteDataSource,
        _localDataSource = localDataSource,
        _networkInfo = networkInfo,
        _logger = logger;

  @override
  Future<Result<UserEntity, Failure>> login({
    required String email,
    required String password,
    bool rememberMe = false,
  }) async {
    if (await _networkInfo.isConnected) {
      _logger.info('🌐 Login with network connection');

      final result = await _remoteDataSource.login(
        email: email,
        password: password,
        rememberMe: rememberMe,
      );

      return result.fold(
        (failure) => Error(failure),
        (userModel) async {
          final user = userModel.toEntity();

          // Cache user and save remember preference
          await _localDataSource.cacheUser(userModel);
          await _localDataSource.saveRememberMe(rememberMe);

          _logger.info('✅ User logged in and cached: ${user.id}');
          return Success(user);
        },
      );
    } else {
      _logger.warning('📵 No network connection for login');
      return const Error(NetworkFailure(
        message:
            'No internet connection. Please check your network and try again.',
        code: 'NO_CONNECTION',
      ));
    }
  }

  @override
  Future<Result<void, Failure>> logout() async {
    try {
      _logger.info('🚪 Logging out user');

      // Try remote logout if connected
      if (await _networkInfo.isConnected) {
        final remoteResult = await _remoteDataSource.logout();
        if (remoteResult.isError) {
          _logger
              .warning('⚠️ Remote logout failed, continuing with local logout');
        }
      }

      // Always clear local data
      await _localDataSource.clearUser();
      await _localDataSource.clearTokens();

      _logger.info('✅ User logged out successfully');
      return const Success(null);
    } catch (e) {
      _logger.error('💥 Error during logout', error: e);
      return Error(UnknownFailure(
        message: 'An unexpected error occurred during logout',
        data: e,
      ));
    }
  }

  @override
  Future<Result<UserEntity, Failure>> register({
    required String email,
    required String password,
    String? firstName,
    String? lastName,
  }) async {
    if (await _networkInfo.isConnected) {
      _logger.info('📝 Register with network connection');

      final result = await _remoteDataSource.register(
        email: email,
        password: password,
        firstName: firstName,
        lastName: lastName,
      );

      return result.fold(
        (failure) => Error(failure),
        (userModel) async {
          final user = userModel.toEntity();

          // Cache user after successful registration
          await _localDataSource.cacheUser(userModel);

          _logger.info('✅ User registered and cached: ${user.id}');
          return Success(user);
        },
      );
    } else {
      _logger.warning('📵 No network connection for registration');
      return const Error(NetworkFailure(
        message:
            'No internet connection. Registration requires network access.',
        code: 'NO_CONNECTION',
      ));
    }
  }

  @override
  Future<Result<UserEntity, Failure>> getCurrentUser() async {
    try {
      _logger.info('👤 Getting current user');

      // First try to get from network if connected
      if (await _networkInfo.isConnected) {
        final remoteResult = await _remoteDataSource.getCurrentUser();

        if (remoteResult.isSuccess) {
          final userModel = remoteResult.dataOrNull!;
          final user = userModel.toEntity();

          // Update cache with fresh data
          await _localDataSource.cacheUser(userModel);

          _logger.info('✅ Current user fetched from network: ${user.id}');
          return Success(user);
        } else {
          _logger.warning('⚠️ Failed to fetch user from network, trying cache');
        }
      }

      // Fallback to cached user
      final cacheResult = await _localDataSource.getCachedUser();

      return cacheResult.fold(
        (failure) {
          _logger.info('❌ No cached user found');
          return const Error(AuthFailure(
            message: 'No authenticated user found. Please login again.',
            code: 'NO_AUTH_USER',
          ));
        },
        (userModel) {
          final user = userModel.toEntity();
          _logger.info('✅ Current user from cache: ${user.id}');
          return Success(user);
        },
      );
    } catch (e) {
      _logger.error('💥 Error getting current user', error: e);
      return Error(UnknownFailure(
        message: 'An unexpected error occurred while getting current user',
        data: e,
      ));
    }
  }

  @override
  Future<Result<UserEntity, Failure>> refreshToken() async {
    if (await _networkInfo.isConnected) {
      _logger.info('🔄 Refreshing token');

      final result = await _remoteDataSource.refreshToken();

      return result.fold(
        (failure) => Error(failure),
        (userModel) async {
          final user = userModel.toEntity();

          // Update cache with refreshed user data
          await _localDataSource.cacheUser(userModel);

          _logger.info('✅ Token refreshed for user: ${user.id}');
          return Success(user);
        },
      );
    } else {
      _logger.warning('📵 No network connection for token refresh');
      return const Error(NetworkFailure(
        message: 'No internet connection. Cannot refresh token.',
        code: 'NO_CONNECTION',
      ));
    }
  }

  @override
  Future<Result<void, Failure>> resetPassword(String email) async {
    if (await _networkInfo.isConnected) {
      _logger.info('🔒 Resetting password for: $email');

      return await _remoteDataSource.resetPassword(email);
    } else {
      _logger.warning('📵 No network connection for password reset');
      return const Error(NetworkFailure(
        message:
            'No internet connection. Password reset requires network access.',
        code: 'NO_CONNECTION',
      ));
    }
  }

  @override
  Future<Result<void, Failure>> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    if (await _networkInfo.isConnected) {
      _logger.info('🔑 Changing password');

      return await _remoteDataSource.changePassword(
        currentPassword: currentPassword,
        newPassword: newPassword,
      );
    } else {
      _logger.warning('📵 No network connection for password change');
      return const Error(NetworkFailure(
        message:
            'No internet connection. Password change requires network access.',
        code: 'NO_CONNECTION',
      ));
    }
  }

  @override
  Future<Result<UserEntity, Failure>> updateProfile({
    String? firstName,
    String? lastName,
    String? avatar,
    Map<String, dynamic>? metadata,
  }) async {
    if (await _networkInfo.isConnected) {
      _logger.info('📝 Updating profile');

      final result = await _remoteDataSource.updateProfile(
        firstName: firstName,
        lastName: lastName,
        avatar: avatar,
        metadata: metadata,
      );

      return result.fold(
        (failure) => Error(failure),
        (userModel) async {
          final user = userModel.toEntity();

          // Update cache with new profile data
          await _localDataSource.cacheUser(userModel);

          _logger.info('✅ Profile updated for user: ${user.id}');
          return Success(user);
        },
      );
    } else {
      _logger.warning('📵 No network connection for profile update');
      return const Error(NetworkFailure(
        message:
            'No internet connection. Profile update requires network access.',
        code: 'NO_CONNECTION',
      ));
    }
  }

  @override
  Future<Result<void, Failure>> verifyEmail(String token) async {
    if (await _networkInfo.isConnected) {
      _logger.info('📧 Verifying email');

      return await _remoteDataSource.verifyEmail(token);
    } else {
      _logger.warning('📵 No network connection for email verification');
      return const Error(NetworkFailure(
        message:
            'No internet connection. Email verification requires network access.',
        code: 'NO_CONNECTION',
      ));
    }
  }

  @override
  Future<bool> isAuthenticated() async {
    try {
      // Check if we have valid local authentication
      final hasToken = await _localDataSource.isAuthenticated();

      if (!hasToken) {
        _logger.info('❌ No authentication token found');
        return false;
      }

      // If we have network, verify with server
      if (await _networkInfo.isConnected) {
        final userResult = await _remoteDataSource.getCurrentUser();

        if (userResult.isSuccess) {
          _logger.info('✅ User authenticated via server');
          return true;
        } else {
          _logger
              .warning('⚠️ Server authentication failed, clearing local auth');
          await _localDataSource.clearTokens();
          await _localDataSource.clearUser();
          return false;
        }
      }

      // Offline: rely on local token and cached user
      final hasUser = await _localDataSource.isUserCached();

      _logger.info('📱 Offline authentication check: ${hasToken && hasUser}');
      return hasToken && hasUser;
    } catch (e) {
      _logger.error('💥 Error checking authentication', error: e);
      return false;
    }
  }

  @override
  Future<String?> getAuthToken() async {
    return await _localDataSource.getAuthToken();
  }

  @override
  Future<Result<void, Failure>> clearAuthData() async {
    try {
      _logger.info('🗑️ Clearing all authentication data');

      await _localDataSource.clearUser();
      await _localDataSource.clearTokens();

      _logger.info('✅ All authentication data cleared');
      return const Success(null);
    } catch (e) {
      _logger.error('💥 Error clearing authentication data', error: e);
      return Error(UnknownFailure(
        message:
            'An unexpected error occurred while clearing authentication data',
        data: e,
      ));
    }
  }
}
