import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/helpers/usd_formatter.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/core/widgets/app_bottom_sheet.dart';
import 'package:daftare/features/customers/data/models/customer_model.dart';
import 'package:daftare/features/customers/helpers/customer_view.dart';
import 'package:daftare/features/customers/helpers/last_movement_label.dart';
import 'package:daftare/features/customers/presentation/widgets/forms/receive_payment_form.dart';

class CustomerCard extends StatelessWidget {
  const CustomerCard({
    required this.customer,
    required this.now,
    required this.onTap,
    super.key,
  });

  final CustomerModel customer;
  final DateTime now;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final owes = customerOwes(customer);

    return GestureDetector(
      onTap: onTap,
      child: Container(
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
                Text(customer.name, style: UI.typography.titleMedium),
                const SizedBox(height: 4),
                Text(
                  owes
                      ? '${AppStrings.lastMovementPrefix} '
                          '${lastMovementLabel(customerLastMovementAt(customer), now)}'
                      : AppStrings.settledInFull,
                  style:
                      UI.typography.bodySmall.copyWith(color: AppColors.muted),
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  formatUsdAmount(customer.balanceUsd),
                  style: UI.typography
                      .amount(const TextStyle(fontSize: 18))
                      .copyWith(
                          color: owes ? AppColors.accent : AppColors.muted),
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
                    style: UI.typography.labelLarge.copyWith(
                      color: owes ? AppColors.primary : AppColors.muted,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
