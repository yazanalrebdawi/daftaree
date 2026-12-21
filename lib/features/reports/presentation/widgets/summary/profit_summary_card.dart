import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/helpers/usd_formatter.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/features/home/helpers/home_formatters.dart';

class ProfitSummaryCard extends StatelessWidget {
  const ProfitSummaryCard({
    required this.title,
    required this.periodLabel,
    required this.profitCents,
    super.key,
  });

  final String title;
  final String periodLabel;
  final int profitCents;

  @override
  Widget build(BuildContext context) {
    final profitText =
        profitCents < 0 ? formatSignedUsd(profitCents) : formatUsd(profitCents);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSizes.pageGutter),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(AppSizes.radius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: UI.typography.labelLarge.copyWith(color: AppColors.surface),
          ),
          const SizedBox(height: 8),
          Text(
            profitText,
            style: UI.typography
                .amount(const TextStyle(fontSize: 32))
                .copyWith(color: AppColors.surface),
          ),
          const SizedBox(height: 4),
          Text(
            periodLabel,
            style:
                UI.typography.bodySmall.copyWith(color: AppColors.primaryTint),
          ),
        ],
      ),
    );
  }
}
