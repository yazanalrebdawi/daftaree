import 'package:equatable/equatable.dart';
import 'package:daftare/features/auth/helpers/base_currency.dart';

sealed class SettingsEvent extends Equatable {
  const SettingsEvent();

  @override
  List<Object?> get props => [];
}

/// Loads the signed-in shop profile from `GET /auth/me`.
final class SettingsRequested extends SettingsEvent {
  const SettingsRequested();
}

/// Reloads the profile after a failed load.
final class SettingsRetryRequested extends SettingsEvent {
  const SettingsRetryRequested();
}

/// The user asked to store the shop details from the settings form.
final class SettingsSaveRequested extends SettingsEvent {
  const SettingsSaveRequested({
    required this.shopName,
    required this.ownerName,
    required this.currency,
    required this.dualCurrencyEnabled,
  });

  final String shopName;
  final String ownerName;
  final BaseCurrency currency;
  final bool dualCurrencyEnabled;

  @override
  List<Object?> get props => [
        shopName,
        ownerName,
        currency,
        dualCurrencyEnabled,
      ];
}

/// The user asked to change the account password.
final class SettingsPasswordChangeRequested extends SettingsEvent {
  const SettingsPasswordChangeRequested({
    required this.currentPassword,
    required this.password,
    required this.passwordConfirmation,
  });

  final String currentPassword;
  final String password;
  final String passwordConfirmation;

  @override
  List<Object?> get props => [
        currentPassword,
        password,
        passwordConfirmation,
      ];
}

/// The user asked to sign out of this device.
final class SettingsLogoutRequested extends SettingsEvent {
  const SettingsLogoutRequested();
}

/// The user asked to delete the account after confirming the password.
final class SettingsDeleteAccountRequested extends SettingsEvent {
  const SettingsDeleteAccountRequested({required this.password});

  final String password;

  @override
  List<Object?> get props => [password];
}
