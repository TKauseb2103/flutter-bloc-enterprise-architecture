import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:bloc_clean_coding/core/error/failures.dart';
import 'package:bloc_clean_coding/core/utils/result.dart';
import 'package:bloc_clean_coding/features/auth/domain/entities/user_entity.dart';
import 'package:bloc_clean_coding/features/auth/domain/usecases/login_usecase.dart';
import 'package:bloc_clean_coding/features/auth/domain/usecases/logout_usecase.dart';
import 'package:bloc_clean_coding/features/auth/domain/usecases/get_current_user_usecase.dart';
import 'package:bloc_clean_coding/features/auth/presentation/bloc/auth_bloc.dart';

// Mock classes
class MockLoginUseCase extends Mock implements LoginUseCase {}

class MockLogoutUseCase extends Mock implements LogoutUseCase {}

class MockGetCurrentUserUseCase extends Mock implements GetCurrentUserUseCase {}

void main() {
  late AuthBloc authBloc;
  late MockLoginUseCase mockLoginUseCase;
  late MockLogoutUseCase mockLogoutUseCase;
  late MockGetCurrentUserUseCase mockGetCurrentUserUseCase;

  // Test data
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

  setUp(() {
    mockLoginUseCase = MockLoginUseCase();
    mockLogoutUseCase = MockLogoutUseCase();
    mockGetCurrentUserUseCase = MockGetCurrentUserUseCase();

    authBloc = AuthBloc(
      loginUseCase: mockLoginUseCase,
      logoutUseCase: mockLogoutUseCase,
      getCurrentUserUseCase: mockGetCurrentUserUseCase,
    );

    // Register fallback values for mocktail
    registerFallbackValue(const LoginParams(email: '', password: ''));
  });

  tearDown(() {
    authBloc.close();
  });

  group('AuthBloc', () {
    test('initial state is AuthInitial', () {
      expect(authBloc.state, equals(const AuthInitial()));
    });

    group('LoginRequested', () {
      blocTest<AuthBloc, AuthState>(
        'emits [AuthLoading, AuthAuthenticated] when login is successful',
        build: () {
          when(() => mockLoginUseCase(any()))
              .thenAnswer((_) async => const Success(testUser));
          return authBloc;
        },
        act: (bloc) => bloc.add(const LoginRequested(
          email: testEmail,
          password: testPassword,
        )),
        expect: () => [
          const AuthLoading(),
          const AuthAuthenticated(testUser),
        ],
        verify: (_) {
          verify(() => mockLoginUseCase(any())).called(1);
        },
      );

      blocTest<AuthBloc, AuthState>(
        'emits [AuthLoading, AuthError] when login fails',
        build: () {
          when(() => mockLoginUseCase(any()))
              .thenAnswer((_) async => const Error(AuthFailure(
                    message: 'Invalid credentials',
                    code: 'AUTH_FAILED',
                  )));
          return authBloc;
        },
        act: (bloc) => bloc.add(const LoginRequested(
          email: testEmail,
          password: testPassword,
        )),
        expect: () => [
          const AuthLoading(),
          const AuthError(
              'Authentication failed. Please check your credentials.'),
        ],
      );

      blocTest<AuthBloc, AuthState>(
        'emits [AuthLoading, AuthError] when network error occurs',
        build: () {
          when(() => mockLoginUseCase(any()))
              .thenAnswer((_) async => const Error(NetworkFailure(
                    message: 'No internet connection',
                    code: 'NETWORK_ERROR',
                  )));
          return authBloc;
        },
        act: (bloc) => bloc.add(const LoginRequested(
          email: testEmail,
          password: testPassword,
        )),
        expect: () => [
          const AuthLoading(),
          const AuthError(
              'Network connection error. Please check your internet connection.'),
        ],
      );
    });

    group('LogoutRequested', () {
      blocTest<AuthBloc, AuthState>(
        'emits [AuthLoading, AuthUnauthenticated] when logout is successful',
        build: () {
          when(() => mockLogoutUseCase())
              .thenAnswer((_) async => const Success(null));
          return authBloc;
        },
        act: (bloc) => bloc.add(const LogoutRequested()),
        expect: () => [
          const AuthLoading(),
          const AuthUnauthenticated(),
        ],
        verify: (_) {
          verify(() => mockLogoutUseCase()).called(1);
        },
      );

      blocTest<AuthBloc, AuthState>(
        'emits [AuthLoading, AuthError] when logout fails',
        build: () {
          when(() => mockLogoutUseCase())
              .thenAnswer((_) async => const Error(ServerFailure(
                    message: 'Server error',
                    code: 'SERVER_ERROR',
                  )));
          return authBloc;
        },
        act: (bloc) => bloc.add(const LogoutRequested()),
        expect: () => [
          const AuthLoading(),
          const AuthError('Server error. Please try again later.'),
        ],
      );
    });

    group('AuthStatusCheckRequested', () {
      blocTest<AuthBloc, AuthState>(
        'emits [AuthLoading, AuthAuthenticated] when user is authenticated',
        build: () {
          when(() => mockGetCurrentUserUseCase())
              .thenAnswer((_) async => const Success(testUser));
          return authBloc;
        },
        act: (bloc) => bloc.add(const AuthStatusCheckRequested()),
        expect: () => [
          const AuthLoading(),
          const AuthAuthenticated(testUser),
        ],
        verify: (_) {
          verify(() => mockGetCurrentUserUseCase()).called(1);
        },
      );

      blocTest<AuthBloc, AuthState>(
        'emits [AuthLoading, AuthUnauthenticated] when user is not authenticated',
        build: () {
          when(() => mockGetCurrentUserUseCase())
              .thenAnswer((_) async => const Error(AuthFailure(
                    message: 'No user found',
                    code: 'NO_USER',
                  )));
          return authBloc;
        },
        act: (bloc) => bloc.add(const AuthStatusCheckRequested()),
        expect: () => [
          const AuthLoading(),
          const AuthUnauthenticated(),
        ],
      );
    });

    group('EmailChanged', () {
      blocTest<AuthBloc, AuthState>(
        'emits AuthFormState with updated email',
        build: () => authBloc,
        act: (bloc) => bloc.add(const EmailChanged(testEmail)),
        expect: () => [
          const AuthFormState(
            email: testEmail,
            isEmailValid:
                false, // Will be false initially as AuthFormState constructor calls validation
          ),
        ],
      );

      blocTest<AuthBloc, AuthState>(
        'emits AuthFormState with invalid email',
        build: () => authBloc,
        act: (bloc) => bloc.add(const EmailChanged('invalid-email')),
        expect: () => [
          const AuthFormState(
            email: 'invalid-email',
            isEmailValid: false,
          ),
        ],
      );
    });

    group('PasswordChanged', () {
      blocTest<AuthBloc, AuthState>(
        'emits AuthFormState with updated password',
        build: () => authBloc,
        act: (bloc) => bloc.add(const PasswordChanged(testPassword)),
        expect: () => [
          const AuthFormState(
            password: testPassword,
            isPasswordValid: false, // Will be false initially
          ),
        ],
      );

      blocTest<AuthBloc, AuthState>(
        'emits AuthFormState with invalid password',
        build: () => authBloc,
        act: (bloc) => bloc.add(const PasswordChanged('123')),
        expect: () => [
          const AuthFormState(
            password: '123',
            isPasswordValid: false,
          ),
        ],
      );
    });

    group('Form validation', () {
      blocTest<AuthBloc, AuthState>(
        'updates form state correctly when both email and password are changed',
        build: () => authBloc,
        act: (bloc) {
          bloc.add(const EmailChanged(testEmail));
          bloc.add(const PasswordChanged(testPassword));
        },
        expect: () => [
          const AuthFormState(
            email: testEmail,
            isEmailValid:
                false, // First event creates form state with validation
          ),
          const AuthFormState(
            email: testEmail,
            password: testPassword,
            isEmailValid: true, // copyWith will validate properly
            isPasswordValid: true,
          ),
        ],
      );
    });
  });
}
