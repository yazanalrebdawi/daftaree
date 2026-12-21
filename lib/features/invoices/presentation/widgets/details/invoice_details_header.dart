import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/features/invoices/data/models/invoice_model.dart';
import 'package:daftare/features/invoices/helpers/invoice_view.dart';

class InvoiceDetailsHeader extends StatelessWidget {
  const InvoiceDetailsHeader({
    required this.invoice,
    required this.onBack,
    required this.onCancel,
    super.key,
  });

  final InvoiceModel invoice;
  final VoidCallback onBack;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            '${AppStrings.invoiceDetailsTitlePrefix} ${invoice.number}',
            style: UI.typography.headlineSmall,
          ),
        ),
        if (!invoiceIsCancelled(invoice)) ...[
          _HeaderIconButton(
            icon: Icons.cancel_outlined,
            onTap: onCancel,
          ),
          const SizedBox(width: 8),
        ],
        _HeaderIconButton(icon: Icons.arrow_back, onTap: onBack),
      ],
    );
  }
}

class _HeaderIconButton extends StatelessWidget {
  const _HeaderIconButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          color: AppColors.surface,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: AppColors.ink, size: UI.sizes.iconSm),
      ),
    );
  }
}
