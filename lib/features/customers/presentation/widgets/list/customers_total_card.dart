import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/currency/display_currency.dart';
import 'package:daftare/core/theme/ui.dart';

class CustomersTotalCard extends StatelessWidget {
  const CustomersTotalCard({required this.totalOwedCents, super.key});

  final int totalOwedCents;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSizes.pageGutter),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(AppSizes.radius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppStrings.totalReceivables,
            style: UI.typography.labelLarge.copyWith(color: AppColors.surface),
          ),
          const SizedBox(height: 8),
          Text(
            context.money.format(totalOwedCents),
            style: UI.typography
                .amount(
                  const TextStyle(fontSize: 32),
                )
                .copyWith(color: AppColors.surface),
          ),
        ],
      ),
    );
  }
}
