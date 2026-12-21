import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';

class MovementFilterButton extends StatelessWidget {
  const MovementFilterButton({
    required this.active,
    required this.onTap,
    super.key,
  });

  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: active ? AppColors.primaryTint : AppColors.surface,
          borderRadius: BorderRadius.circular(AppSizes.radius),
          border: Border.all(
            color: active ? AppColors.primary : AppColors.line,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.tune,
              size: UI.sizes.iconSm,
              color: active ? AppColors.primary : AppColors.ink,
            ),
            const SizedBox(width: 6),
            Text(
              AppStrings.movementFilter,
              style: UI.typography.labelMedium.copyWith(
                color: active ? AppColors.primary : AppColors.ink,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
