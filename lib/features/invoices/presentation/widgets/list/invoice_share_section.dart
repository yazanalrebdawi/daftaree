import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/features/invoices/data/models/invoice_model.dart';
import 'package:daftare/features/invoices/presentation/widgets/share/invoice_share_buttons.dart';

class InvoiceShareSection extends StatelessWidget {
  const InvoiceShareSection({required this.invoice, super.key});

  final InvoiceModel invoice;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          AppStrings.shareDirectlyHint,
          style: UI.typography.bodySmall.copyWith(color: AppColors.muted),
        ),
        const SizedBox(height: 12),
        InvoiceShareButtons(invoice: invoice),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppSizes.pageGutter),
          decoration: BoxDecoration(
            color: AppColors.primaryTint,
            borderRadius: BorderRadius.circular(AppSizes.radius),
          ),
          child: Text(
            AppStrings.printReadyNote,
            textAlign: TextAlign.center,
            style: UI.typography.bodySmall.copyWith(color: AppColors.muted),
          ),
        ),
      ],
    );
  }
}
