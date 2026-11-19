import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/helpers/usd_formatter.dart';
import 'package:daftare/core/theme/app_colors.dart';
import 'package:daftare/core/theme/app_text_styles.dart';

class CustomersTotalCard extends StatelessWidget {
  const CustomersTotalCard({required this.totalOwedCents, super.key});

  final int totalOwedCents;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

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
            style: textTheme.labelLarge?.copyWith(color: AppColors.surface),
          ),
          const SizedBox(height: 8),
          Text(
            formatUsd(totalOwedCents),
            style: AppTextStyles.amount(
              const TextStyle(fontSize: 32),
            ).copyWith(color: AppColors.surface),
          ),
        ],
      ),
    );
  }
}
