import 'dart:developer';

import 'package:printing/printing.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/helpers/usd_formatter.dart';
import 'package:daftare/features/invoices/data/models/invoice_model.dart';
import 'package:daftare/features/invoices/data/models/shop_model.dart';
import 'package:daftare/features/invoices/helpers/invoice_formatters.dart';
import 'package:daftare/features/invoices/helpers/invoice_pdf.dart';
import 'package:daftare/features/invoices/helpers/invoice_view.dart';

/// Plain-text invoice used as the WhatsApp message.
String invoiceShareText(InvoiceModel invoice) {
  final remaining = invoiceIsCancelled(invoice)
      ? AppStrings.invoiceRemainingEmpty
      : formatUsdAmount(invoiceRemainingUsd(invoice));
  final item = invoiceFirstItem(invoice);

  return [
    '${AppStrings.invoiceDetailsTitlePrefix} ${invoice.number}',
    '${AppStrings.invoiceCustomerLabel}: ${invoiceCustomerName(invoice)}',
    '${AppStrings.invoiceDateLabel}: ${formatInvoiceDate(invoice.issuedAt)}',
    item?.description ?? '',
    '${item?.quantity ?? ''} ${AppStrings.invoiceQuantityTimesPrice} '
        '${formatInvoiceAmount(invoice, item?.unitPrice ?? invoice.total)}',
    '${AppStrings.invoiceSumLabel}: ${formatInvoiceAmount(invoice, invoice.total)}',
    '${AppStrings.invoiceStatusLabel}: ${invoiceStatusLabel(invoice.status)}',
    '${AppStrings.invoiceRemainingLabel}: $remaining',
  ].join('\n');
}

/// Opens WhatsApp with the invoice text. Returns false when it cannot.
Future<bool> openInvoiceOnWhatsApp(InvoiceModel invoice) async {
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
Future<bool> exportInvoicePdf(InvoiceModel invoice, ShopModel shop) async {
  try {
    final bytes = await buildInvoicePdf(invoice, shop);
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
