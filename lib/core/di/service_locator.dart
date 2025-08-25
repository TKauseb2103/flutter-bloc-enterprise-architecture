/// Service Locator Helper
///
/// Provides easy access to registered services without importing GetIt directly.
/// This creates a clean abstraction layer over the dependency injection container.
library;

import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/get_current_user_usecase.dart';
import '../../features/auth/domain/usecases/login_usecase.dart';
import '../../features/auth/domain/usecases/logout_usecase.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../api/api_service.dart';
import '../config/app_config.dart';
import '../database/database.dart';
import '../logging/logger.dart';
import '../network/dio_client.dart';
import '../network/network_info.dart';
import '../storage/storage_service.dart';
import 'injection_container.dart';

/// Service Locator - Easy access to all registered services
class ServiceLocator {
  // Private constructor to prevent instantiation
  ServiceLocator._();

  // =============================================================================
  // CORE SERVICES
  // =============================================================================

  /// App Configuration
  static AppConfig get appConfig => getIt<AppConfig>();

  /// Logger Service
  static Logger get logger => getIt<Logger>();

  /// Storage Service
  static StorageService get storage => getIt<StorageService>();

  /// Database Service
  static DatabaseService get database => getIt<DatabaseService>();

  /// Network Info
  static NetworkInfo get networkInfo => getIt<NetworkInfo>();

  /// Dio HTTP Client
  static DioClient get dioClient => getIt<DioClient>();

  /// API Service
  static ApiService get apiService => getIt<ApiService>();

  // =============================================================================
  // AUTH FEATURE
  // =============================================================================

  /// Auth Repository
  static AuthRepository get authRepository => getIt<AuthRepository>();

  /// Login Use Case
  static LoginUseCase get loginUseCase => getIt<LoginUseCase>();

  /// Logout Use Case
  static LogoutUseCase get logoutUseCase => getIt<LogoutUseCase>();

  /// Get Current User Use Case
  static GetCurrentUserUseCase get getCurrentUserUseCase => getIt<GetCurrentUserUseCase>();

  /// Auth BLoC (Factory - creates new instance each time)
  static AuthBloc createAuthBloc() => getIt<AuthBloc>();

  // =============================================================================
  // UTILITY METHODS
  // =============================================================================

  /// Check if a service is registered
  static bool isRegistered<T extends Object>() => getIt.isRegistered<T>();

  /// Get service by type (alternative to specific getters)
  static T get<T extends Object>() => getIt<T>();

  /// Reset all services (mainly for testing)
  static Future<void> reset() async => await InjectionContainer.reset();

  // =============================================================================
  // FEATURE FLAGS & CONFIGURATION
  // =============================================================================

  /// Check if a feature is enabled
  static bool isFeatureEnabled(String feature) => appConfig.isFeatureEnabled(feature);

  /// Get environment type
  static Environment get environment => appConfig.environment;

  /// Check if running in development
  static bool get isDevelopment => environment.isDevelopment;

  /// Check if running in production
  static bool get isProduction => environment.isProduction;

  /// Check if logging is enabled
  static bool get isLoggingEnabled => appConfig.enableLogging;

  /// Check if analytics is enabled
  static bool get isAnalyticsEnabled => appConfig.enableAnalytics;

  // =============================================================================
  // CONVENIENCE METHODS
  // =============================================================================

  /// Quick access to commonly used services
  static QuickAccess get quick => QuickAccess._();
}

/// Quick access to commonly used services
class QuickAccess {
  QuickAccess._();
  
  Logger get log => ServiceLocator.logger;
  StorageService get store => ServiceLocator.storage;
  ApiService get api => ServiceLocator.apiService;
  NetworkInfo get network => ServiceLocator.networkInfo;
  AuthRepository get auth => ServiceLocator.authRepository;
}

/// Type alias for convenience
typedef SL = ServiceLocator; 