import 'dart:typed_data';

import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/helpers/usd_formatter.dart';
import 'package:daftare/features/home/data/datasources/sample_movement_data.dart';
import 'package:daftare/features/invoices/data/datasources/sample_invoice_data.dart';
import 'package:daftare/features/invoices/domain/entities/invoice.dart';
import 'package:daftare/features/invoices/helpers/invoice_formatters.dart';

/// Builds a one-page PDF for [invoice]. Needs a network fetch the first time
/// the Cairo font is downloaded.
Future<Uint8List> buildInvoicePdf(Invoice invoice) async {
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
            pw.Text(sampleShopName),
            pw.Text(sampleShopPhone),
            pw.SizedBox(height: 16),
            _fact(AppStrings.invoiceCustomerLabel, invoice.customerName),
            _fact(AppStrings.invoiceDateLabel, formatInvoiceDate(invoice.issuedAt)),
            pw.SizedBox(height: 12),
            pw.Divider(),
            pw.Text(
              invoice.itemDescription,
              style: pw.TextStyle(font: medium, fontSize: 14),
            ),
            pw.SizedBox(height: 4),
            pw.Text(
              '${invoice.quantity} ${AppStrings.invoiceQuantityTimesPrice} '
              '${formatUsd(invoice.unitPriceCents)}',
            ),
            pw.SizedBox(height: 12),
            pw.Divider(),
            _fact(AppStrings.invoiceSumLabel, formatUsd(invoice.totalCents)),
            _fact(AppStrings.invoiceCurrencyLabel, AppStrings.invoiceCurrencyUsd),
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
              invoice.isVoided
                  ? AppStrings.invoiceRemainingEmpty
                  : formatUsd(invoice.remainingCents),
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
