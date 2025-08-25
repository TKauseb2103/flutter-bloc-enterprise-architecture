/// Logger with Riverpod
///
/// Provides logging functionality with different levels.
/// Uses Riverpod for dependency injection.
library;

import 'dart:developer' as developer;
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
/// Enum for different log levels
enum LogLevel {
  debug,
  info,
  warning,
  error,
  fatal;

  String get name {
    switch (this) {
      case LogLevel.debug:
        return 'DEBUG';
      case LogLevel.info:
        return 'INFO';
      case LogLevel.warning:
        return 'WARNING';
      case LogLevel.error:
        return 'ERROR';
      case LogLevel.fatal:
        return 'FATAL';
    }
  }
}

/// Abstract logger interface
abstract class Logger {
  void debug(String message,
      {Object? error, StackTrace? stackTrace, Map<String, dynamic>? data});
  void info(String message,
      {Object? error, StackTrace? stackTrace, Map<String, dynamic>? data});
  void warning(String message,
      {Object? error, StackTrace? stackTrace, Map<String, dynamic>? data});
  void error(String message,
      {Object? error, StackTrace? stackTrace, Map<String, dynamic>? data});
  void fatal(String message,
      {Object? error, StackTrace? stackTrace, Map<String, dynamic>? data});
}

/// Console logger implementation
class ConsoleLogger implements Logger {
  static const String _separator = ' | ';

  @override
  void debug(String message,
      {Object? error, StackTrace? stackTrace, Map<String, dynamic>? data}) {
    _log(LogLevel.debug, message,
        error: error, stackTrace: stackTrace, data: data);
  }

  @override
  void info(String message,
      {Object? error, StackTrace? stackTrace, Map<String, dynamic>? data}) {
    _log(LogLevel.info, message,
        error: error, stackTrace: stackTrace, data: data);
  }

  @override
  void warning(String message,
      {Object? error, StackTrace? stackTrace, Map<String, dynamic>? data}) {
    _log(LogLevel.warning, message,
        error: error, stackTrace: stackTrace, data: data);
  }

  @override
  void error(String message,
      {Object? error, StackTrace? stackTrace, Map<String, dynamic>? data}) {
    _log(LogLevel.error, message,
        error: error, stackTrace: stackTrace, data: data);
  }

  @override
  void fatal(String message,
      {Object? error, StackTrace? stackTrace, Map<String, dynamic>? data}) {
    _log(LogLevel.fatal, message,
        error: error, stackTrace: stackTrace, data: data);
  }

  void _log(LogLevel level, String message,
      {Object? error, StackTrace? stackTrace, Map<String, dynamic>? data}) {
    final timestamp = DateTime.now().toIso8601String();
    final logMessage = [
      timestamp,
      level.name,
      message,
      if (error != null) 'Error: $error',
      if (data != null) 'Data: $data',
    ].join(_separator);

    if (kDebugMode) {
      switch (level) {
        case LogLevel.debug:
          developer.log(logMessage, name: 'DEBUG');
          break;
        case LogLevel.info:
          developer.log(logMessage, name: 'INFO');
          break;
        case LogLevel.warning:
          developer.log(logMessage, name: 'WARNING');
          break;
        case LogLevel.error:
          developer.log(logMessage, name: 'ERROR');
          break;
        case LogLevel.fatal:
          developer.log(logMessage, name: 'FATAL');
          break;
      }
    }

    // In production, you might want to send logs to a service
    if (level == LogLevel.error || level == LogLevel.fatal) {
      // Send to crash reporting service
      _sendToCrashReporting(level, message, error, stackTrace, data);
    }
  }

  void _sendToCrashReporting(LogLevel level, String message, Object? error,
      StackTrace? stackTrace, Map<String, dynamic>? data) {
    // Implementation for crash reporting service
    // e.g., Firebase Crashlytics, Sentry, etc.
  }
}

/// Logger Provider
///
/// Provides the logger instance.
final loggerProvider = Provider<Logger>((ref) {
  return ConsoleLogger();
});

/// App Logger
///
/// Global logger instance for the application.
class AppLogger {
  static final Logger _logger = ConsoleLogger();

  static void debug(String message,
      {Object? error, StackTrace? stackTrace, Map<String, dynamic>? data}) {
    _logger.debug(message, error: error, stackTrace: stackTrace, data: data);
  }

  static void info(String message,
      {Object? error, StackTrace? stackTrace, Map<String, dynamic>? data}) {
    _logger.info(message, error: error, stackTrace: stackTrace, data: data);
  }

  static void warning(String message,
      {Object? error, StackTrace? stackTrace, Map<String, dynamic>? data}) {
    _logger.warning(message, error: error, stackTrace: stackTrace, data: data);
  }

  static void error(String message,
      {Object? error, StackTrace? stackTrace, Map<String, dynamic>? data}) {
    _logger.error(message, error: error, stackTrace: stackTrace, data: data);
  }

  static void fatal(String message,
      {Object? error, StackTrace? stackTrace, Map<String, dynamic>? data}) {
    _logger.fatal(message, error: error, stackTrace: stackTrace, data: data);
  }
}
