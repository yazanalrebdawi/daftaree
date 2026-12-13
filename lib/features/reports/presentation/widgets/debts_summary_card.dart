import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/helpers/usd_formatter.dart';
import 'package:daftare/core/theme/ui.dart';

class DebtsSummaryCard extends StatelessWidget {
  const DebtsSummaryCard({required this.totalDebtsCents, super.key});

  final int totalDebtsCents;

  @override
  Widget build(BuildContext context) {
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
            style: UI.typography.labelLarge.copyWith(color: AppColors.accent),
          ),
          Text(
            formatUsd(totalDebtsCents),
            style: UI.typography
                .amount(const TextStyle(fontSize: 18))
                .copyWith(color: AppColors.accent),
          ),
        ],
      ),
    );
  }
}
