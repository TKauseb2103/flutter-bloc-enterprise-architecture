/// Dio HTTP Client
///
/// Provides HTTP client with interceptors and configuration.
/// Clean and reusable across all features.
library;

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../config/app_config.dart';
import '../logging/logger.dart';

/// Dio HTTP Client with interceptors
class DioClient {
  static DioClient? _instance;
  late final Dio _dio;
  late final AppConfig _config;
  late final Logger _logger;

  /// Private constructor
  DioClient._internal(this._config, this._logger) {
    _dio = Dio();
    _setupDio();
    _setupInterceptors();
  }

  /// Get singleton instance
  static DioClient getInstance(AppConfig config, Logger logger) {
    _instance ??= DioClient._internal(config, logger);
    return _instance!;
  }

  /// Get Dio instance
  Dio get dio => _dio;

  /// Setup Dio configuration
  void _setupDio() {
    _dio.options = BaseOptions(
      baseUrl: _config.baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      sendTimeout: const Duration(seconds: 30),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    );

    _logger.info('🌐 Dio configured with baseUrl: ${_config.baseUrl}');
  }

  /// Setup interceptors
  void _setupInterceptors() {
    _dio.interceptors.clear();

    // Network connectivity check
    _dio.interceptors.add(NetworkInterceptor());

    // Authentication
    _dio.interceptors.add(AuthInterceptor());

    // Pretty logging (development only)
    if (_config.enableLogging) {
      _dio.interceptors.add(
        PrettyDioLogger(
          requestHeader: true,
          requestBody: true,
          responseBody: true,
          responseHeader: false,
          error: true,
          compact: true,
          maxWidth: 90,
        ),
      );
    }

    // Error handling (must be last)
    _dio.interceptors.add(ErrorInterceptor(_logger));

    _logger.info('🔧 Dio interceptors configured');
  }

  /// Clear singleton (for testing)
  static void clearInstance() {
    _instance = null;
  }
}

/// Network connectivity interceptor
class NetworkInterceptor extends Interceptor {
  @override
  void onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    final connectivityResults = await Connectivity().checkConnectivity();
    final connectivityResult = connectivityResults;

    if (connectivityResult.contains(ConnectivityResult.none)) {
      handler.reject(
        DioException(
          requestOptions: options,
          type: DioExceptionType.connectionError,
          error: 'No internet connection',
          message: 'Please check your network connection and try again.',
        ),
      );
      return;
    }

    handler.next(options);
  }
}

/// Authentication interceptor
class AuthInterceptor extends Interceptor {
  static const String _tokenKey = 'auth_token';
  static const String _refreshTokenKey = 'refresh_token';
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  @override
  void onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    // Skip auth for certain endpoints
    if (_shouldSkipAuth(options.path)) {
      return handler.next(options);
    }

    // Add authorization header
    final token = await _storage.read(key: _tokenKey);
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    // Handle 401 Unauthorized - try to refresh token
    if (err.response?.statusCode == 401 &&
        !_isRefreshRequest(err.requestOptions)) {
      final refreshed = await _refreshToken();
      if (refreshed) {
        // Retry the original request with new token
        final token = await _storage.read(key: _tokenKey);
        err.requestOptions.headers['Authorization'] = 'Bearer $token';

        try {
          final response = await Dio().fetch(err.requestOptions);
          return handler.resolve(response);
        } catch (e) {
          // If retry fails, proceed with original error
        }
      }
    }

    handler.next(err);
  }

  bool _shouldSkipAuth(String path) {
    final skipPaths = [
      '/auth/login',
      '/auth/register',
      '/auth/forgot-password',
      '/auth/reset-password',
      '/auth/verify-email',
      '/health',
    ];

    return skipPaths.any((skipPath) => path.contains(skipPath));
  }

  bool _isRefreshRequest(RequestOptions options) {
    return options.path.contains('/auth/refresh');
  }

  Future<bool> _refreshToken() async {
    try {
      final refreshToken = await _storage.read(key: _refreshTokenKey);
      if (refreshToken == null) return false;

      final dio = Dio();
      final response = await dio.post(
        '/auth/refresh',
        data: {'refresh_token': refreshToken},
      );

      if (response.statusCode == 200) {
        final data = response.data as Map<String, dynamic>;

        await _storage.write(
          key: _tokenKey,
          value: data['access_token'] as String,
        );

        if (data.containsKey('refresh_token')) {
          await _storage.write(
            key: _refreshTokenKey,
            value: data['refresh_token'] as String,
          );
        }

        return true;
      }
    } catch (e) {
      // Clear invalid tokens
      await _storage.delete(key: _tokenKey);
      await _storage.delete(key: _refreshTokenKey);
    }

    return false;
  }
}

/// Error handling interceptor
class ErrorInterceptor extends Interceptor {
  final Logger _logger;

  ErrorInterceptor(this._logger);

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    _logger.error('🚨 HTTP Error: ${err.message}', error: err);

    // Transform error based on type
    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        err = err.copyWith(
          message:
              'Request timeout. Please check your connection and try again.',
        );
        break;

      case DioExceptionType.badResponse:
        err = _handleBadResponse(err);
        break;

      case DioExceptionType.cancel:
        err = err.copyWith(
          message: 'Request was cancelled.',
        );
        break;

      case DioExceptionType.connectionError:
        err = err.copyWith(
          message: 'No internet connection. Please check your network.',
        );
        break;

      case DioExceptionType.unknown:
      default:
        err = err.copyWith(
          message: err.message ?? 'An unexpected error occurred.',
        );
        break;
    }

    handler.next(err);
  }

  DioException _handleBadResponse(DioException err) {
    final statusCode = err.response?.statusCode;
    final data = err.response?.data;

    String message;

    if (data is Map<String, dynamic>) {
      message =
          data['message'] ?? data['error'] ?? _getDefaultMessage(statusCode);
    } else {
      message = _getDefaultMessage(statusCode);
    }

    return err.copyWith(message: message);
  }

  String _getDefaultMessage(int? statusCode) {
    switch (statusCode) {
      case 400:
        return 'Bad request. Please check your input.';
      case 401:
        return 'Authentication failed. Please login again.';
      case 403:
        return 'Access denied. You don\'t have permission for this action.';
      case 404:
        return 'Resource not found.';
      case 409:
        return 'Conflict. The resource already exists.';
      case 422:
        return 'Validation failed. Please check your input.';
      case 429:
        return 'Too many requests. Please try again later.';
      case 500:
        return 'Internal server error. Please try again later.';
      case 502:
        return 'Bad gateway. Please try again later.';
      case 503:
        return 'Service unavailable. Please try again later.';
      case 504:
        return 'Gateway timeout. Please try again later.';
      default:
        return 'An error occurred. Please try again.';
    }
  }
}
