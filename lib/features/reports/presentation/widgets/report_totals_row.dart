import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/helpers/usd_formatter.dart';
import 'package:daftare/core/theme/app_colors.dart';
import 'package:daftare/core/theme/app_text_styles.dart';

class ReportTotalsRow extends StatelessWidget {
  const ReportTotalsRow({
    required this.incomeCents,
    required this.expenseCents,
    super.key,
  });

  final int incomeCents;
  final int expenseCents;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(AppSizes.pageGutter),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSizes.radius),
        border: Border.all(color: AppColors.line),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _Total(
            label: AppStrings.incomeLabel,
            amount: formatUsd(incomeCents),
            color: AppColors.primary,
            labelStyle: textTheme.labelMedium,
          ),
          _Total(
            label: AppStrings.expenseLabel,
            amount: formatUsd(expenseCents),
            color: AppColors.accent,
            labelStyle: textTheme.labelMedium,
          ),
        ],
      ),
    );
  }
}

class _Total extends StatelessWidget {
  const _Total({
    required this.label,
    required this.amount,
    required this.color,
    required this.labelStyle,
  });

  final String label;
  final String amount;
  final Color color;
  final TextStyle? labelStyle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: labelStyle?.copyWith(color: AppColors.muted),
        ),
        const SizedBox(height: 4),
        Text(
          amount,
          style: AppTextStyles.amount(const TextStyle(fontSize: 16))
              .copyWith(color: color),
        ),
      ],
    );
  }
}
