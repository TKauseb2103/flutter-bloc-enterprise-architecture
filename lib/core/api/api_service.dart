library;

import 'package:dio/dio.dart';

import '../logging/logger.dart';
import '../network/dio_client.dart';

class ApiService {
  late final Dio _dio;
  late final Logger _logger;

  ApiService({
    required DioClient dioClient,
    required Logger logger,
  })  : _dio = dioClient.dio,
        _logger = logger {
    _logger.info('🚀 ApiService initialized');
  }

  Future<Response<T>> get<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
  }) async {
    _logger.info('📥 GET: $path', data: {'query': queryParameters});

    try {
      final response = await _dio.get<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onReceiveProgress: onReceiveProgress,
      );

      _logger.info('✅ GET Success: $path (${response.statusCode})');
      return response;
    } catch (e) {
      _logger.error('❌ GET Failed: $path', error: e);
      rethrow;
    }
  }

  Future<Response<T>> post<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    _logger.info('📤 POST: $path',
        data: {'body': data?.toString(), 'query': queryParameters});

    try {
      final response = await _dio.post<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );

      _logger.info('✅ POST Success: $path (${response.statusCode})');
      return response;
    } catch (e) {
      _logger.error('❌ POST Failed: $path', error: e);
      rethrow;
    }
  }

  Future<Response<T>> put<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    _logger.info('🔄 PUT: $path',
        data: {'body': data?.toString(), 'query': queryParameters});

    try {
      final response = await _dio.put<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );

      _logger.info('✅ PUT Success: $path (${response.statusCode})');
      return response;
    } catch (e) {
      _logger.error('❌ PUT Failed: $path', error: e);
      rethrow;
    }
  }

  Future<Response<T>> delete<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    _logger.info('🗑️ DELETE: $path', data: {'query': queryParameters});

    try {
      final response = await _dio.delete<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );

      _logger.info('✅ DELETE Success: $path (${response.statusCode})');
      return response;
    } catch (e) {
      _logger.error('❌ DELETE Failed: $path', error: e);
      rethrow;
    }
  }

  Future<Response<T>> patch<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    _logger.info('🔧 PATCH: $path',
        data: {'body': data?.toString(), 'query': queryParameters});

    try {
      final response = await _dio.patch<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );

      _logger.info('✅ PATCH Success: $path (${response.statusCode})');
      return response;
    } catch (e) {
      _logger.error('❌ PATCH Failed: $path', error: e);
      rethrow;
    }
  }

  Future<Response> download(
    String path,
    dynamic savePath, {
    void Function(int, int)? onReceiveProgress,
    Map<String, dynamic>? queryParameters,
    CancelToken? cancelToken,
    bool deleteOnError = true,
    String lengthHeader = Headers.contentLengthHeader,
    Object? data,
    Options? options,
  }) async {
    _logger.info('⬇️ DOWNLOAD: $path', data: {'savePath': savePath.toString()});

    try {
      final response = await _dio.download(
        path,
        savePath,
        onReceiveProgress: onReceiveProgress,
        queryParameters: queryParameters,
        cancelToken: cancelToken,
        deleteOnError: deleteOnError,
        lengthHeader: lengthHeader,
        data: data,
        options: options,
      );

      _logger.info('✅ DOWNLOAD Success: $path');
      return response;
    } catch (e) {
      _logger.error('❌ DOWNLOAD Failed: $path', error: e);
      rethrow;
    }
  }

  Future<Response<T>> upload<T>(
    String path,
    FormData formData, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
  }) async {
    _logger.info('⬆️ UPLOAD: $path');

    try {
      final response = await _dio.post<T>(
        path,
        data: formData,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
      );

      _logger.info('✅ UPLOAD Success: $path (${response.statusCode})');
      return response;
    } catch (e) {
      _logger.error('❌ UPLOAD Failed: $path', error: e);
      rethrow;
    }
  }

  String get baseUrl => _dio.options.baseUrl;

  Map<String, dynamic> get headers => _dio.options.headers;

  void cancelRequests() {
    _dio.close();
    _logger.info('All requests cancelled');
  }
}
 