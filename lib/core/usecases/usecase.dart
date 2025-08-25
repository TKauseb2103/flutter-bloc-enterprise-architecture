import '../error/failures.dart';
import '../utils/result.dart';

/// Base use case interface for all business logic operations
abstract class UseCase<Type, Params> {
  /// Execute the use case with given parameters
  Future<Result<Type, Failure>> call(Params params);
}

/// Use case for operations that don't require parameters
abstract class NoParamsUseCase<Type> {
  /// Execute the use case without parameters
  Future<Result<Type, Failure>> call();
}

/// Use case for stream-based operations
abstract class StreamUseCase<Type, Params> {
  /// Execute the use case and return a stream
  Stream<Result<Type, Failure>> call(Params params);
}

/// No parameters class for use cases that don't need params
class NoParams {
  const NoParams();
}

/// Base parameters class for use cases
abstract class UseCaseParams {
  const UseCaseParams();
}
