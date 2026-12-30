import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/currency/display_currency.dart';
import 'package:daftare/core/theme/ui.dart';

class CustomerBalanceCard extends StatelessWidget {
  const CustomerBalanceCard({required this.balanceCents, super.key});

  final int balanceCents;

  @override
  Widget build(BuildContext context) {
    final settled = balanceCents <= 0;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(AppSizes.radius),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              if (settled) ...[
                const Icon(
                  Icons.check,
                  color: AppColors.surface,
                  size: 16,
                ),
                const SizedBox(width: 6),
              ],
              Text(
                settled ? AppStrings.settledInFull : AppStrings.customerOwes,
                style: UI.typography.labelLarge.copyWith(
                  color: AppColors.surface,
                ),
              ),
            ],
          ),
          Text(
            context.money.format(balanceCents),
            textDirection: TextDirection.ltr,
            style: UI.typography
                .amount(const TextStyle(fontSize: 28))
                .copyWith(color: AppColors.surface),
          ),
        ],
      ),
    );
  }
}
