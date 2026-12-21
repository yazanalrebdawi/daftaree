import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/features/home/helpers/home_formatters.dart';
import 'package:daftare/features/home/presentation/bloc/exchange_rate/exchange_rate_bloc.dart';
import 'package:daftare/features/home/presentation/bloc/exchange_rate/exchange_rate_state.dart';
import 'package:daftare/features/home/presentation/widgets/exchange_rate/exchange_rate_form.dart';

class ExchangeRateBanner extends StatelessWidget {
  const ExchangeRateBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExchangeRateBloc, ExchangeRateState>(
      buildWhen: (previous, current) => previous.sypPerUsd != current.sypPerUsd,
      builder: (context, state) {
        if (!state.hasSavedRate) {
          return const _ExchangeRatePrompt();
        }

        final rate = state.sypPerUsd ?? 0;
        return GestureDetector(
          onTap: () => showExchangeRateSheet(context),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.primaryTint,
              borderRadius: BorderRadius.circular(AppSizes.radius),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  AppStrings.homeExchangeRateLabel,
                  style: UI.typography.labelMedium
                      .copyWith(color: AppColors.muted),
                ),
                Text(
                  formatExchangeRate(rate),
                  textDirection: TextDirection.ltr,
                  style: UI.typography.amount(const TextStyle(fontSize: 14)),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _ExchangeRatePrompt extends StatelessWidget {
  const _ExchangeRatePrompt();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => showExchangeRateSheet(context),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppSizes.radius),
          border: Border.all(
            color: AppColors.accent,
            width: AppSizes.focusBorderWidth,
          ),
        ),
        child: Row(
          children: [
            Icon(
              Icons.info_outline,
              color: AppColors.accent,
              size: UI.sizes.iconMd,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppStrings.exchangeRatePromptTitle,
                    style: UI.typography.titleSmall.copyWith(
                      color: AppColors.accent,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    AppStrings.exchangeRatePromptBody,
                    style: UI.typography.bodySmall.copyWith(
                      color: AppColors.accent,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Icon(
              Icons.chevron_left,
              color: AppColors.accent,
              size: UI.sizes.iconMd,
            ),
          ],
        ),
      ),
    );
  }
}
