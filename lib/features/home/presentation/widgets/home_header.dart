import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/app_colors.dart';
import 'package:daftare/core/widgets/app_bottom_sheet.dart';
import 'package:daftare/features/home/presentation/widgets/exchange_rate_form.dart';

/// Shop name and status on the start side, with the currency selector opposite.
class HomeHeader extends StatelessWidget {
  const HomeHeader({
    required this.shopName,
    required this.sypPerUsd,
    super.key,
  });

  final String shopName;
  final int sypPerUsd;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(shopName, style: textTheme.headlineSmall),
            const SizedBox(height: 4),
            Text(
              AppStrings.homeOnlineStatus,
              style: textTheme.bodySmall?.copyWith(color: AppColors.muted),
            ),
          ],
        ),
        GestureDetector(
          onTap: () => AppBottomSheet.show(
            context,
            title: AppStrings.exchangeRateSheetTitle,
            subtitle: AppStrings.exchangeRateSheetSubtitle,
            child: ExchangeRateForm(sypPerUsd: sypPerUsd),
          ),
          child: const _CurrencyPill(),
        ),
      ],
    );
  }
}

class _CurrencyPill extends StatelessWidget {
  const _CurrencyPill();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSizes.radius),
        border: Border.all(color: AppColors.line),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            AppStrings.usdCode,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: AppColors.ink,
                ),
          ),
          const SizedBox(width: 4),
          const Icon(
            Icons.keyboard_arrow_down,
            size: 18,
            color: AppColors.muted,
          ),
        ],
      ),
    );
  }
}
