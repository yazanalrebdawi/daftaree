import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/helpers/usd_formatter.dart';
import 'package:daftare/core/theme/app_colors.dart';
import 'package:daftare/core/theme/app_text_styles.dart';
import 'package:daftare/features/home/domain/entities/daily_summary.dart';
import 'package:daftare/features/home/helpers/home_formatters.dart';

class DailyProfitCard extends StatelessWidget {
  const DailyProfitCard({required this.summary, super.key});

  final DailySummary summary;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSizes.pageGutter),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(AppSizes.radius),
      ),
      child: Column(
        children: [
          Text(
            AppStrings.homeDailyProfit,
            style: textTheme.labelLarge?.copyWith(color: AppColors.surface),
          ),
          const SizedBox(height: 8),
          Text(
            formatSignedUsd(summary.profitCents),
            textDirection: TextDirection.ltr,
            style: AppTextStyles.amount(const TextStyle(fontSize: 36))
                .copyWith(color: AppColors.surface),
          ),
          const SizedBox(height: 4),
          Text(
            AppStrings.homeDailyProfitNote,
            style: textTheme.bodySmall?.copyWith(color: AppColors.surface),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _TotalTile(
                  label: AppStrings.homeTotalIncome,
                  amountCents: summary.incomeCents,
                  color: AppColors.primary,
                  background: AppColors.surface,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _TotalTile(
                  label: AppStrings.homeTotalExpenses,
                  amountCents: summary.expenseCents,
                  color: AppColors.accent,
                  background: AppColors.accentTint,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TotalTile extends StatelessWidget {
  const _TotalTile({
    required this.label,
    required this.amountCents,
    required this.color,
    required this.background,
  });

  final String label;
  final int amountCents;
  final Color color;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppSizes.radius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: AppColors.muted,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            formatUsd(amountCents),
            style: AppTextStyles.amount(const TextStyle(fontSize: 18))
                .copyWith(color: color),
          ),
        ],
      ),
    );
  }
}
