import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/features/invoices/helpers/invoice_formatters.dart';

class InvoiceVoidBanner extends StatelessWidget {
  const InvoiceVoidBanner({required this.voidedAt, super.key});

  final DateTime voidedAt;

  @override
  Widget build(BuildContext context) {
    final message = '${AppStrings.invoiceVoidedBannerPrefix} '
        '${formatInvoiceVoidedDate(voidedAt)}. '
        '${AppStrings.invoiceVoidedBannerBody}';

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.primaryTint,
        borderRadius: BorderRadius.circular(AppSizes.radius),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.info_outline,
            color: AppColors.primary,
            size: 20,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              message,
              style: UI.typography.bodySmall.copyWith(color: AppColors.primary),
            ),
          ),
        ],
      ),
    );
  }
}
