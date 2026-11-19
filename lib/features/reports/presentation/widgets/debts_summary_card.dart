import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/helpers/usd_formatter.dart';
import 'package:daftare/core/theme/app_colors.dart';
import 'package:daftare/core/theme/app_text_styles.dart';

class DebtsSummaryCard extends StatelessWidget {
  const DebtsSummaryCard({required this.totalDebtsCents, super.key});

  final int totalDebtsCents;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(AppSizes.pageGutter),
      decoration: BoxDecoration(
        color: AppColors.accentTint,
        borderRadius: BorderRadius.circular(AppSizes.radius),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            AppStrings.totalDebtsLabel,
            style: textTheme.labelLarge?.copyWith(color: AppColors.accent),
          ),
          Text(
            formatUsd(totalDebtsCents),
            style: AppTextStyles.amount(const TextStyle(fontSize: 18))
                .copyWith(color: AppColors.accent),
          ),
        ],
      ),
    );
  }
}
