import 'package:dio/dio.dart';

import '../api/api_service.dart';
import '../error/failures.dart';
import '../logging/logger.dart';
import '../utils/result.dart';

/// Base remote data source with common functionality
///
/// Provides common patterns for all remote data sources including:
/// - Error handling
/// - Response validation
/// - Logging
/// - Status code checking
abstract class BaseRemoteDataSource {
  final ApiService apiService;
  final Logger logger;

  const BaseRemoteDataSource({
    required this.apiService,
    required this.logger,
  });

  // =============================================================================
  // PROTECTED METHODS FOR SUBCLASSES
  // =============================================================================

  /// Execute a request with common error handling
  Future<Result<T, Failure>> executeRequest<T>(
    Future<Response> Function() request,
    T Function(Map<String, dynamic> data) dataParser,
    String operationName,
  ) async {
    try {
      logger.info('🌐 Executing $operationName');

      final response = await request();

      if (_isSuccessStatusCode(response.statusCode)) {
        final data = response.data as Map<String, dynamic>;
        final result = dataParser(data);

        logger.info('✅ $operationName successful');
        return Success(result);
      } else {
        logger.error('❌ $operationName failed: ${response.statusMessage}');
        return Error(ServerFailure(
          message: response.statusMessage ?? '$operationName failed',
          code: response.statusCode?.toString(),
        ));
      }
    } on DioException catch (e) {
      logger.error('🚨 Network error during $operationName', error: e);
      return Error(handleDioException(e));
    } catch (e) {
      logger.error('💥 Unexpected error during $operationName', error: e);
      return Error(UnknownFailure(
        message: 'An unexpected error occurred during $operationName',
        data: e,
      ));
    }
  }

  /// Execute a request that returns void (for POST/PUT/DELETE operations)
  Future<Result<void, Failure>> executeVoidRequest(
    Future<Response> Function() request,
    String operationName,
  ) async {
    try {
      logger.info('🌐 Executing $operationName');

      final response = await request();

      if (_isSuccessStatusCode(response.statusCode)) {
        logger.info('✅ $operationName successful');
        return const Success(null);
      } else {
        logger.error('❌ $operationName failed: ${response.statusMessage}');
        return Error(ServerFailure(
          message: response.statusMessage ?? '$operationName failed',
          code: response.statusCode?.toString(),
        ));
      }
    } on DioException catch (e) {
      logger.error('🚨 Network error during $operationName', error: e);
      return Error(handleDioException(e));
    } catch (e) {
      logger.error('💥 Unexpected error during $operationName', error: e);
      return Error(UnknownFailure(
        message: 'An unexpected error occurred during $operationName',
        data: e,
      ));
    }
  }

  /// Execute a list request (for endpoints returning arrays)
  Future<Result<List<T>, Failure>> executeListRequest<T>(
    Future<Response> Function() request,
    T Function(Map<String, dynamic> item) itemParser,
    String operationName, {
    String listKey = 'data', // Default key for list data
  }) async {
    try {
      logger.info('🌐 Executing $operationName');

      final response = await request();

      if (_isSuccessStatusCode(response.statusCode)) {
        final responseData = response.data as Map<String, dynamic>;
        final listData = responseData[listKey] as List<dynamic>;

        final result = listData
            .cast<Map<String, dynamic>>()
            .map((item) => itemParser(item))
            .toList();

        logger.info('✅ $operationName successful - ${result.length} items');
        return Success(result);
      } else {
        logger.error('❌ $operationName failed: ${response.statusMessage}');
        return Error(ServerFailure(
          message: response.statusMessage ?? '$operationName failed',
          code: response.statusCode?.toString(),
        ));
      }
    } on DioException catch (e) {
      logger.error('🚨 Network error during $operationName', error: e);
      return Error(handleDioException(e));
    } catch (e) {
      logger.error('💥 Unexpected error during $operationName', error: e);
      return Error(UnknownFailure(
        message: 'An unexpected error occurred during $operationName',
        data: e,
      ));
    }
  }

  // =============================================================================
  // HELPER METHODS
  // =============================================================================

  /// Check if status code indicates success
  bool _isSuccessStatusCode(int? statusCode) {
    return statusCode != null && statusCode >= 200 && statusCode < 300;
  }

  /// Common Dio exception handler
  Failure handleDioException(DioException exception) {
    switch (exception.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const NetworkFailure(
          message: 'Connection timeout. Please check your internet connection.',
          code: 'TIMEOUT',
        );

      case DioExceptionType.badResponse:
        return _handleBadResponse(exception);

      case DioExceptionType.cancel:
        return const NetworkFailure(
          message: 'Request was cancelled',
          code: 'CANCELLED',
        );

      case DioExceptionType.connectionError:
        return const NetworkFailure(
          message: 'No internet connection. Please check your network.',
          code: 'NO_CONNECTION',
        );

      case DioExceptionType.unknown:
      default:
        return UnknownFailure(
          message: 'An unexpected network error occurred',
          data: exception,
        );
    }
  }

  /// Handle bad response from server
  Failure _handleBadResponse(DioException exception) {
    final statusCode = exception.response?.statusCode;
    final responseData = exception.response?.data;

    String message;
    if (responseData is Map<String, dynamic>) {
      message = responseData['message'] ??
          responseData['error'] ??
          exception.response?.statusMessage ??
          'Server error occurred';
    } else {
      message = exception.response?.statusMessage ?? 'Server error occurred';
    }

    switch (statusCode) {
      case 400:
        return ValidationFailure(
          message: message,
          code: statusCode.toString(),
        );
      case 401:
        return AuthFailure(
          message: 'Authentication failed. Please login again.',
          code: statusCode.toString(),
        );
      case 403:
        return PermissionFailure(
          message: 'Access denied. You don\'t have permission for this action.',
          code: statusCode.toString(),
        );
      case 404:
        return ServerFailure(
          message: 'Resource not found.',
          code: statusCode.toString(),
        );
      case 409:
        return BusinessLogicFailure(
          message: message,
          code: statusCode.toString(),
        );
      case 422:
        return ValidationFailure(
          message: message,
          code: statusCode.toString(),
        );
      case 429:
        return ServerFailure(
          message: 'Too many requests. Please try again later.',
          code: statusCode.toString(),
        );
      case 500:
      case 502:
      case 503:
      case 504:
        return ServerFailure(
          message: 'Server error. Please try again later.',
          code: statusCode.toString(),
        );
      default:
        return ServerFailure(
          message: message,
          code: statusCode.toString(),
        );
    }
  }

  // =============================================================================
  // UTILITY METHODS FOR COMMON OPERATIONS
  // =============================================================================

  /// Log request details
  void logRequest(String method, String endpoint, {Object? data}) {
    logger.info('📤 $method: $endpoint', data: {
      if (data != null) 'body': data.toString(),
    });
  }

  /// Log response details
  void logResponse(String method, String endpoint, Response response) {
    logger
        .info('📥 $method Response: $endpoint (${response.statusCode})', data: {
      'statusCode': response.statusCode,
      'statusMessage': response.statusMessage,
    });
  }

  /// Extract data from response with key
  T? extractDataFromResponse<T>(Response response, String key) {
    try {
      final data = response.data as Map<String, dynamic>;
      return data[key] as T?;
    } catch (e) {
      logger.warning('Failed to extract $key from response', error: e);
      return null;
    }
  }

  /// Extract nested data from response
  T? extractNestedData<T>(Response response, List<String> keys) {
    try {
      dynamic data = response.data;
      for (final key in keys) {
        if (data is Map<String, dynamic>) {
          data = data[key];
        } else {
          return null;
        }
      }
      return data as T?;
    } catch (e) {
      logger.warning(
          'Failed to extract nested data ${keys.join('.')} from response',
          error: e);
      return null;
    }
  }
}
