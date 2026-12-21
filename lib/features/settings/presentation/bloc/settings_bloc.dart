import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/features/settings/data/datasources/sample_shop_profile.dart';
import 'package:daftare/features/settings/presentation/bloc/settings_event.dart';
import 'package:daftare/features/settings/presentation/bloc/settings_state.dart';

/// Owns the shop profile shown on settings and the home header.
class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  SettingsBloc() : super(const SettingsState(profile: sampleShopProfile)) {
    on<SettingsSaveRequested>(_onSaveRequested);
  }

  void _onSaveRequested(
    SettingsSaveRequested event,
    Emitter<SettingsState> emit,
  ) {
    final shopName = event.shopName.trim();
    if (shopName.isEmpty) return;

    emit(
      SettingsState(
        profile: state.profile.copyWith(
          shopName: shopName,
          ownerName: event.ownerName.trim(),
          currency: event.currency,
          dualCurrencyEnabled: event.dualCurrencyEnabled,
        ),
      ),
    );
  }
}
