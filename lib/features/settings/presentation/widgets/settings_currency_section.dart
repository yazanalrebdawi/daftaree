import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/features/auth/domain/entities/base_currency.dart';
import 'package:daftare/features/auth/presentation/widgets/register/currency_option.dart';
import 'package:daftare/features/auth/presentation/widgets/register/dual_currency_switch_tile.dart';
import 'package:daftare/features/home/helpers/home_formatters.dart';
import 'package:daftare/features/home/presentation/bloc/exchange_rate/exchange_rate_bloc.dart';
import 'package:daftare/features/home/presentation/bloc/exchange_rate/exchange_rate_state.dart';
import 'package:daftare/features/home/presentation/widgets/exchange_rate/exchange_rate_form.dart';
import 'package:daftare/features/settings/presentation/widgets/settings_action_row.dart';

class SettingsCurrencySection extends StatelessWidget {
  const SettingsCurrencySection({
    required this.currency,
    required this.dualCurrencyEnabled,
    required this.onCurrencyChanged,
    required this.onDualCurrencyChanged,
    required this.onChangePassword,
    super.key,
  });

  final BaseCurrency currency;
  final bool dualCurrencyEnabled;
  final ValueChanged<BaseCurrency> onCurrencyChanged;
  final ValueChanged<bool> onDualCurrencyChanged;
  final VoidCallback onChangePassword;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(AppStrings.currencySection, style: UI.typography.titleSmall),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: CurrencyOption(
                label: AppStrings.currencySyp,
                selected: currency == BaseCurrency.syp,
                onTap: () => onCurrencyChanged(BaseCurrency.syp),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: CurrencyOption(
                label: AppStrings.currencyUsd,
                selected: currency == BaseCurrency.usd,
                onTap: () => onCurrencyChanged(BaseCurrency.usd),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          AppStrings.currencyChangeNote,
          style: UI.typography.labelSmall.copyWith(color: AppColors.muted),
        ),
        const SizedBox(height: 16),
        DualCurrencySwitchTile(
          value: dualCurrencyEnabled,
          onChanged: onDualCurrencyChanged,
        ),
        const SizedBox(height: 12),
        const _ExchangeRateRow(),
        const SizedBox(height: 12),
        SettingsActionRow(
          label: AppStrings.changePassword,
          icon: Icons.lock_outline,
          onTap: onChangePassword,
        ),
      ],
    );
  }
}

class _ExchangeRateRow extends StatelessWidget {
  const _ExchangeRateRow();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExchangeRateBloc, ExchangeRateState>(
      buildWhen: (previous, current) => previous.sypPerUsd != current.sypPerUsd,
      builder: (context, state) {
        final rate = state.sypPerUsd;
        return SettingsActionRow(
          label: AppStrings.exchangeRateSheetTitle,
          icon: Icons.currency_exchange,
          trailing: rate == null ? null : formatExchangeRate(rate),
          onTap: () => showExchangeRateSheet(context),
        );
      },
    );
  }
}
