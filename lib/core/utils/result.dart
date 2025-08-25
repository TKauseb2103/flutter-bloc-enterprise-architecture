/// Result type for handling success and failure states
sealed class Result<T, F> {
  const Result();
}

/// Success result containing data
class Success<T, F> extends Result<T, F> {
  final T data;

  const Success(this.data);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Success<T, F> &&
          runtimeType == other.runtimeType &&
          data == other.data;

  @override
  int get hashCode => data.hashCode;

  @override
  String toString() => 'Success(data: $data)';
}

/// Failure result containing error
class Error<T, F> extends Result<T, F> {
  final F error;

  const Error(this.error);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Error<T, F> &&
          runtimeType == other.runtimeType &&
          error == other.error;

  @override
  int get hashCode => error.hashCode;

  @override
  String toString() => 'Error(error: $error)';
}

/// Extension methods for Result
extension ResultExtension<T, F> on Result<T, F> {
  /// Check if result is success
  bool get isSuccess => this is Success<T, F>;

  /// Check if result is error
  bool get isError => this is Error<T, F>;

  /// Get data if success, null otherwise
  T? get dataOrNull => isSuccess ? (this as Success<T, F>).data : null;

  /// Get error if error, null otherwise
  F? get errorOrNull => isError ? (this as Error<T, F>).error : null;

  /// Fold result into a single value
  R fold<R>(R Function(F error) onError, R Function(T data) onSuccess) {
    return switch (this) {
      Success<T, F>(data: final data) => onSuccess(data),
      Error<T, F>(error: final error) => onError(error),
    };
  }

  /// Map the success value
  Result<R, F> map<R>(R Function(T) mapper) {
    return switch (this) {
      Success<T, F>(data: final data) => Success<R, F>(mapper(data)),
      Error<T, F>(error: final error) => Error<R, F>(error),
    };
  }

  /// Map the error value
  Result<T, R> mapError<R>(R Function(F) mapper) {
    return switch (this) {
      Success<T, F>(data: final data) => Success<T, R>(data),
      Error<T, F>(error: final error) => Error<T, R>(mapper(error)),
    };
  }
}
