import 'dart:developer';

import 'package:printing/printing.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/helpers/usd_formatter.dart';
import 'package:daftare/features/invoices/domain/entities/invoice.dart';
import 'package:daftare/features/invoices/helpers/invoice_formatters.dart';
import 'package:daftare/features/invoices/helpers/invoice_pdf.dart';

/// Plain-text invoice used as the WhatsApp message.
String invoiceShareText(Invoice invoice) {
  final remaining = invoice.isVoided
      ? AppStrings.invoiceRemainingEmpty
      : formatUsd(invoice.remainingCents);

  return [
    '${AppStrings.invoiceDetailsTitlePrefix} ${invoice.number}',
    '${AppStrings.invoiceCustomerLabel}: ${invoice.customerName}',
    '${AppStrings.invoiceDateLabel}: ${formatInvoiceDate(invoice.issuedAt)}',
    invoice.itemDescription,
    '${invoice.quantity} ${AppStrings.invoiceQuantityTimesPrice} '
        '${formatUsd(invoice.unitPriceCents)}',
    '${AppStrings.invoiceSumLabel}: ${formatUsd(invoice.totalCents)}',
    '${AppStrings.invoiceStatusLabel}: ${invoiceStatusLabel(invoice.status)}',
    '${AppStrings.invoiceRemainingLabel}: $remaining',
  ].join('\n');
}

/// Opens WhatsApp with the invoice text. Returns false when it cannot.
Future<bool> openInvoiceOnWhatsApp(Invoice invoice) async {
  final text = invoiceShareText(invoice);
  final appUri = Uri(
    scheme: 'whatsapp',
    host: 'send',
    queryParameters: {'text': text},
  );
  final webUri = Uri.https('wa.me', '/', {'text': text});

  try {
    if (await canLaunchUrl(appUri)) {
      return launchUrl(appUri, mode: LaunchMode.externalApplication);
    }
    if (await canLaunchUrl(webUri)) {
      return launchUrl(webUri, mode: LaunchMode.externalApplication);
    }
  } catch (error, stackTrace) {
    log(
      'WhatsApp share failed for ${invoice.number}',
      error: error,
      stackTrace: stackTrace,
      name: 'invoices',
    );
  }
  return false;
}

/// Builds the invoice PDF and opens the system share sheet.
/// Returns false when the file cannot be created.
Future<bool> exportInvoicePdf(Invoice invoice) async {
  try {
    final bytes = await buildInvoicePdf(invoice);
    await Printing.sharePdf(
      bytes: bytes,
      filename: '${invoice.number}.pdf',
    );
    return true;
  } catch (error, stackTrace) {
    log(
      'PDF export failed for ${invoice.number}',
      error: error,
      stackTrace: stackTrace,
      name: 'invoices',
    );
    return false;
  }
}
