import 'package:equatable/equatable.dart';
import 'package:daftare/features/auth/domain/entities/base_currency.dart';

sealed class SettingsEvent extends Equatable {
  const SettingsEvent();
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
