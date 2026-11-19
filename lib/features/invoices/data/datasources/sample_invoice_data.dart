import 'package:daftare/features/invoices/domain/entities/invoice.dart';

/// Placeholder invoices until the API data source is added.
const List<Invoice> sampleInvoices = [
  Invoice(
    number: 'INV-004',
    customerName: 'أحمد المحمود',
    itemDescription: 'بيع بضاعة قطع غيار',
    quantity: 1,
    unitPriceCents: 8500,
    status: InvoiceStatus.paid,
  ),
];
