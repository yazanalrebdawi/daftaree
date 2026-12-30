import 'package:decimal/decimal.dart';
import 'package:daftare/features/invoices/data/models/invoice_item_model.dart';
import 'package:daftare/features/invoices/data/models/invoice_model.dart';

const String invoiceStatusPaid = 'paid';
const String invoiceStatusUnpaid = 'unpaid';
const String invoiceStatusPartial = 'partial';
const String invoiceStatusCancelled = 'cancelled';

const String invoicePaymentCash = 'cash';
const String invoicePaymentCredit = 'credit';

bool invoiceIsCancelled(InvoiceModel invoice) =>
    invoice.status == invoiceStatusCancelled;

String invoiceCustomerName(InvoiceModel invoice) =>
    invoice.customer?.name ?? '';

InvoiceItemModel? invoiceFirstItem(InvoiceModel invoice) =>
    invoice.items.isEmpty ? null : invoice.items.first;

Decimal invoiceRemainingUsd(InvoiceModel invoice) =>
    invoice.remainingUsd ?? Decimal.zero;

bool invoiceIsSyp(InvoiceModel invoice) =>
    invoice.currency.toUpperCase() == 'SYP';
