import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/helpers/usd_formatter.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/core/widgets/ui_button.dart';
import 'package:daftare/features/customers/data/models/customer_model.dart';
import 'package:daftare/features/customers/helpers/customer_view.dart';

/// Confirms deletion. A customer who still owes money cannot be deleted.
class CustomerDeleteSheet extends StatelessWidget {
  const CustomerDeleteSheet({
    required this.customer,
    required this.onRecordPayment,
    required this.onDelete,
    super.key,
  });

  final CustomerModel customer;
  final VoidCallback onRecordPayment;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    if (customerOwes(customer)) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _BlockedNotice(customer: customer),
          const SizedBox(height: 16),
          UIButton.primary(
            label: AppStrings.recordPayment,
            expanded: true,
            onPressed: () => _closeThen(context, onRecordPayment),
          ),
          const SizedBox(height: 8),
          const _SheetTextButton(label: AppStrings.customerDeleteClose),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _FilledAction(
          label: AppStrings.customerDeleteAction,
          icon: Icons.delete_outline,
          background: AppColors.accent,
          onTap: () => _closeThen(context, onDelete),
        ),
        const SizedBox(height: 8),
        const _SheetTextButton(label: AppStrings.customerDeleteBack),
      ],
    );
  }
}

void _closeThen(BuildContext context, VoidCallback action) {
  Navigator.of(context).pop();
  WidgetsBinding.instance.addPostFrameCallback((_) => action());
}

class _BlockedNotice extends StatelessWidget {
  const _BlockedNotice({required this.customer});

  final CustomerModel customer;

  @override
  Widget build(BuildContext context) {
    final amount = formatUsdAmount(customer.balanceUsd).replaceFirst(r'$', '');
    final message = '${AppStrings.customerDeleteBlocked} $amount '
        '${AppStrings.customerDeleteDollar}. '
        '${AppStrings.customerDeleteBlockedAction}';

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.accentTint,
        borderRadius: BorderRadius.circular(AppSizes.radius),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              message,
              style: UI.typography.bodySmall.copyWith(color: AppColors.accent),
            ),
          ),
          const SizedBox(width: 8),
          const Icon(Icons.error_outline, color: AppColors.accent, size: 20),
        ],
      ),
    );
  }
}

class _FilledAction extends StatelessWidget {
  const _FilledAction({
    required this.label,
    required this.icon,
    required this.background,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final Color background;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 48,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(AppSizes.radius),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label,
              style: UI.typography.titleMedium.copyWith(
                color: AppColors.surface,
                fontSize: 16,
              ),
            ),
            const SizedBox(width: 8),
            Icon(icon, color: AppColors.surface, size: 18),
          ],
        ),
      ),
    );
  }
}

class _SheetTextButton extends StatelessWidget {
  const _SheetTextButton({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(context).pop(),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: UI.typography.titleMedium.copyWith(color: AppColors.primary),
        ),
      ),
    );
  }
}
