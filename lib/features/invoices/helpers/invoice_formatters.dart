import 'package:decimal/decimal.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/helpers/usd_formatter.dart';
import 'package:daftare/features/home/helpers/home_formatters.dart';
import 'package:daftare/features/invoices/data/models/invoice_model.dart';
import 'package:daftare/features/invoices/helpers/invoice_view.dart';

/// Latin digits and a dot, ready to send or parse.
String normalizeInvoiceNumber(String raw) =>
    raw.trim().replaceAll(',', '.').replaceAll('٫', '.');

Decimal? invoiceDecimal(String raw) {
  final normalized = normalizeInvoiceNumber(raw);
  if (normalized.isEmpty) return null;
  return Decimal.tryParse(normalized);
}

/// Quantity greater than zero, with at most three decimal places.
bool invoiceQuantityValid(String raw) {
  final value = invoiceDecimal(raw);
  if (value == null || value <= Decimal.zero) return false;
  final parts = normalizeInvoiceNumber(raw).split('.');
  return parts.length == 1 || parts[1].length <= 3;
}

/// Unit price of zero or more, with at most two decimal places.
bool invoicePriceValid(String raw) {
  final value = invoiceDecimal(raw);
  if (value == null || value < Decimal.zero) return false;
  final parts = normalizeInvoiceNumber(raw).split('.');
  return parts.length == 1 || parts[1].length <= 2;
}

/// Amount in the invoice currency, such as "$25.00" or "132,500 ل.س".
String formatInvoiceAmount(InvoiceModel invoice, Decimal amount) {
  if (invoiceIsSyp(invoice)) {
    return '${formatSypGrouped(usdCentsFromDecimal(amount))} ${AppStrings.sypShort}';
  }
  return formatUsdAmount(amount);
}

String invoiceCurrencyLabel(String currency) =>
    currency.toUpperCase() == 'SYP'
        ? AppStrings.invoiceCurrencySyp
        : AppStrings.invoiceCurrencyUsd;

/// "17 تشرين الثاني 2026".
String formatInvoiceDate(DateTime date) =>
    '${formatFilterDate(date)} ${date.year}';

/// Day and month only, as on the voided banner: "18 تشرين الثاني".
String formatInvoiceVoidedDate(DateTime date) => formatFilterDate(date);

String invoicePaymentLabel(String method) => switch (method) {
      invoicePaymentCredit => AppStrings.movementPayCredit,
      _ => AppStrings.movementPayCash,
    };

String invoiceStatusLabel(String status) => switch (status) {
      invoiceStatusPaid => AppStrings.invoiceStatusPaid,
      invoiceStatusCancelled => AppStrings.invoiceVoided,
      invoiceStatusPartial => AppStrings.invoicePartial,
      _ => AppStrings.invoiceUnpaid,
    };
