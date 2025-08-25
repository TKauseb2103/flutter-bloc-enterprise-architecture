import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../error/failures.dart';
import '../logging/logger.dart';
import '../utils/result.dart';
import 'storage_service.dart';

/// Base local data source with common functionality
///
/// Provides common patterns for all local data sources including:
/// - Storage operations
/// - Error handling
/// - Logging
/// - Cache management
abstract class BaseLocalDataSource {
  final StorageService storage;
  final FlutterSecureStorage secureStorage;
  final Logger logger;

  const BaseLocalDataSource({
    required this.storage,
    required this.secureStorage,
    required this.logger,
  });

  // =============================================================================
  // COMMON STORAGE OPERATIONS
  // =============================================================================

  /// Cache data with expiration
  Future<Result<void, Failure>> cacheData<T>(
    String key,
    T data,
    T Function(Map<String, dynamic>) fromJson,
    Map<String, dynamic> Function(T) toJson, {
    Duration? expiry,
  }) async {
    try {
      logger.info('💾 Caching data for key: $key');

      final dataWithMetadata = {
        'data': toJson(data),
        'timestamp': DateTime.now().millisecondsSinceEpoch,
        if (expiry != null) 'expiryDuration': expiry.inMilliseconds,
      };

      final success = await storage.setJson(key, dataWithMetadata);

      if (success) {
        logger.info('✅ Data cached successfully for key: $key');
        return const Success(null);
      } else {
        logger.error('❌ Failed to cache data for key: $key');
        return Error(
            CacheFailure(message: 'Failed to cache data for key: $key'));
      }
    } catch (e) {
      logger.error('💥 Error caching data for key: $key', error: e);
      return Error(CacheFailure(
        message: 'An error occurred while caching data',
        data: e,
      ));
    }
  }

  /// Get cached data with expiration check
  Future<Result<T, Failure>> getCachedData<T>(
    String key,
    T Function(Map<String, dynamic>) fromJson,
  ) async {
    try {
      logger.info('📖 Retrieving cached data for key: $key');

      final cachedJson = storage.getJson(key);

      if (cachedJson == null) {
        logger.info('❌ No cached data found for key: $key');
        return Error(CacheFailure(
          message: 'No cached data found for key: $key',
          code: 'DATA_NOT_CACHED',
        ));
      }

      // Check expiration
      final timestamp = cachedJson['timestamp'] as int?;
      final expiryDuration = cachedJson['expiryDuration'] as int?;

      if (timestamp != null && expiryDuration != null) {
        final cachedTime = DateTime.fromMillisecondsSinceEpoch(timestamp);
        final expiry = Duration(milliseconds: expiryDuration);

        if (DateTime.now().difference(cachedTime) > expiry) {
          logger.warning('⏰ Cached data expired for key: $key');
          await storage.remove(key); // Clean up expired data
          return Error(CacheFailure(
            message: 'Cached data expired for key: $key',
            code: 'DATA_EXPIRED',
          ));
        }
      }

      final data = fromJson(cachedJson['data'] as Map<String, dynamic>);
      logger.info('✅ Cached data retrieved for key: $key');
      return Success(data);
    } catch (e) {
      logger.error('💥 Error retrieving cached data for key: $key', error: e);
      return Error(CacheFailure(
        message: 'An error occurred while retrieving cached data',
        data: e,
      ));
    }
  }

  /// Check if data is cached and not expired
  Future<bool> isDataCached(String key) async {
    try {
      final cachedJson = storage.getJson(key);

      if (cachedJson == null) return false;

      // Check expiration
      final timestamp = cachedJson['timestamp'] as int?;
      final expiryDuration = cachedJson['expiryDuration'] as int?;

      if (timestamp != null && expiryDuration != null) {
        final cachedTime = DateTime.fromMillisecondsSinceEpoch(timestamp);
        final expiry = Duration(milliseconds: expiryDuration);

        if (DateTime.now().difference(cachedTime) > expiry) {
          await storage.remove(key); // Clean up expired data
          return false;
        }
      }

      return true;
    } catch (e) {
      logger.error('💥 Error checking cache for key: $key', error: e);
      return false;
    }
  }

  /// Clear cached data
  Future<Result<void, Failure>> clearCachedData(String key) async {
    try {
      logger.info('🗑️ Clearing cached data for key: $key');

      final success = await storage.remove(key);

      if (success) {
        logger.info('✅ Cached data cleared for key: $key');
        return const Success(null);
      } else {
        logger.error('❌ Failed to clear cached data for key: $key');
        return const Error(
            CacheFailure(message: 'Failed to clear cached data'));
      }
    } catch (e) {
      logger.error('💥 Error clearing cached data for key: $key', error: e);
      return Error(CacheFailure(
        message: 'An error occurred while clearing cached data',
        data: e,
      ));
    }
  }

  // =============================================================================
  // SECURE STORAGE OPERATIONS
  // =============================================================================

  /// Save sensitive data securely
  Future<Result<void, Failure>> saveSecureData(String key, String value) async {
    try {
      logger.info('🔐 Saving secure data for key: $key');

      await secureStorage.write(key: key, value: value);
      logger.info('✅ Secure data saved for key: $key');
      return const Success(null);
    } catch (e) {
      logger.error('💥 Error saving secure data for key: $key', error: e);
      return Error(CacheFailure(
        message: 'An error occurred while saving secure data',
        data: e,
      ));
    }
  }

  /// Get sensitive data securely
  Future<String?> getSecureData(String key) async {
    try {
      final value = await secureStorage.read(key: key);
      if (value != null) {
        logger.info('✅ Secure data retrieved for key: $key');
      } else {
        logger.info('❌ No secure data found for key: $key');
      }
      return value;
    } catch (e) {
      logger.error('💥 Error retrieving secure data for key: $key', error: e);
      return null;
    }
  }

  /// Delete sensitive data
  Future<Result<void, Failure>> deleteSecureData(String key) async {
    try {
      logger.info('🗑️ Deleting secure data for key: $key');

      await secureStorage.delete(key: key);
      logger.info('✅ Secure data deleted for key: $key');
      return const Success(null);
    } catch (e) {
      logger.error('💥 Error deleting secure data for key: $key', error: e);
      return Error(CacheFailure(
        message: 'An error occurred while deleting secure data',
        data: e,
      ));
    }
  }

  /// Clear all secure data
  Future<Result<void, Failure>> clearAllSecureData() async {
    try {
      logger.info('🗑️ Clearing all secure data');

      await secureStorage.deleteAll();
      logger.info('✅ All secure data cleared');
      return const Success(null);
    } catch (e) {
      logger.error('💥 Error clearing all secure data', error: e);
      return Error(CacheFailure(
        message: 'An error occurred while clearing all secure data',
        data: e,
      ));
    }
  }

  // =============================================================================
  // LIST OPERATIONS
  // =============================================================================

  /// Cache list of items
  Future<Result<void, Failure>> cacheList<T>(
    String key,
    List<T> items,
    Map<String, dynamic> Function(T) toJson, {
    Duration? expiry,
  }) async {
    try {
      logger.info('💾 Caching list with ${items.length} items for key: $key');

      final dataWithMetadata = {
        'data': items.map((item) => toJson(item)).toList(),
        'timestamp': DateTime.now().millisecondsSinceEpoch,
        if (expiry != null) 'expiryDuration': expiry.inMilliseconds,
      };

      final success = await storage.setJson(key, dataWithMetadata);

      if (success) {
        logger.info('✅ List cached successfully for key: $key');
        return const Success(null);
      } else {
        logger.error('❌ Failed to cache list for key: $key');
        return const Error(CacheFailure(message: 'Failed to cache list'));
      }
    } catch (e) {
      logger.error('💥 Error caching list for key: $key', error: e);
      return Error(CacheFailure(
        message: 'An error occurred while caching list',
        data: e,
      ));
    }
  }

  /// Get cached list
  Future<Result<List<T>, Failure>> getCachedList<T>(
    String key,
    T Function(Map<String, dynamic>) fromJson,
  ) async {
    try {
      logger.info('📖 Retrieving cached list for key: $key');

      final cachedJson = storage.getJson(key);

      if (cachedJson == null) {
        logger.info('❌ No cached list found for key: $key');
        return Error(CacheFailure(
          message: 'No cached list found for key: $key',
          code: 'LIST_NOT_CACHED',
        ));
      }

      // Check expiration
      final timestamp = cachedJson['timestamp'] as int?;
      final expiryDuration = cachedJson['expiryDuration'] as int?;

      if (timestamp != null && expiryDuration != null) {
        final cachedTime = DateTime.fromMillisecondsSinceEpoch(timestamp);
        final expiry = Duration(milliseconds: expiryDuration);

        if (DateTime.now().difference(cachedTime) > expiry) {
          logger.warning('⏰ Cached list expired for key: $key');
          await storage.remove(key);
          return Error(CacheFailure(
            message: 'Cached list expired for key: $key',
            code: 'LIST_EXPIRED',
          ));
        }
      }

      final listData = cachedJson['data'] as List<dynamic>;
      final items = listData
          .cast<Map<String, dynamic>>()
          .map((item) => fromJson(item))
          .toList();

      logger.info(
          '✅ Cached list retrieved for key: $key - ${items.length} items');
      return Success(items);
    } catch (e) {
      logger.error('💥 Error retrieving cached list for key: $key', error: e);
      return Error(CacheFailure(
        message: 'An error occurred while retrieving cached list',
        data: e,
      ));
    }
  }

  // =============================================================================
  // UTILITY METHODS
  // =============================================================================

  /// Get cache timestamp
  DateTime? getCacheTimestamp(String key) {
    try {
      final cachedJson = storage.getJson(key);
      if (cachedJson == null) return null;

      final timestamp = cachedJson['timestamp'] as int?;
      return timestamp != null
          ? DateTime.fromMillisecondsSinceEpoch(timestamp)
          : null;
    } catch (e) {
      logger.error('Error getting cache timestamp for key: $key', error: e);
      return null;
    }
  }

  /// Check if cache is expired
  bool isCacheExpired(String key) {
    try {
      final cachedJson = storage.getJson(key);
      if (cachedJson == null) return true;

      final timestamp = cachedJson['timestamp'] as int?;
      final expiryDuration = cachedJson['expiryDuration'] as int?;

      if (timestamp == null || expiryDuration == null) return false;

      final cachedTime = DateTime.fromMillisecondsSinceEpoch(timestamp);
      final expiry = Duration(milliseconds: expiryDuration);

      return DateTime.now().difference(cachedTime) > expiry;
    } catch (e) {
      logger.error('Error checking cache expiration for key: $key', error: e);
      return true;
    }
  }

  /// Clear all cached data for this datasource
  Future<Result<void, Failure>> clearAllCache(List<String> keys) async {
    try {
      logger.info('🗑️ Clearing all cache for ${keys.length} keys');

      for (final key in keys) {
        await storage.remove(key);
      }

      logger.info('✅ All cache cleared successfully');
      return const Success(null);
    } catch (e) {
      logger.error('💥 Error clearing all cache', error: e);
      return Error(CacheFailure(
        message: 'An error occurred while clearing all cache',
        data: e,
      ));
    }
  }
}
