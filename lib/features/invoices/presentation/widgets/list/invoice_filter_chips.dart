import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/features/invoices/data/models/invoice_model.dart';
import 'package:daftare/features/invoices/helpers/invoice_view.dart';

enum InvoiceListFilter { all, paid, unpaid, voided }

class InvoiceFilterChips extends StatelessWidget {
  const InvoiceFilterChips({
    required this.filter,
    required this.invoices,
    required this.onChanged,
    super.key,
  });

  final InvoiceListFilter filter;
  final List<InvoiceModel> invoices;
  final ValueChanged<InvoiceListFilter> onChanged;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        _InvoiceFilterChip(
          label: AppStrings.customersFilterAll,
          count: invoices.length,
          selected: filter == InvoiceListFilter.all,
          onTap: () => onChanged(InvoiceListFilter.all),
        ),
        _InvoiceFilterChip(
          label: AppStrings.paidInvoicesFilter,
          count: _count(invoiceStatusPaid),
          selected: filter == InvoiceListFilter.paid,
          onTap: () => onChanged(InvoiceListFilter.paid),
        ),
        _InvoiceFilterChip(
          label: AppStrings.invoiceUnpaid,
          count: _unpaidCount(),
          selected: filter == InvoiceListFilter.unpaid,
          onTap: () => onChanged(InvoiceListFilter.unpaid),
        ),
        _InvoiceFilterChip(
          label: AppStrings.invoiceVoided,
          count: _count(invoiceStatusCancelled),
          selected: filter == InvoiceListFilter.voided,
          onTap: () => onChanged(InvoiceListFilter.voided),
        ),
      ],
    );
  }

  int _count(String status) {
    return invoices.where((invoice) => invoice.status == status).length;
  }

  int _unpaidCount() {
    return invoices
        .where(
          (invoice) =>
              invoice.status == invoiceStatusUnpaid ||
              invoice.status == invoiceStatusPartial,
        )
        .length;
  }
}

class _InvoiceFilterChip extends StatelessWidget {
  const _InvoiceFilterChip({
    required this.label,
    required this.count,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final int count;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : AppColors.surface,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: selected ? AppColors.primary : AppColors.line,
          ),
        ),
        child: Text(
          '$label ($count)',
          style: UI.typography.labelLarge.copyWith(
            color: selected ? AppColors.surface : AppColors.ink,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
