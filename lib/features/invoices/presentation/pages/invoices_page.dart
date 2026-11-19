import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/app_colors.dart';
import 'package:daftare/core/widgets/app_page_header.dart';
import 'package:daftare/features/invoices/domain/entities/invoice.dart';
import 'package:daftare/features/invoices/presentation/widgets/invoice_card.dart';
import 'package:daftare/features/invoices/presentation/widgets/invoice_share_section.dart';

class InvoicesPage extends StatelessWidget {
  const InvoicesPage({required this.invoices, super.key});

  final List<Invoice> invoices;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final paidCount = invoices
        .where((invoice) => invoice.status == InvoiceStatus.paid)
        .length;

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.all(AppSizes.pageGutter),
        children: [
          AppPageHeader(title: AppStrings.invoicesTitle),
          const SizedBox(height: 8),
          Text(
            AppStrings.invoicesSubtitle,
            style: textTheme.bodySmall?.copyWith(color: AppColors.muted),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.primaryTint,
                  borderRadius: BorderRadius.circular(AppSizes.radius),
                ),
                child: Text(
                  '${AppStrings.paidInvoicesFilter} ($paidCount)',
                  style: textTheme.labelMedium?.copyWith(
                    color: AppColors.primary,
                  ),
                ),
              ),
              Text(
                AppStrings.latestInvoices,
                style: textTheme.labelMedium?.copyWith(color: AppColors.muted),
              ),
            ],
          ),
          const SizedBox(height: 12),
          for (final invoice in invoices) ...[
            InvoiceCard(invoice: invoice),
            const SizedBox(height: 24),
            const InvoiceShareSection(),
          ],
        ],
      ),
    );
  }
}
