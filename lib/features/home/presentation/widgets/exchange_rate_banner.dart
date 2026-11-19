import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/app_colors.dart';
import 'package:daftare/core/theme/app_text_styles.dart';
import 'package:daftare/core/widgets/app_bottom_sheet.dart';
import 'package:daftare/features/home/helpers/home_formatters.dart';
import 'package:daftare/features/home/presentation/widgets/exchange_rate_form.dart';

class ExchangeRateBanner extends StatelessWidget {
  const ExchangeRateBanner({required this.sypPerUsd, super.key});

  final int sypPerUsd;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: () => AppBottomSheet.show(
        context,
        title: AppStrings.exchangeRateSheetTitle,
        subtitle: AppStrings.exchangeRateSheetSubtitle,
        child: ExchangeRateForm(sypPerUsd: sypPerUsd),
      ),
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
              style: textTheme.labelMedium?.copyWith(color: AppColors.muted),
            ),
            Text(
              formatExchangeRate(sypPerUsd),
              textDirection: TextDirection.ltr,
              style: AppTextStyles.amount(const TextStyle(fontSize: 14)),
            ),
          ],
        ),
      ),
    );
  }
}
