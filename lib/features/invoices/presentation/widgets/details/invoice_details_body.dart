import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/helpers/usd_formatter.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/features/home/data/datasources/sample_movement_data.dart';
import 'package:daftare/features/invoices/data/datasources/sample_invoice_data.dart';
import 'package:daftare/features/invoices/domain/entities/invoice.dart';
import 'package:daftare/features/invoices/helpers/invoice_formatters.dart';
import 'package:daftare/features/invoices/presentation/widgets/details/invoice_details_header.dart';
import 'package:daftare/features/invoices/presentation/widgets/details/invoice_void_banner.dart';
import 'package:daftare/features/invoices/presentation/widgets/details/invoice_void_stamp.dart';
import 'package:daftare/features/invoices/presentation/widgets/share/invoice_share_buttons.dart';

class InvoiceDetailsBody extends StatelessWidget {
  const InvoiceDetailsBody({
    required this.invoice,
    required this.onBack,
    required this.onCancel,
    super.key,
  });

  final Invoice invoice;
  final VoidCallback onBack;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    final voidedAt = invoice.voidedAt;

    return ListView(
      padding: const EdgeInsets.all(AppSizes.pageGutter),
      children: [
        InvoiceDetailsHeader(
          invoice: invoice,
          onBack: onBack,
          onCancel: onCancel,
        ),
        if (invoice.isVoided && voidedAt != null) ...[
          const SizedBox(height: 16),
          InvoiceVoidBanner(voidedAt: voidedAt),
        ],
        const SizedBox(height: 16),
        _InvoiceDocument(invoice: invoice),
        const SizedBox(height: 16),
        InvoiceShareButtons(invoice: invoice),
      ],
    );
  }
}

class _InvoiceDocument extends StatelessWidget {
  const _InvoiceDocument({required this.invoice});

  final Invoice invoice;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSizes.pageGutter),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSizes.radius),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(sampleShopName, style: UI.typography.titleMedium),
          const SizedBox(height: 2),
          Text(
            sampleShopPhone,
            textDirection: TextDirection.ltr,
            style: UI.typography.bodySmall.copyWith(color: AppColors.muted),
          ),
          const SizedBox(height: 16),
          _PartyRow(invoice: invoice),
          const Divider(height: 24, color: AppColors.line),
          const _LineHeader(),
          const SizedBox(height: 8),
          _LineRow(invoice: invoice),
          const Divider(height: 24, color: AppColors.line),
          _TotalRow(invoice: invoice),
          const Divider(height: 24, color: AppColors.line),
          const _FactRow(
            label: AppStrings.invoiceCurrencyLabel,
            value: AppStrings.invoiceCurrencyUsd,
          ),
          const SizedBox(height: 8),
          _FactRow(
            label: AppStrings.movementPaymentMethodLabel,
            value: invoicePaymentLabel(invoice.paymentMethod),
          ),
          const SizedBox(height: 8),
          _StatusFact(status: invoice.status),
          const SizedBox(height: 8),
          _FactRow(
            label: AppStrings.invoiceRemainingLabel,
            value: invoice.isVoided
                ? AppStrings.invoiceRemainingEmpty
                : formatUsd(invoice.remainingCents),
            valueColor: _remainingColor(invoice),
            valueIsAmount: !invoice.isVoided,
          ),
        ],
      ),
    );
  }
}

class _PartyRow extends StatelessWidget {
  const _PartyRow({required this.invoice});

  final Invoice invoice;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppStrings.invoiceCustomerLabel,
                style:
                    UI.typography.labelMedium.copyWith(color: AppColors.muted),
              ),
              const SizedBox(height: 4),
              Text(invoice.customerName, style: UI.typography.titleSmall),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              AppStrings.invoiceDateLabel,
              style: UI.typography.labelMedium.copyWith(color: AppColors.muted),
            ),
            const SizedBox(height: 4),
            Text(
              formatInvoiceDate(invoice.issuedAt),
              style: UI.typography.titleSmall,
            ),
          ],
        ),
      ],
    );
  }
}

class _LineHeader extends StatelessWidget {
  const _LineHeader();

  @override
  Widget build(BuildContext context) {
    return const _LineCells(
      description: AppStrings.invoiceDescriptionLabel,
      quantity: AppStrings.invoiceQuantityLabel,
      unitPrice: AppStrings.invoiceUnitPriceLabel,
      total: AppStrings.invoiceSumLabel,
      muted: true,
    );
  }
}

class _LineRow extends StatelessWidget {
  const _LineRow({required this.invoice});

  final Invoice invoice;

  @override
  Widget build(BuildContext context) {
    return _LineCells(
      description: invoice.itemDescription,
      quantity: '${invoice.quantity}',
      unitPrice: formatUsd(invoice.unitPriceCents),
      total: formatUsd(invoice.totalCents),
    );
  }
}

class _LineCells extends StatelessWidget {
  const _LineCells({
    required this.description,
    required this.quantity,
    required this.unitPrice,
    required this.total,
    this.muted = false,
  });

  final String description;
  final String quantity;
  final String unitPrice;
  final String total;
  final bool muted;

  @override
  Widget build(BuildContext context) {
    final style = muted
        ? UI.typography.labelMedium.copyWith(color: AppColors.muted)
        : UI.typography.bodyMedium;

    return Row(
      children: [
        Expanded(flex: 3, child: Text(description, style: style)),
        Expanded(
          child: Text(
            quantity,
            textAlign: TextAlign.center,
            textDirection: TextDirection.ltr,
            style: style,
          ),
        ),
        Expanded(
          flex: 2,
          child: Text(
            unitPrice,
            textAlign: TextAlign.center,
            textDirection: TextDirection.ltr,
            style: style,
          ),
        ),
        Expanded(
          flex: 2,
          child: Text(
            total,
            textAlign: TextAlign.end,
            textDirection: TextDirection.ltr,
            style: style,
          ),
        ),
      ],
    );
  }
}

class _TotalRow extends StatelessWidget {
  const _TotalRow({required this.invoice});

  final Invoice invoice;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(AppStrings.invoiceSumLabel, style: UI.typography.titleSmall),
            Text(
              formatUsd(invoice.totalCents),
              textDirection: TextDirection.ltr,
              style: UI.typography.amount(const TextStyle(fontSize: 22)),
            ),
          ],
        ),
        if (invoice.isVoided) const InvoiceVoidStamp(),
      ],
    );
  }
}

class _StatusFact extends StatelessWidget {
  const _StatusFact({required this.status});

  final InvoiceStatus status;

  @override
  Widget build(BuildContext context) {
    final colors = _statusColors(status);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          AppStrings.invoiceStatusLabel,
          style: UI.typography.bodyMedium.copyWith(color: AppColors.muted),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: colors.background,
            borderRadius: BorderRadius.circular(AppSizes.radius),
          ),
          child: Text(
            invoiceStatusLabel(status),
            style: UI.typography.labelMedium.copyWith(color: colors.foreground),
          ),
        ),
      ],
    );
  }
}

class _FactRow extends StatelessWidget {
  const _FactRow({
    required this.label,
    required this.value,
    this.valueColor = AppColors.ink,
    this.valueIsAmount = false,
  });

  final String label;
  final String value;
  final Color valueColor;
  final bool valueIsAmount;

  @override
  Widget build(BuildContext context) {
    final valueStyle = valueIsAmount
        ? UI.typography.amount(const TextStyle(fontSize: 14))
        : UI.typography.bodyMedium;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: UI.typography.bodyMedium.copyWith(color: AppColors.muted),
        ),
        Text(
          value,
          textDirection: valueIsAmount ? TextDirection.ltr : null,
          style: valueStyle.copyWith(color: valueColor),
        ),
      ],
    );
  }
}

Color _remainingColor(Invoice invoice) {
  if (invoice.isVoided) return AppColors.muted;
  if (invoice.remainingCents > 0) return AppColors.accent;
  return AppColors.ink;
}

({Color background, Color foreground}) _statusColors(InvoiceStatus status) {
  return switch (status) {
    InvoiceStatus.paid => (
        background: AppColors.primaryTint,
        foreground: AppColors.primary,
      ),
    InvoiceStatus.unpaid => (
        background: AppColors.accentTint,
        foreground: AppColors.accent,
      ),
    InvoiceStatus.voided => (
        background: AppColors.paper,
        foreground: AppColors.muted,
      ),
  };
}
