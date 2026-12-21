import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/features/home/helpers/home_formatters.dart';
import 'package:daftare/features/invoices/helpers/invoice_view.dart';

/// Parses a typed dollar amount into cents. Null when it is missing or not positive.
int? centsFromUsd(String raw) {
  final normalized = raw.trim().replaceAll(',', '.');
  final value = double.tryParse(normalized);
  if (value == null || value <= 0) return null;
  return (value * 100).round();
}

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
      _ => AppStrings.invoiceUnpaid,
    };
