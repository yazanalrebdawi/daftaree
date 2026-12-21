import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';

/// History and last-rate correction links above the save button.
class ExchangeRateSheetLinks extends StatelessWidget {
  const ExchangeRateSheetLinks({
    required this.onHistoryTap,
    required this.onCorrectLastTap,
    super.key,
  });

  final VoidCallback onHistoryTap;
  final VoidCallback onCorrectLastTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _SheetTextLink(
          label: AppStrings.exchangeRateHistory,
          icon: Icons.description_outlined,
          color: AppColors.primary,
          iconFirst: true,
          onTap: onHistoryTap,
        ),
        _SheetTextLink(
          label: AppStrings.exchangeRateCorrectLast,
          icon: Icons.edit_outlined,
          color: AppColors.accent,
          iconFirst: false,
          onTap: onCorrectLastTap,
        ),
      ],
    );
  }
}

class _SheetTextLink extends StatelessWidget {
  const _SheetTextLink({
    required this.label,
    required this.icon,
    required this.color,
    required this.iconFirst,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final Color color;
  final bool iconFirst;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final iconWidget = Icon(icon, size: UI.sizes.iconSm, color: color);
    final labelWidget = Text(
      label,
      style: UI.typography.labelLarge.copyWith(color: color),
    );

    return GestureDetector(
      onTap: onTap,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: iconFirst
            ? [iconWidget, const SizedBox(width: 4), labelWidget]
            : [labelWidget, const SizedBox(width: 4), iconWidget],
      ),
    );
  }
}
