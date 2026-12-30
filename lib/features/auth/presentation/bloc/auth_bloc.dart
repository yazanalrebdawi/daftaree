import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/app_manager/safe_emit.dart';
import 'package:daftare/core/network/logger/log.dart';
import 'package:daftare/features/auth/auth_enums.dart';
import 'package:daftare/features/auth/domain/repositories/auth_repository.dart';
import 'package:daftare/features/auth/presentation/bloc/auth_event.dart';
import 'package:daftare/features/auth/presentation/bloc/auth_state.dart';

/// Owns login and register.
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc({
    required AuthRepository authRepository,
  })  : _authRepository = authRepository,
        super(const AuthState()) {
    on<LoginRequested>(_onLoginRequested);
    on<RegisterRequested>(_onRegisterRequested);
  }

  final AuthRepository _authRepository;

  Future<void> _onLoginRequested(
    LoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    if (state.isLoggingIn) return;

    safeEmit(
      emit,
      state.copyWith(
        isLoggingIn: true,
        clearSuccess: true,
        clearError: true,
      ),
    );

    final result = await _authRepository.login(event.params);

    result.fold(
      (failure) {
        Logger.logError(failure, 'AuthBloc.login');
        safeEmit(
          emit,
          state.copyWith(
            isLoggingIn: false,
            errorMessage: failure.message,
          ),
        );
      },
      (session) {
        safeEmit(
          emit,
          state.copyWith(
            isLoggingIn: false,
            session: session,
            success: AuthSuccess.loggedIn,
          ),
        );
      },
    );
  }

  Future<void> _onRegisterRequested(
    RegisterRequested event,
    Emitter<AuthState> emit,
  ) async {
    if (state.isRegistering) return;

    safeEmit(
      emit,
      state.copyWith(
        isRegistering: true,
        clearSuccess: true,
        clearError: true,
      ),
    );

    final result = await _authRepository.register(event.params);

    result.fold(
      (failure) {
        Logger.logError(failure, 'AuthBloc.register');
        safeEmit(
          emit,
          state.copyWith(
            isRegistering: false,
            errorMessage: failure.message,
          ),
        );
      },
      (session) {
        safeEmit(
          emit,
          state.copyWith(
            isRegistering: false,
            session: session,
            success: AuthSuccess.registered,
          ),
        );
      },
    );
  }
}
