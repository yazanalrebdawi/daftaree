import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/helpers/usd_formatter.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/features/invoices/data/models/invoice_model.dart';
import 'package:daftare/features/invoices/data/models/shop_model.dart';
import 'package:daftare/features/invoices/helpers/invoice_formatters.dart';
import 'package:daftare/features/invoices/helpers/invoice_view.dart';
import 'package:daftare/features/invoices/presentation/widgets/details/invoice_details_header.dart';
import 'package:daftare/features/invoices/presentation/widgets/details/invoice_void_banner.dart';
import 'package:daftare/features/invoices/presentation/widgets/details/invoice_void_stamp.dart';
import 'package:daftare/features/invoices/presentation/widgets/share/invoice_share_buttons.dart';

class InvoiceDetailsBody extends StatelessWidget {
  const InvoiceDetailsBody({
    required this.invoice,
    required this.shop,
    required this.onBack,
    required this.onCancel,
    super.key,
  });

  final InvoiceModel invoice;
  final ShopModel shop;
  final VoidCallback onBack;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    final voidedAt = invoice.cancelledAt;

    return ListView(
      padding: const EdgeInsets.all(AppSizes.pageGutter),
      children: [
        InvoiceDetailsHeader(
          invoice: invoice,
          onBack: onBack,
          onCancel: onCancel,
        ),
        if (invoiceIsCancelled(invoice) && voidedAt != null) ...[
          const SizedBox(height: 16),
          InvoiceVoidBanner(voidedAt: voidedAt),
        ],
        const SizedBox(height: 16),
        _InvoiceDocument(invoice: invoice, shop: shop),
        const SizedBox(height: 16),
        InvoiceShareButtons(invoice: invoice, shop: shop),
      ],
    );
  }
}

class _InvoiceDocument extends StatelessWidget {
  const _InvoiceDocument({required this.invoice, required this.shop});

  final InvoiceModel invoice;
  final ShopModel shop;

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
          Text(shop.name, style: UI.typography.titleMedium),
          const SizedBox(height: 2),
          Text(
            shop.phone,
            textDirection: TextDirection.ltr,
            style: UI.typography.bodySmall.copyWith(color: AppColors.muted),
          ),
          const SizedBox(height: 16),
          _PartyRow(invoice: invoice),
          const Divider(height: 24, color: AppColors.line),
          const _LineHeader(),
          const SizedBox(height: 8),
          for (final item in invoice.items) ...[
            _LineRow(invoice: invoice, itemIndex: invoice.items.indexOf(item)),
            const SizedBox(height: 8),
          ],
          const Divider(height: 24, color: AppColors.line),
          _TotalRow(invoice: invoice),
          const Divider(height: 24, color: AppColors.line),
          _FactRow(
            label: AppStrings.invoiceCurrencyLabel,
            value: invoiceCurrencyLabel(invoice.currency),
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
            value: invoiceIsCancelled(invoice)
                ? AppStrings.invoiceRemainingEmpty
                : formatUsdAmount(invoiceRemainingUsd(invoice)),
            valueColor: _remainingColor(invoice),
            valueIsAmount: !invoiceIsCancelled(invoice),
          ),
        ],
      ),
    );
  }
}

class _PartyRow extends StatelessWidget {
  const _PartyRow({required this.invoice});

  final InvoiceModel invoice;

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
              Text(
                invoiceCustomerName(invoice),
                style: UI.typography.titleSmall,
              ),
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
  const _LineRow({required this.invoice, required this.itemIndex});

  final InvoiceModel invoice;
  final int itemIndex;

  @override
  Widget build(BuildContext context) {
    final item = invoice.items[itemIndex];
    return _LineCells(
      description: item.description,
      quantity: item.quantity.toString(),
      unitPrice: formatInvoiceAmount(invoice, item.unitPrice),
      total: formatInvoiceAmount(invoice, item.lineTotal),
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

  final InvoiceModel invoice;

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
              formatInvoiceAmount(invoice, invoice.total),
              textDirection: TextDirection.ltr,
              style: UI.typography.amount(const TextStyle(fontSize: 22)),
            ),
          ],
        ),
        if (invoiceIsCancelled(invoice)) const InvoiceVoidStamp(),
      ],
    );
  }
}

class _StatusFact extends StatelessWidget {
  const _StatusFact({required this.status});

  final String status;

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

Color _remainingColor(InvoiceModel invoice) {
  if (invoiceIsCancelled(invoice)) return AppColors.muted;
  if (usdCentsFromDecimal(invoiceRemainingUsd(invoice)) > 0) {
    return AppColors.accent;
  }
  return AppColors.ink;
}

({Color background, Color foreground}) _statusColors(String status) {
  return switch (status) {
    invoiceStatusPaid => (
        background: AppColors.primaryTint,
        foreground: AppColors.primary,
      ),
    invoiceStatusCancelled => (
        background: AppColors.paper,
        foreground: AppColors.muted,
      ),
    invoiceStatusPartial => (
        background: AppColors.accentTint,
        foreground: AppColors.accent,
      ),
    _ => (
        background: AppColors.accentTint,
        foreground: AppColors.accent,
      ),
  };
}
