import 'package:daftare/features/auth/presentation/widgets/register/currency_option.dart';
import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/widgets/app_input.dart';
import 'package:daftare/features/auth/helpers/base_currency.dart';

/// Two pills for the shop's base currency, Syrian pound or US dollar.
class BaseCurrencySelector extends StatelessWidget {
  const BaseCurrencySelector({
    super.key,
    required this.currency,
    required this.onChanged,
  });

  final BaseCurrency currency;
  final ValueChanged<BaseCurrency> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AppFieldLabel(AppStrings.currencyLabel),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: CurrencyOption(
                label: AppStrings.currencySyp,
                selected: currency == BaseCurrency.syp,
                onTap: () => onChanged(BaseCurrency.syp),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: CurrencyOption(
                label: AppStrings.currencyUsd,
                selected: currency == BaseCurrency.usd,
                onTap: () => onChanged(BaseCurrency.usd),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
