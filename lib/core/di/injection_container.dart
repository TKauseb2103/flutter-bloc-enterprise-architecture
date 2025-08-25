/// Dependency Injection Container
///
/// Centralized service registration and management.
/// Uses GetIt for dependency injection.
library;

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';

import '../../features/auth/data/datasources/auth_local_datasource.dart';
import '../../features/auth/data/datasources/auth_local_datasource_impl.dart';
import '../../features/auth/data/datasources/auth_remote_datasource.dart';
import '../../features/auth/data/datasources/auth_remote_datasource_impl.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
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

/// Global service locator instance
final getIt = GetIt.instance;

/// Dependency injection container
class InjectionContainer {
  /// Initialize all dependencies
  static Future<void> init() async {
    await _initCore();
    await _initServices();
    await _initFeatures();
  }

  /// Initialize core dependencies
  static Future<void> _initCore() async {
    // Logger
    getIt.registerLazySingleton<Logger>(() => ConsoleLogger());

    // App Config
    const config = AppConfig.development; // Default config
    getIt.registerLazySingleton<AppConfig>(() => config);

    // Storage Service
    final storageService = StorageService();
    await storageService.init();
    getIt.registerLazySingleton<StorageService>(() => storageService);

    // Database Service
    final databaseService = DatabaseService();
    await databaseService.database; // Initialize database
    getIt.registerLazySingleton<DatabaseService>(() => databaseService);
  }

  /// Initialize services
  static Future<void> _initServices() async {
    // Network Info
    getIt.registerLazySingleton<Connectivity>(() => Connectivity());
    getIt.registerLazySingleton<NetworkInfo>(
      () => NetworkInfoImpl(getIt<Connectivity>()),
    );

    // Secure Storage
    getIt.registerLazySingleton<FlutterSecureStorage>(
      () => const FlutterSecureStorage(
        aOptions: AndroidOptions(
          encryptedSharedPreferences: true,
        ),
        iOptions: IOSOptions(
          accessibility: KeychainAccessibility.first_unlock_this_device,
        ),
      ),
    );

    // Dio Client
    getIt.registerLazySingleton<DioClient>(
      () => DioClient.getInstance(
        getIt<AppConfig>(),
        getIt<Logger>(),
      ),
    );

    // API Service
    getIt.registerLazySingleton<ApiService>(
      () => ApiService(
        dioClient: getIt<DioClient>(),
        logger: getIt<Logger>(),
      ),
    );
  }

  /// Initialize feature dependencies
  static Future<void> _initFeatures() async {
    await _initAuthFeature();
    await _initHomeFeature();
    // Future features will be added here
  }

  /// Initialize Auth Feature dependencies
  static Future<void> _initAuthFeature() async {
    // Data Sources
    getIt.registerLazySingleton<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl(
        apiService: getIt<ApiService>(),
        logger: getIt<Logger>(),
      ),
    );

    getIt.registerLazySingleton<AuthLocalDataSource>(
      () => AuthLocalDataSourceImpl(
        storage: getIt<StorageService>(),
        secureStorage: getIt<FlutterSecureStorage>(),
        logger: getIt<Logger>(),
      ),
    );

    // Repository
    getIt.registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(
        remoteDataSource: getIt<AuthRemoteDataSource>(),
        localDataSource: getIt<AuthLocalDataSource>(),
        networkInfo: getIt<NetworkInfo>(),
        logger: getIt<Logger>(),
      ),
    );

    // Use Cases
    getIt.registerLazySingleton<LoginUseCase>(
      () => LoginUseCase(getIt<AuthRepository>()),
    );

    getIt.registerLazySingleton<LogoutUseCase>(
      () => LogoutUseCase(getIt<AuthRepository>()),
    );

    getIt.registerLazySingleton<GetCurrentUserUseCase>(
      () => GetCurrentUserUseCase(getIt<AuthRepository>()),
    );

    // BLoC
    getIt.registerFactory<AuthBloc>(
      () => AuthBloc(
        loginUseCase: getIt<LoginUseCase>(),
        logoutUseCase: getIt<LogoutUseCase>(),
        getCurrentUserUseCase: getIt<GetCurrentUserUseCase>(),
      ),
    );
  }

  /// Initialize Home Feature dependencies
  static Future<void> _initHomeFeature() async {
    // TODO: Add home feature dependencies when implemented
    // Example structure:
    //
    // // Data Sources
    // getIt.registerLazySingleton<HomeRemoteDataSource>(
    //   () => HomeRemoteDataSourceImpl(
    //     apiService: getIt<ApiService>(),
    //     logger: getIt<Logger>(),
    //   ),
    // );
    //
    // // Repository
    // getIt.registerLazySingleton<HomeRepository>(
    //   () => HomeRepositoryImpl(
    //     remoteDataSource: getIt<HomeRemoteDataSource>(),
    //     logger: getIt<Logger>(),
    //   ),
    // );
    //
    // // BLoC
    // getIt.registerFactory<HomeBloc>(
    //   () => HomeBloc(
    //     repository: getIt<HomeRepository>(),
    //   ),
    // );
  }

  /// Reset all dependencies (for testing)
  static Future<void> reset() async {
    await getIt.reset();
  }
}
