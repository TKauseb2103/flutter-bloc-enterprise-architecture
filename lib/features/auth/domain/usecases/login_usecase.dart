import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../../core/utils/result.dart';
import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

/// Parameters for login use case
class LoginParams extends UseCaseParams {
  final String email;
  final String password;
  final bool rememberMe;

  const LoginParams({
    required this.email,
    required this.password,
    this.rememberMe = false,
  });

  List<Object?> get props => [email, password, rememberMe];
}

/// Use case for user login
class LoginUseCase implements UseCase<UserEntity, LoginParams> {
  final AuthRepository repository;

  LoginUseCase(this.repository);

  @override
  Future<Result<UserEntity, Failure>> call(LoginParams params) async {
    // Validate email format
    if (!_isValidEmail(params.email)) {
      return const Error(ValidationFailure(
        message: 'Invalid email format',
        code: 'INVALID_EMAIL',
      ));
    }

    // Validate password length
    if (params.password.length < 6) {
      return const Error(ValidationFailure(
        message: 'Password must be at least 6 characters',
        code: 'INVALID_PASSWORD',
      ));
    }

    try {
      // Call repository to perform login
      final result = await repository.login(
        email: params.email,
        password: params.password,
        rememberMe: params.rememberMe,
      );

      return result.fold(
        (failure) => Error(failure),
        (user) => Success(user),
      );
    } catch (e) {
      return Error(UnknownFailure(
        message: 'An unexpected error occurred during login',
        code: 'UNKNOWN_ERROR',
        data: e,
      ));
    }
  }

  bool _isValidEmail(String email) {
    return RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$')
        .hasMatch(email);
  }
}
