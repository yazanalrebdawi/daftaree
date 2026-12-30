import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';

/// Credit sale and edit. A payment button is added while the customer owes money.
class CustomerAccountActions extends StatelessWidget {
  const CustomerAccountActions({
    required this.owesMoney,
    required this.onRecordPayment,
    required this.onEdit,
    super.key,
  });

  final bool owesMoney;
  final VoidCallback onRecordPayment;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (owesMoney) ...[
          Expanded(
            child: _AccountAction(
              label: AppStrings.recordPayment,
              filled: true,
              onTap: onRecordPayment,
            ),
          ),
          const SizedBox(width: 8),
        ],
        const Expanded(
          child: _AccountAction(label: AppStrings.customerCreditSale),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _AccountAction(
            label: AppStrings.customerEdit,
            icon: Icons.edit_outlined,
            onTap: onEdit,
          ),
        ),
      ],
    );
  }
}

class _AccountAction extends StatelessWidget {
  const _AccountAction({
    required this.label,
    this.icon,
    this.filled = false,
    this.onTap,
  });

  final String label;
  final IconData? icon;
  final bool filled;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final color = filled ? AppColors.surface : AppColors.primary;
    final style = UI.typography.titleMedium.copyWith(
      color: color,
      fontSize: 14,
    );

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 48,
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: filled ? AppColors.primary : AppColors.primaryTint,
          borderRadius: BorderRadius.circular(AppSizes.radius),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              child: Text(
                label,
                style: style,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (icon != null) ...[
              const SizedBox(width: 4),
              Icon(icon, color: color, size: 16),
            ],
          ],
        ),
      ),
    );
  }
}
