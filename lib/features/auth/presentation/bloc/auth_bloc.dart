import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/logging/logger.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';
import '../../domain/usecases/get_current_user_usecase.dart';

part 'auth_event.dart';
part 'auth_state.dart';

/// Authentication BLoC for managing authentication state
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUseCase _loginUseCase;
  final LogoutUseCase _logoutUseCase;
  final GetCurrentUserUseCase _getCurrentUserUseCase;

  AuthBloc({
    required LoginUseCase loginUseCase,
    required LogoutUseCase logoutUseCase,
    required GetCurrentUserUseCase getCurrentUserUseCase,
  })  : _loginUseCase = loginUseCase,
        _logoutUseCase = logoutUseCase,
        _getCurrentUserUseCase = getCurrentUserUseCase,
        super(const AuthInitial()) {
    on<LoginRequested>(_onLoginRequested);
    on<LogoutRequested>(_onLogoutRequested);
    on<AuthStatusCheckRequested>(_onAuthStatusCheckRequested);
    on<EmailChanged>(_onEmailChanged);
    on<PasswordChanged>(_onPasswordChanged);
  }

  Future<void> _onLoginRequested(
    LoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    AppLogger.info('Login requested for email: ${event.email}');
    emit(const AuthLoading());

    final params = LoginParams(
      email: event.email,
      password: event.password,
      rememberMe: event.rememberMe,
    );

    final result = await _loginUseCase(params);

    switch (result) {
      case Success():
        final user = result.data;
        AppLogger.info('Login successful for user: ${user.id}');
        emit(AuthAuthenticated(user));
        break;
      case Error():
        final failure = result.error;
        AppLogger.error('Login failed', error: failure);
        emit(AuthError(_mapFailureToMessage(failure)));
        break;
    }
  }

  Future<void> _onLogoutRequested(
    LogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    AppLogger.info('Logout requested');
    emit(const AuthLoading());

    final result = await _logoutUseCase();

    switch (result) {
      case Success():
        AppLogger.info('Logout successful');
        emit(const AuthUnauthenticated());
        break;
      case Error():
        final failure = result.error;
        AppLogger.error('Logout failed', error: failure);
        emit(AuthError(_mapFailureToMessage(failure)));
        break;
    }
  }

  Future<void> _onAuthStatusCheckRequested(
    AuthStatusCheckRequested event,
    Emitter<AuthState> emit,
  ) async {
    AppLogger.info('Auth status check requested');
    emit(const AuthLoading());

    final result = await _getCurrentUserUseCase();

    switch (result) {
      case Success():
        final user = result.data;
        AppLogger.info('Authenticated user found: ${user.id}');
        emit(AuthAuthenticated(user));
        break;
      case Error():
        AppLogger.info('No authenticated user found');
        emit(const AuthUnauthenticated());
        break;
    }
  }

  void _onEmailChanged(
    EmailChanged event,
    Emitter<AuthState> emit,
  ) {
    if (state is AuthFormState) {
      final currentState = state as AuthFormState;
      emit(currentState.copyWith(email: event.email));
    } else {
      emit(AuthFormState(email: event.email));
    }
  }

  void _onPasswordChanged(
    PasswordChanged event,
    Emitter<AuthState> emit,
  ) {
    if (state is AuthFormState) {
      final currentState = state as AuthFormState;
      emit(currentState.copyWith(password: event.password));
    } else {
      emit(AuthFormState(password: event.password));
    }
  }

  String _mapFailureToMessage(Failure failure) {
    switch (failure.runtimeType) {
      case NetworkFailure _:
        return 'Network connection error. Please check your internet connection.';
      case ServerFailure _:
        return 'Server error. Please try again later.';
      case AuthFailure _:
        return 'Authentication failed. Please check your credentials.';
      case ValidationFailure _:
        return failure.message;
      default:
        return 'An unexpected error occurred. Please try again.';
    }
  }
}
