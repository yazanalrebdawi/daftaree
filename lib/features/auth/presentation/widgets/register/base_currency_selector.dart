import 'package:daftare/features/auth/presentation/widgets/register/currency_option.dart';
import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/widgets/app_input.dart';
import 'package:daftare/features/auth/domain/entities/base_currency.dart';

/// Two pills for the shop's base currency, Syrian pound or US dollar.
class BaseCurrencySelector extends StatefulWidget {
  const BaseCurrencySelector({
    super.key,
    required this.onChanged,
  });

  final VoidCallback onChanged;

  @override
  State<BaseCurrencySelector> createState() => _BaseCurrencySelectorState();
}

class _BaseCurrencySelectorState extends State<BaseCurrencySelector> {
  BaseCurrency _currency = BaseCurrency.syp;

  void _select(BaseCurrency currency) {
    setState(() => _currency = currency);
    widget.onChanged();
  }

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
                selected: _currency == BaseCurrency.syp,
                onTap: () => _select(BaseCurrency.syp),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: CurrencyOption(
                label: AppStrings.currencyUsd,
                selected: _currency == BaseCurrency.usd,
                onTap: () => _select(BaseCurrency.usd),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
