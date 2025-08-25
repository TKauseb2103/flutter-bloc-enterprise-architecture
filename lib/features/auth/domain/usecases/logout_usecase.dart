import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../../core/utils/result.dart';
import '../repositories/auth_repository.dart';

/// Use case for user logout
class LogoutUseCase implements NoParamsUseCase<void> {
  final AuthRepository repository;

  LogoutUseCase(this.repository);

  @override
  Future<Result<void, Failure>> call() async {
    try {
      final result = await repository.logout();
      return result.fold(
        (failure) => Error(failure),
        (_) => const Success(null),
      );
    } catch (e) {
      return Error(UnknownFailure(
        message: 'An unexpected error occurred during logout',
        code: 'UNKNOWN_ERROR',
        data: e,
      ));
    }
  }
}
