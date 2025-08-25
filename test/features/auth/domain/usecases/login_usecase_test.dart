import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:bloc_clean_coding/core/error/failures.dart';
import 'package:bloc_clean_coding/core/utils/result.dart';
import 'package:bloc_clean_coding/features/auth/domain/entities/user_entity.dart';
import 'package:bloc_clean_coding/features/auth/domain/repositories/auth_repository.dart';
import 'package:bloc_clean_coding/features/auth/domain/usecases/login_usecase.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late LoginUseCase useCase;
  late MockAuthRepository mockRepository;

  setUp(() {
    mockRepository = MockAuthRepository();
    useCase = LoginUseCase(mockRepository);
  });

  const testEmail = 'test@example.com';
  const testPassword = 'password123';
  const testUser = UserEntity(
    id: '1',
    email: testEmail,
    firstName: 'Test',
    lastName: 'User',
    isEmailVerified: true,
    isActive: true,
    roles: ['user'],
  );

  group('LoginUseCase', () {
    test('should return user when login is successful', () async {
      // Arrange
      const params = LoginParams(
        email: testEmail,
        password: testPassword,
        rememberMe: false,
      );

      when(() => mockRepository.login(
            email: any(named: 'email'),
            password: any(named: 'password'),
            rememberMe: any(named: 'rememberMe'),
          )).thenAnswer((_) async => const Success(testUser));

      // Act
      final result = await useCase(params);

      // Assert
      expect(result, isA<Success<UserEntity, Failure>>());
      expect(result.dataOrNull, equals(testUser));

      verify(() => mockRepository.login(
            email: testEmail,
            password: testPassword,
            rememberMe: false,
          )).called(1);
    });

    test('should return ValidationFailure when email is invalid', () async {
      // Arrange
      const params = LoginParams(
        email: 'invalid-email',
        password: testPassword,
      );

      // Act
      final result = await useCase(params);

      // Assert
      expect(result, isA<Error<UserEntity, Failure>>());
      expect(result.errorOrNull, isA<ValidationFailure>());
      expect(result.errorOrNull?.message, equals('Invalid email format'));
      expect(result.errorOrNull?.code, equals('INVALID_EMAIL'));

      verifyNever(() => mockRepository.login(
            email: any(named: 'email'),
            password: any(named: 'password'),
            rememberMe: any(named: 'rememberMe'),
          ));
    });

    test('should return ValidationFailure when password is too short',
        () async {
      // Arrange
      const params = LoginParams(
        email: testEmail,
        password: '123',
      );

      // Act
      final result = await useCase(params);

      // Assert
      expect(result, isA<Error<UserEntity, Failure>>());
      expect(result.errorOrNull, isA<ValidationFailure>());
      expect(result.errorOrNull?.message,
          equals('Password must be at least 6 characters'));
      expect(result.errorOrNull?.code, equals('INVALID_PASSWORD'));

      verifyNever(() => mockRepository.login(
            email: any(named: 'email'),
            password: any(named: 'password'),
            rememberMe: any(named: 'rememberMe'),
          ));
    });

    test('should return failure when repository returns failure', () async {
      // Arrange
      const params = LoginParams(
        email: testEmail,
        password: testPassword,
      );

      const failure = AuthFailure(
        message: 'Invalid credentials',
        code: 'AUTH_FAILED',
      );

      when(() => mockRepository.login(
            email: any(named: 'email'),
            password: any(named: 'password'),
            rememberMe: any(named: 'rememberMe'),
          )).thenAnswer((_) async => const Error(failure));

      // Act
      final result = await useCase(params);

      // Assert
      expect(result, isA<Error<UserEntity, Failure>>());
      expect(result.errorOrNull, equals(failure));

      verify(() => mockRepository.login(
            email: testEmail,
            password: testPassword,
            rememberMe: false,
          )).called(1);
    });

    test('should handle unexpected errors', () async {
      // Arrange
      const params = LoginParams(
        email: testEmail,
        password: testPassword,
      );

      when(() => mockRepository.login(
            email: any(named: 'email'),
            password: any(named: 'password'),
            rememberMe: any(named: 'rememberMe'),
          )).thenThrow(Exception('Unexpected error'));

      // Act
      final result = await useCase(params);

      // Assert
      expect(result, isA<Error<UserEntity, Failure>>());
      expect(result.errorOrNull, isA<UnknownFailure>());
      expect(result.errorOrNull?.message,
          equals('An unexpected error occurred during login'));
      expect(result.errorOrNull?.code, equals('UNKNOWN_ERROR'));
    });

    group('LoginParams', () {
      test('should create params with correct values', () {
        const params = LoginParams(
          email: testEmail,
          password: testPassword,
          rememberMe: true,
        );

        expect(params.email, equals(testEmail));
        expect(params.password, equals(testPassword));
        expect(params.rememberMe, equals(true));
      });

      test('should have rememberMe as false by default', () {
        const params = LoginParams(
          email: testEmail,
          password: testPassword,
        );

        expect(params.rememberMe, equals(false));
      });

      test('should support equality comparison', () {
        const params1 = LoginParams(
          email: testEmail,
          password: testPassword,
          rememberMe: true,
        );

        const params2 = LoginParams(
          email: testEmail,
          password: testPassword,
          rememberMe: true,
        );

        expect(params1, equals(params2));
      });
    });
  });
}
