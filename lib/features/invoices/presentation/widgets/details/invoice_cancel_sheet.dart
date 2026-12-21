import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/core/widgets/ui_button.dart';
import 'package:daftare/features/invoices/domain/entities/invoice.dart';

/// Confirms cancellation. A blocked invoice explains why and offers payments.
class InvoiceCancelSheet extends StatelessWidget {
  const InvoiceCancelSheet({
    required this.invoice,
    required this.onViewPayments,
    required this.onCancel,
    super.key,
  });

  final Invoice invoice;
  final VoidCallback onViewPayments;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    if (invoice.cancelBlocked) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _Notice(
            message: '${AppStrings.invoiceCancelBlocked} '
                '${invoice.customerName} '
                '${AppStrings.invoiceCancelBlockedTail}',
            background: AppColors.accentTint,
            foreground: AppColors.accent,
          ),
          const SizedBox(height: 16),
          UIButton.primary(
            label: '${AppStrings.invoiceViewPayments} ${invoice.customerName}',
            expanded: true,
            onPressed: () => _closeThen(context, onViewPayments),
          ),
          const SizedBox(height: 8),
          const _SheetTextButton(label: AppStrings.invoiceCancelClose),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const _Notice(
          message: AppStrings.invoiceCancelNotice,
          background: AppColors.primaryTint,
          foreground: AppColors.primary,
        ),
        const SizedBox(height: 16),
        _FilledAction(
          label: AppStrings.invoiceCancelAction,
          icon: Icons.cancel_outlined,
          background: AppColors.accent,
          onTap: () => _closeThen(context, onCancel),
        ),
        const SizedBox(height: 8),
        const _SheetTextButton(label: AppStrings.invoiceCancelBack),
      ],
    );
  }
}

void _closeThen(BuildContext context, VoidCallback action) {
  Navigator.of(context).pop();
  WidgetsBinding.instance.addPostFrameCallback((_) => action());
}

class _Notice extends StatelessWidget {
  const _Notice({
    required this.message,
    required this.background,
    required this.foreground,
  });

  final String message;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppSizes.radius),
      ),
      child: Row(
        children: [
          Icon(Icons.info_outline, color: foreground, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              message,
              style: UI.typography.bodySmall.copyWith(color: foreground),
            ),
          ),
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
