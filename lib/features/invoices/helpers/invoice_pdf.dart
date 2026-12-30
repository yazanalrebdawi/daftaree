import 'dart:typed_data';

import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/helpers/usd_formatter.dart';
import 'package:daftare/features/invoices/data/models/invoice_model.dart';
import 'package:daftare/features/invoices/data/models/shop_model.dart';
import 'package:daftare/features/invoices/helpers/invoice_formatters.dart';
import 'package:daftare/features/invoices/helpers/invoice_view.dart';

/// Builds a one-page PDF for [invoice]. Needs a network fetch the first time
/// the Cairo font is downloaded.
Future<Uint8List> buildInvoicePdf(InvoiceModel invoice, ShopModel shop) async {
  final regular = await PdfGoogleFonts.cairoRegular();
  final medium = await PdfGoogleFonts.cairoMedium();
  final theme = pw.ThemeData.withFont(base: regular, bold: medium);

  final document = pw.Document();
  document.addPage(
    pw.Page(
      pageTheme: pw.PageTheme(
        textDirection: pw.TextDirection.rtl,
        theme: theme,
      ),
      build: (context) {
        return pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.stretch,
          children: [
            pw.Text(
              '${AppStrings.invoiceDetailsTitlePrefix} ${invoice.number}',
              style: pw.TextStyle(font: medium, fontSize: 22),
            ),
            pw.SizedBox(height: 4),
            pw.Text(shop.name),
            pw.Text(shop.phone),
            pw.SizedBox(height: 16),
            _fact(AppStrings.invoiceCustomerLabel, invoiceCustomerName(invoice)),
            _fact(AppStrings.invoiceDateLabel, formatInvoiceDate(invoice.issuedAt)),
            pw.SizedBox(height: 12),
            pw.Divider(),
            for (final item in invoice.items) ...[
              pw.Text(
                item.description,
                style: pw.TextStyle(font: medium, fontSize: 14),
              ),
              pw.SizedBox(height: 4),
              pw.Text(
                '${item.quantity} ${AppStrings.invoiceQuantityTimesPrice} '
                '${formatInvoiceAmount(invoice, item.unitPrice)}',
              ),
              pw.SizedBox(height: 8),
            ],
            pw.Divider(),
            _fact(
              AppStrings.invoiceSumLabel,
              formatInvoiceAmount(invoice, invoice.total),
            ),
            _fact(
              AppStrings.invoiceCurrencyLabel,
              invoiceCurrencyLabel(invoice.currency),
            ),
            _fact(
              AppStrings.movementPaymentMethodLabel,
              invoicePaymentLabel(invoice.paymentMethod),
            ),
            _fact(
              AppStrings.invoiceStatusLabel,
              invoiceStatusLabel(invoice.status),
            ),
            _fact(
              AppStrings.invoiceRemainingLabel,
              invoiceIsCancelled(invoice)
                  ? AppStrings.invoiceRemainingEmpty
                  : formatUsdAmount(invoiceRemainingUsd(invoice)),
            ),
          ],
        );
      },
    ),
  );

  return document.save();
}

pw.Widget _fact(String label, String value) {
  return pw.Padding(
    padding: const pw.EdgeInsets.only(bottom: 6),
    child: pw.Row(
      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
      children: [
        pw.Text(label),
        pw.Text(value),
      ],
    ),
  );
}
