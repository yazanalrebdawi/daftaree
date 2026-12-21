import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/features/home/helpers/home_formatters.dart';
import 'package:daftare/features/invoices/domain/entities/invoice.dart';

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

String invoicePaymentLabel(InvoicePaymentMethod method) => switch (method) {
      InvoicePaymentMethod.cash => AppStrings.movementPayCash,
      InvoicePaymentMethod.credit => AppStrings.movementPayCredit,
    };

String invoiceStatusLabel(InvoiceStatus status) => switch (status) {
      InvoiceStatus.paid => AppStrings.invoiceStatusPaid,
      InvoiceStatus.unpaid => AppStrings.invoiceUnpaid,
      InvoiceStatus.voided => AppStrings.invoiceVoided,
    };
