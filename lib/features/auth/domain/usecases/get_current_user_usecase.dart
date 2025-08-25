import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../../core/utils/result.dart';
import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

/// Use case for getting current authenticated user
class GetCurrentUserUseCase implements NoParamsUseCase<UserEntity> {
  final AuthRepository repository;

  GetCurrentUserUseCase(this.repository);

  @override
  Future<Result<UserEntity, Failure>> call() async {
    try {
      final result = await repository.getCurrentUser();
      return result.fold(
        (failure) => Error(failure),
        (user) => Success(user),
      );
    } catch (e) {
      return Error(UnknownFailure(
        message: 'An unexpected error occurred while getting current user',
        code: 'UNKNOWN_ERROR',
        data: e,
      ));
    }
  }
}
