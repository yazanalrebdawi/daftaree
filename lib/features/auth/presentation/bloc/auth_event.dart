import 'package:equatable/equatable.dart';
import 'package:daftare/features/auth/params/login_params.dart';
import 'package:daftare/features/auth/params/register_params.dart';

sealed class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

final class LoginRequested extends AuthEvent {
  const LoginRequested(this.params);

  final LoginParams params;

  @override
  List<Object?> get props => [params.phone, params.password];
}

final class RegisterRequested extends AuthEvent {
  const RegisterRequested(this.params);

  final RegisterParams params;

  @override
  List<Object?> get props => [
        params.shopName,
        params.phone,
        params.password,
        params.passwordConfirmation,
        params.name,
        params.defaultCurrency,
        params.dualCurrencyEnabled,
      ];
}
