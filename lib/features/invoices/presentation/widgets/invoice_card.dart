import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/helpers/usd_formatter.dart';
import 'package:daftare/core/theme/app_colors.dart';
import 'package:daftare/core/theme/app_text_styles.dart';
import 'package:daftare/features/invoices/domain/entities/invoice.dart';

class InvoiceCard extends StatelessWidget {
  const InvoiceCard({required this.invoice, super.key});

  final Invoice invoice;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final paid = invoice.status == InvoiceStatus.paid;

    return Container(
      padding: const EdgeInsets.all(AppSizes.pageGutter),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSizes.radius),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(AppStrings.salesInvoice, style: textTheme.titleMedium),
              Text(
                paid ? AppStrings.invoicePaid : AppStrings.invoiceUnpaid,
                style: textTheme.labelLarge?.copyWith(
                  color: paid ? AppColors.primary : AppColors.accent,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            invoice.number,
            style: AppTextStyles.amount(const TextStyle(fontSize: 13))
                .copyWith(color: AppColors.muted),
          ),
          const Divider(height: 24, color: AppColors.line),
          Text(
            AppStrings.invoiceCustomerLabel,
            style: textTheme.labelMedium?.copyWith(color: AppColors.muted),
          ),
          const SizedBox(height: 4),
          Text(invoice.customerName, style: textTheme.titleSmall),
          const SizedBox(height: 16),
          Text(invoice.itemDescription, style: textTheme.bodyMedium),
          const SizedBox(height: 4),
          Text(
            '${invoice.quantity} ${AppStrings.invoiceQuantityTimesPrice} '
            '${formatUsd(invoice.unitPriceCents)}',
            style: textTheme.bodySmall?.copyWith(color: AppColors.muted),
          ),
          const Divider(height: 24, color: AppColors.line),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppStrings.invoiceTotalLabel,
                style: textTheme.titleSmall,
              ),
              Text(
                formatUsd(invoice.totalCents),
                style: AppTextStyles.amount(const TextStyle(fontSize: 18)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
