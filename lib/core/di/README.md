# 🏗️ Dependency Injection System

## 📖 Overview

A comprehensive dependency injection system following Enterprise Architecture principles. Built with GetIt for service location and provides clean abstraction layers for all application dependencies.

## 🚀 Quick Start

### 1. Initialize DI Container

```dart
// main.dart
import 'package:your_app/core/di/di.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize all dependencies
  await InjectionContainer.init();
  
  runApp(MyApp());
}
```

### 2. Access Services

```dart
// Using ServiceLocator (Recommended)
import 'package:your_app/core/di/di.dart';

// Core services
final logger = ServiceLocator.logger;
final storage = ServiceLocator.storage;
final api = ServiceLocator.apiService;

// Auth services
final authRepo = ServiceLocator.authRepository;
final loginUseCase = ServiceLocator.loginUseCase;

// Create BLoC
final authBloc = ServiceLocator.createAuthBloc();

// Quick access
final log = ServiceLocator.quick.log;
final store = ServiceLocator.quick.store;
```

### 3. Using in Widgets

```dart
// Using BlocProvider
class LoginPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ServiceLocator.createAuthBloc(),
      child: LoginPageContent(),
    );
  }
}

// Direct service access
class MyWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final networkInfo = ServiceLocator.networkInfo;
    
    return FutureBuilder<bool>(
      future: networkInfo.isConnected,
      builder: (context, snapshot) {
        // Widget implementation
      },
    );
  }
}
```

## 🏗️ Architecture Structure

### Dependency Graph

```
┌─────────────────────────────────────────┐
│                 APP LAYER               │
│           (Widgets, Routes)             │
├─────────────────────────────────────────┤
│            PRESENTATION LAYER           │
│              (BLoCs, Pages)             │
├─────────────────────────────────────────┤
│              DOMAIN LAYER               │
│         (Use Cases, Repositories)       │
├─────────────────────────────────────────┤
│               DATA LAYER                │
│      (Repository Impl, Data Sources)    │
├─────────────────────────────────────────┤
│               CORE LAYER                │
│    (DI, Network, Storage, Logging)      │
└─────────────────────────────────────────┘
```

### Service Registration Order

1. **Core Services** - Fundamental app infrastructure
2. **External Services** - Third-party integrations  
3. **Feature Services** - Business logic components

```dart
// Initialization order
await _initCore();     // Logger, Config, Storage, Database
await _initServices(); // Network, Security, API
await _initFeatures(); // Auth, Home, etc.
```

## 🔧 Core Services

### Configuration Management
```dart
// Access app configuration
final config = ServiceLocator.appConfig;
final isDev = ServiceLocator.isDevelopment;
final isFeatureEnabled = ServiceLocator.isFeatureEnabled('darkMode');
```

### Logging System
```dart
// Structured logging
final logger = ServiceLocator.logger;
logger.info('User logged in', data: {'userId': user.id});
logger.error('API call failed', error: exception);

// Quick access
SL.quick.log.info('Quick logging');
```

### Storage Services
```dart
// Secure storage for sensitive data
final secureStorage = getIt<FlutterSecureStorage>();
await secureStorage.write(key: 'token', value: authToken);

// Regular storage for app preferences
final storage = ServiceLocator.storage;
await storage.setString('theme', 'dark');
final theme = storage.getString('theme');
```

### Network Services
```dart
// Network connectivity
final networkInfo = ServiceLocator.networkInfo;
final isConnected = await networkInfo.isConnected;

// HTTP requests
final api = ServiceLocator.apiService;
final response = await api.get('/users/profile');
```

## 🎯 Feature Implementation

### Auth Feature Structure

```
lib/features/auth/
├── data/
│   ├── datasources/
│   │   ├── auth_remote_datasource.dart
│   │   ├── auth_remote_datasource_impl.dart
│   │   ├── auth_local_datasource.dart
│   │   └── auth_local_datasource_impl.dart
│   ├── models/
│   │   └── user_model.dart
│   └── repositories/
│       └── auth_repository_impl.dart
├── domain/
│   ├── entities/
│   │   └── user_entity.dart
│   ├── repositories/
│   │   └── auth_repository.dart
│   └── usecases/
│       ├── login_usecase.dart
│       ├── logout_usecase.dart
│       └── get_current_user_usecase.dart
└── presentation/
    ├── bloc/
    │   ├── auth_bloc.dart
    │   ├── auth_event.dart
    │   └── auth_state.dart
    ├── pages/
    │   └── login_page.dart
    └── widgets/
        └── auth_components.dart
```

### Adding New Features

1. **Create Feature Structure**
```dart
// 1. Create domain interfaces
abstract class MovieRepository {
  Future<Result<List<Movie>, Failure>> getPopularMovies();
}

// 2. Create use cases
class GetPopularMoviesUseCase implements NoParamsUseCase<List<Movie>> {
  final MovieRepository repository;
  // Implementation...
}

// 3. Create data sources and repository implementation
class MovieRepositoryImpl implements MovieRepository {
  // Implementation with remote/local data sources
}

// 4. Create BLoC
class MovieBloc extends Bloc<MovieEvent, MovieState> {
  // Implementation...
}
```

2. **Register in DI Container**
```dart
// In injection_container.dart
static Future<void> _initMovieFeature() async {
  // Data Sources
  getIt.registerLazySingleton<MovieRemoteDataSource>(
    () => MovieRemoteDataSourceImpl(
      apiService: getIt<ApiService>(),
      logger: getIt<Logger>(),
    ),
  );

  // Repository
  getIt.registerLazySingleton<MovieRepository>(
    () => MovieRepositoryImpl(
      remoteDataSource: getIt<MovieRemoteDataSource>(),
      networkInfo: getIt<NetworkInfo>(),
      logger: getIt<Logger>(),
    ),
  );

  // Use Cases
  getIt.registerLazySingleton<GetPopularMoviesUseCase>(
    () => GetPopularMoviesUseCase(getIt<MovieRepository>()),
  );

  // BLoC
  getIt.registerFactory<MovieBloc>(
    () => MovieBloc(
      getPopularMoviesUseCase: getIt<GetPopularMoviesUseCase>(),
    ),
  );
}
```

3. **Add to ServiceLocator**
```dart
// In service_locator.dart
class ServiceLocator {
  // Add getters
  static MovieRepository get movieRepository => getIt<MovieRepository>();
  static GetPopularMoviesUseCase get getPopularMoviesUseCase => getIt<GetPopularMoviesUseCase>();
  static MovieBloc createMovieBloc() => getIt<MovieBloc>();
}
```

## 🧪 Testing

### Mock Services for Testing

```dart
// test/helpers/test_injection.dart
class TestInjectionContainer {
  static Future<void> init() async {
    await InjectionContainer.reset();
    
    // Register mocks
    getIt.registerLazySingleton<AuthRepository>(() => MockAuthRepository());
    getIt.registerLazySingleton<Logger>(() => MockLogger());
    getIt.registerLazySingleton<NetworkInfo>(() => MockNetworkInfo());
    
    // Register real services for integration tests
    getIt.registerLazySingleton<ApiService>(
      () => ApiService(dioClient: MockDioClient(), logger: getIt<Logger>()),
    );
  }
}

// In test files
void main() {
  setUpAll(() async {
    await TestInjectionContainer.init();
  });
  
  tearDownAll(() async {
    await ServiceLocator.reset();
  });
  
  test('should authenticate user', () async {
    // Access mocked services through ServiceLocator
    final authRepo = ServiceLocator.authRepository;
    // Test implementation...
  });
}
```

### BLoC Testing with DI

```dart
// test/presentation/bloc/auth_bloc_test.dart
void main() {
  late AuthBloc authBloc;
  late MockAuthRepository mockAuthRepository;

  setUp(() {
    mockAuthRepository = MockAuthRepository();
    
    // Override specific service for this test
    getIt.registerSingleton<AuthRepository>(mockAuthRepository);
    
    // Create BLoC with DI
    authBloc = ServiceLocator.createAuthBloc();
  });

  blocTest<AuthBloc, AuthState>(
    'should emit authenticated state when login succeeds',
    build: () {
      when(() => mockAuthRepository.login(any(), any()))
          .thenAnswer((_) async => Success(mockUser));
      return authBloc;
    },
    // Test implementation...
  );
}
```

## 📊 Best Practices

### ✅ Do's

1. **Use ServiceLocator for accessing services**
   ```dart
   // Good
   final authRepo = ServiceLocator.authRepository;
   
   // Avoid direct GetIt usage
   final authRepo = getIt<AuthRepository>(); // Less readable
   ```

2. **Register interfaces, not implementations**
   ```dart
   // Good
   getIt.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(...));
   
   // Bad
   getIt.registerLazySingleton<AuthRepositoryImpl>(() => AuthRepositoryImpl(...));
   ```

3. **Use factory registration for BLoCs**
   ```dart
   // Good - Creates new instance each time
   getIt.registerFactory<AuthBloc>(() => AuthBloc(...));
   
   // Bad - Singleton BLoCs can cause issues
   getIt.registerLazySingleton<AuthBloc>(() => AuthBloc(...));
   ```

4. **Initialize DI before running app**
   ```dart
   void main() async {
     WidgetsFlutterBinding.ensureInitialized();
     await InjectionContainer.init(); // Before runApp
     runApp(MyApp());
   }
   ```

### ❌ Don'ts

1. **Don't access services in constructors during DI setup**
2. **Don't create circular dependencies**
3. **Don't register services multiple times**
4. **Don't access DI before initialization**

## 🔍 Debugging

### Check Service Registration

```dart
// Check if service is registered
if (ServiceLocator.isRegistered<AuthRepository>()) {
  print('AuthRepository is registered');
}

// Get all registered services (development only)
void printAllServices() {
  final services = [
    'Logger',
    'StorageService', 
    'NetworkInfo',
    'AuthRepository',
    // Add others...
  ];
  
  for (final service in services) {
    try {
      final instance = getIt.get(type: service.runtimeType);
      print('✅ $service: $instance');
    } catch (e) {
      print('❌ $service: Not registered');
    }
  }
}
```

### Common Issues

1. **Service not registered error**
   ```
   Error: Object/factory with type X is not registered inside GetIt
   ```
   **Solution**: Ensure service is registered in `InjectionContainer._initFeatures()`

2. **Circular dependency error**
   ```
   Error: Circular dependency detected
   ```
   **Solution**: Break circular dependency by using interfaces or lazy loading

3. **Service accessed before initialization**
   ```
   Error: GetIt has not been initialized
   ```
   **Solution**: Call `InjectionContainer.init()` before accessing services

## 🏆 Enterprise Features

### Feature Flags Integration

```dart
// Check feature availability through DI
if (ServiceLocator.isFeatureEnabled('newDashboard')) {
  return NewDashboardPage();
} else {
  return OldDashboardPage();
}
```

### Environment-Based Registration

```dart
static Future<void> _initCore() async {
  if (ServiceLocator.isDevelopment) {
    // Development services
    getIt.registerLazySingleton<Logger>(() => DebugLogger());
  } else {
    // Production services  
    getIt.registerLazySingleton<Logger>(() => ProductionLogger());
  }
}
```

### Analytics Integration

```dart
// Register analytics based on configuration
if (ServiceLocator.isAnalyticsEnabled) {
  getIt.registerLazySingleton<AnalyticsService>(
    () => FirebaseAnalyticsService(),
  );
} else {
  getIt.registerLazySingleton<AnalyticsService>(
    () => NoOpAnalyticsService(),
  );
}
```

---

**This DI system provides a solid foundation for enterprise Flutter applications with clean architecture, comprehensive testing support, and scalable service management.** 🚀 