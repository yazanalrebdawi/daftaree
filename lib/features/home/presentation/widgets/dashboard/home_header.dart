import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/features/home/presentation/widgets/exchange_rate/exchange_rate_form.dart';

/// Shop name and status on the start side, with settings and currency opposite.
class HomeHeader extends StatelessWidget {
  const HomeHeader({
    required this.shopName,
    required this.onSettingsTap,
    super.key,
  });

  final String shopName;
  final VoidCallback onSettingsTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(shopName, style: UI.typography.headlineSmall),
              const SizedBox(height: 4),
              Text(
                AppStrings.homeOnlineStatus,
                style: UI.typography.bodySmall.copyWith(color: AppColors.muted),
              ),
            ],
          ),
        ),
        GestureDetector(
          onTap: onSettingsTap,
          child: Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.surface,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.line),
            ),
            child: const Icon(
              Icons.settings_outlined,
              color: AppColors.ink,
              size: 20,
            ),
          ),
        ),
        const SizedBox(width: 8),
        GestureDetector(
          onTap: () => showExchangeRateSheet(context),
          child: const _CurrencyPill(),
        ),
      ],
    );
  }
}

class _CurrencyPill extends StatelessWidget {
  const _CurrencyPill();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSizes.radius),
        border: Border.all(color: AppColors.line),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            AppStrings.usdCode,
            style: UI.typography.labelLarge.copyWith(
              color: AppColors.ink,
            ),
          ),
          const SizedBox(width: 4),
          const Icon(
            Icons.keyboard_arrow_down,
            size: 18,
            color: AppColors.muted,
          ),
        ],
      ),
    );
  }
}
