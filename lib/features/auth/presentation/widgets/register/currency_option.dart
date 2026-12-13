import 'package:flutter/material.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/core/constants/app_sizes.dart';

class CurrencyOption extends StatelessWidget {
  const CurrencyOption({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppSizes.controlHeight);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: AppSizes.controlHeight,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? AppColors.primaryTint : AppColors.surface,
          borderRadius: radius,
          border: Border.all(
            color: selected ? AppColors.primaryTint : AppColors.line,
          ),
        ),
        child: Text(
          label,
          style: UI.typography.body(const TextStyle(fontSize: 16)).copyWith(
                color: selected ? AppColors.primary : AppColors.ink,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
              ),
        ),
      ),
    );
  }
}
