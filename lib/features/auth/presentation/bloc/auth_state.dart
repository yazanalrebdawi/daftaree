import 'package:equatable/equatable.dart';
import 'package:daftare/features/auth/auth_enums.dart';
import 'package:daftare/features/auth/data/models/auth_session_model.dart';

class AuthState extends Equatable {
  const AuthState({
    this.isLoggingIn = false,
    this.isRegistering = false,
    this.success,
    this.errorMessage,
    this.session,
  });

  final bool isLoggingIn, isRegistering;
  final AuthSuccess? success;
  final String? errorMessage;
  final AuthSessionModel? session;

  bool get isBusy => isLoggingIn || isRegistering;

  AuthState copyWith({
    bool? isLoggingIn,
    bool? isRegistering,
    AuthSuccess? success,
    bool clearSuccess = false,
    String? errorMessage,
    bool clearError = false,
    AuthSessionModel? session,
    bool clearSession = false,
  }) {
    return AuthState(
      isLoggingIn: isLoggingIn ?? this.isLoggingIn,
      isRegistering: isRegistering ?? this.isRegistering,
      success: clearSuccess ? null : (success ?? this.success),
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      session: clearSession ? null : (session ?? this.session),
    );
  }

  @override
  List<Object?> get props => [
        isLoggingIn,
        isRegistering,
        success,
        errorMessage,
        session,
      ];
}
