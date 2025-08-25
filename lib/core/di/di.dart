/// Dependency Injection Barrel File
///
/// Exports all dependency injection related components for easy importing.
library;

// Core DI
export 'injection_container.dart';
export 'service_locator.dart';

// GetIt instance for direct access when needed
export 'package:get_it/get_it.dart' show GetIt;
