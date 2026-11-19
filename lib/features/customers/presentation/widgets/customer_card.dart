import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/helpers/usd_formatter.dart';
import 'package:daftare/core/theme/app_colors.dart';
import 'package:daftare/core/theme/app_text_styles.dart';
import 'package:daftare/core/widgets/app_bottom_sheet.dart';
import 'package:daftare/features/customers/domain/entities/customer.dart';
import 'package:daftare/features/customers/helpers/last_movement_label.dart';
import 'package:daftare/features/customers/presentation/widgets/receive_payment_form.dart';

class CustomerCard extends StatelessWidget {
  const CustomerCard({required this.customer, required this.now, super.key});

  final Customer customer;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final owes = customer.owesMoney;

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
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(customer.name, style: textTheme.titleMedium),
              const SizedBox(height: 4),
              Text(
                owes
                    ? '${AppStrings.lastMovementPrefix} '
                        '${lastMovementLabel(customer.lastMovementAt, now)}'
                    : AppStrings.settledInFull,
                style: textTheme.bodySmall?.copyWith(color: AppColors.muted),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                formatUsd(customer.balanceCents),
                style: AppTextStyles.amount(const TextStyle(fontSize: 18))
                    .copyWith(color: owes ? AppColors.accent : AppColors.muted),
              ),
              const SizedBox(height: 4),
              GestureDetector(
                onTap: owes
                    ? () => AppBottomSheet.show(
                          context,
                          title: AppStrings.recordPayment,
                          subtitle: customer.name,
                          child: ReceivePaymentForm(customer: customer),
                        )
                    : null,
                child: Text(
                  owes ? AppStrings.recordPayment : AppStrings.settledMark,
                  style: textTheme.labelLarge?.copyWith(
                    color: owes ? AppColors.primary : AppColors.muted,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
