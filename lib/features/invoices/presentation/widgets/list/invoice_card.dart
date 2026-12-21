import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/helpers/usd_formatter.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/features/invoices/domain/entities/invoice.dart';

class InvoiceCard extends StatelessWidget {
  const InvoiceCard({required this.invoice, super.key});

  final Invoice invoice;

  @override
  Widget build(BuildContext context) {
    final status = _statusStyle(invoice.status);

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
              Text(AppStrings.salesInvoice, style: UI.typography.titleMedium),
              Text(
                status.label,
                style: UI.typography.labelLarge.copyWith(color: status.color),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            invoice.number,
            style: UI.typography
                .amount(const TextStyle(fontSize: 13))
                .copyWith(color: AppColors.muted),
          ),
          const Divider(height: 24, color: AppColors.line),
          Text(
            AppStrings.invoiceCustomerLabel,
            style: UI.typography.labelMedium.copyWith(color: AppColors.muted),
          ),
          const SizedBox(height: 4),
          Text(invoice.customerName, style: UI.typography.titleSmall),
          const SizedBox(height: 16),
          Text(invoice.itemDescription, style: UI.typography.bodyMedium),
          const SizedBox(height: 4),
          Text(
            '${invoice.quantity} ${AppStrings.invoiceQuantityTimesPrice} '
            '${formatUsd(invoice.unitPriceCents)}',
            style: UI.typography.bodySmall.copyWith(color: AppColors.muted),
          ),
          const Divider(height: 24, color: AppColors.line),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppStrings.invoiceTotalLabel,
                style: UI.typography.titleSmall,
              ),
              Text(
                formatUsd(invoice.totalCents),
                style: UI.typography.amount(const TextStyle(fontSize: 18)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

({String label, Color color}) _statusStyle(InvoiceStatus status) {
  return switch (status) {
    InvoiceStatus.paid => (
        label: AppStrings.invoicePaid,
        color: AppColors.primary,
      ),
    InvoiceStatus.unpaid => (
        label: AppStrings.invoiceUnpaid,
        color: AppColors.accent,
      ),
    InvoiceStatus.voided => (
        label: AppStrings.invoiceVoided,
        color: AppColors.muted,
      ),
  };
}
