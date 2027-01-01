import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/currency/display_currency.dart';
import 'package:daftare/core/helpers/usd_formatter.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/features/home/data/models/dashboard_today_model.dart';

class DailyProfitCard extends StatelessWidget {
  const DailyProfitCard({required this.summary, super.key});

  final DashboardTodayModel summary;

  @override
  Widget build(BuildContext context) {
    final profitCents = usdCentsFromDecimal(summary.netProfitUsd);
    final incomeCents = usdCentsFromDecimal(summary.incomeUsd);
    final expenseCents = usdCentsFromDecimal(summary.expenseUsd);
    final isLoss = profitCents < 0;
    final hasNoMovements = incomeCents == 0 && expenseCents == 0;
    final foreground = AppColors.surface;
    final amountColor = isLoss ? AppColors.loss : AppColors.surface;
    final note = hasNoMovements
        ? AppStrings.homeNoMovementsNote
        : isLoss
            ? AppStrings.homeExpensesExceedIncome
            : AppStrings.homeDailyProfitNote;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSizes.pageGutter),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(AppSizes.radius),
      ),
      child: Stack(
        children: [
          Column(
            children: [
              Text(
                AppStrings.homeDailyProfit,
                style: UI.typography.labelLarge.copyWith(color: foreground),
              ),
              const SizedBox(height: 8),
              Text(
                context.money.formatSigned(profitCents),
                textDirection: TextDirection.ltr,
                style: UI.typography
                    .amount(const TextStyle(fontSize: 36))
                    .copyWith(color: amountColor),
              ),
              const SizedBox(height: 4),
              Text(
                note,
                style: UI.typography.bodySmall.copyWith(
                  color: isLoss ? AppColors.loss : AppColors.surface,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _TotalTile(
                      label: AppStrings.homeTotalIncome,
                      amountCents: incomeCents,
                      color: AppColors.primary,
                      background: AppColors.surface,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _TotalTile(
                      label: AppStrings.homeTotalExpenses,
                      amountCents: expenseCents,
                      color: AppColors.accent,
                      background: AppColors.accentTint,
                    ),
                  ),
                ],
              ),
            ],
          ),
          if (isLoss)
            const Align(
              alignment: AlignmentDirectional.topStart,
              child: Icon(
                Icons.info_outline,
                size: UISize.iconSm,
                color: AppColors.loss,
              ),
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
            style: UI.typography.labelMedium.copyWith(
              color: AppColors.muted,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            context.money.format(amountCents),
            style: UI.typography
                .amount(const TextStyle(fontSize: 18))
                .copyWith(color: color),
          ),
        ],
      ),
    );
  }
}
