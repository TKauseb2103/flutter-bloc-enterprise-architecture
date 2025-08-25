import '../../../../core/constants/storage_keys.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/storage/base_local_datasource.dart';
import '../../../../core/utils/result.dart';
import '../models/user_model.dart';
import 'auth_local_datasource.dart';

/// Implementation of authentication local data source
class AuthLocalDataSourceImpl extends BaseLocalDataSource
    implements AuthLocalDataSource {
  const AuthLocalDataSourceImpl({
    required super.storage,
    required super.secureStorage,
    required super.logger,
  });

  @override
  Future<Result<void, Failure>> cacheUser(UserModel user) async {
    return cacheData<UserModel>(
      StorageKeys.cachedUser,
      user,
      UserModel.fromJson,
      (user) => user.toJson(),
    );
  }

  @override
  Future<Result<UserModel, Failure>> getCachedUser() async {
    return getCachedData<UserModel>(
      StorageKeys.cachedUser,
      UserModel.fromJson,
    );
  }

  @override
  Future<bool> isUserCached() async {
    return isDataCached(StorageKeys.cachedUser);
  }

  @override
  Future<Result<void, Failure>> clearUser() async {
    return clearCachedData(StorageKeys.cachedUser);
  }

  @override
  Future<Result<void, Failure>> saveAuthToken(String token) async {
    return saveSecureData(StorageKeys.authToken, token);
  }

  @override
  Future<String?> getAuthToken() async {
    return getSecureData(StorageKeys.authToken);
  }

  @override
  Future<Result<void, Failure>> saveRefreshToken(String token) async {
    return saveSecureData(StorageKeys.refreshToken, token);
  }

  @override
  Future<String?> getRefreshToken() async {
    return getSecureData(StorageKeys.refreshToken);
  }

  @override
  Future<Result<void, Failure>> clearTokens() async {
    try {
      logger.info('🗑️ Clearing all auth tokens');

      await deleteSecureData(StorageKeys.authToken);
      await deleteSecureData(StorageKeys.refreshToken);

      logger.info('✅ All auth tokens cleared successfully');
      return const Success(null);
    } catch (e) {
      logger.error('💥 Error clearing auth tokens', error: e);
      return Error(CacheFailure(
        message: 'An error occurred while clearing auth tokens',
        data: e,
      ));
    }
  }

  @override
  Future<bool> isAuthenticated() async {
    try {
      final token = await getAuthToken();
      return token != null && token.isNotEmpty;
    } catch (e) {
      logger.error('💥 Error checking authentication status', error: e);
      return false;
    }
  }

  @override
  Future<Result<void, Failure>> saveRememberMe(bool rememberMe) async {
    try {
      logger.info('💭 Saving remember me preference: $rememberMe');

      final success = await storage.setBool(StorageKeys.rememberMe, rememberMe);

      if (success) {
        logger.info('✅ Remember me preference saved successfully');
        return const Success(null);
      } else {
        logger.error('❌ Failed to save remember me preference');
        return const Error(
            CacheFailure(message: 'Failed to save remember me preference'));
      }
    } catch (e) {
      logger.error('💥 Error saving remember me preference', error: e);
      return Error(CacheFailure(
        message: 'An error occurred while saving remember me preference',
        data: e,
      ));
    }
  }

  @override
  Future<bool> getRememberMe() async {
    try {
      final rememberMe =
          storage.getBool(StorageKeys.rememberMe, defaultValue: false) ?? false;
      logger.info('💭 Remember me preference: $rememberMe');
      return rememberMe;
    } catch (e) {
      logger.error('💥 Error retrieving remember me preference', error: e);
      return false;
    }
  }
}
