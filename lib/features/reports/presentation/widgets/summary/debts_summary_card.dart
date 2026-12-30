import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/currency/display_currency.dart';
import 'package:daftare/core/theme/ui.dart';

/// Current customer debts. Stays at the bottom of every report.
class DebtsSummaryCard extends StatelessWidget {
  const DebtsSummaryCard({
    required this.totalDebtsCents,
    required this.owingCount,
    super.key,
  });

  final int totalDebtsCents;
  final int owingCount;

  @override
  Widget build(BuildContext context) {
    final subtitle = '${AppStrings.debtsDueNow} $owingCount '
        '${AppStrings.debtsEnteredPeriod}';

    return Container(
      padding: const EdgeInsets.all(AppSizes.pageGutter),
      decoration: BoxDecoration(
        color: AppColors.accentTint,
        borderRadius: BorderRadius.circular(AppSizes.radius),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.debtsCurrentTitle,
                  style: UI.typography.titleSmall.copyWith(
                    color: AppColors.accent,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: UI.typography.bodySmall.copyWith(
                    color: AppColors.accent,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Text(
            context.money.format(totalDebtsCents),
            textDirection: TextDirection.ltr,
            style: UI.typography
                .amount(const TextStyle(fontSize: 20))
                .copyWith(color: AppColors.accent),
          ),
        ],
      ),
    );
  }
}
