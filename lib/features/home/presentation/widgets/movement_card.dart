import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/helpers/usd_formatter.dart';
import 'package:daftare/core/theme/app_colors.dart';
import 'package:daftare/core/theme/app_text_styles.dart';
import 'package:daftare/features/home/domain/entities/movement.dart';
import 'package:daftare/features/home/helpers/home_formatters.dart';

class MovementCard extends StatelessWidget {
  const MovementCard({required this.movement, super.key});

  final Movement movement;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isIncome = movement.type == MovementType.income;
    final sign = isIncome ? '+' : AppStrings.minusSign;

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
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(movement.title, style: textTheme.titleMedium),
                const SizedBox(height: 4),
                Text(
                  '${formatMovementTime(movement.occurredAt)} · '
                  '${paymentMethodLabel(movement.paymentMethod)}',
                  style: textTheme.bodySmall?.copyWith(color: AppColors.muted),
                ),
                Text(
                  movement.counterparty,
                  style: textTheme.bodySmall?.copyWith(color: AppColors.muted),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Text(
            '$sign ${formatUsd(movement.amountCents)}',
            textDirection: TextDirection.ltr,
            style: AppTextStyles.amount(const TextStyle(fontSize: 18)).copyWith(
              color: isIncome ? AppColors.primary : AppColors.accent,
            ),
          ),
        ],
      ),
    );
  }
}
