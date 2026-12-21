import 'package:daftare/features/invoices/params/invoice_item_params.dart';

class CreateInvoiceParams {
  const CreateInvoiceParams({
    required this.paymentMethod,
    required this.currency,
    required this.items,
    this.customerId,
    this.category,
    this.description,
    this.occurredAt,
  });

  final String paymentMethod;
  final String currency;
  final List<InvoiceItemParams> items;
  final int? customerId;
  final String? category;
  final String? description;
  final DateTime? occurredAt;

  Map<String, dynamic> toJson() => {
        'payment_method': paymentMethod,
        'currency': currency,
        'items': [for (final item in items) item.toJson()],
        if (customerId != null) 'customer_id': customerId,
        if (category != null) 'category': category,
        if (description != null) 'description': description,
        if (occurredAt != null)
          'occurred_at': occurredAt!.toUtc().toIso8601String(),
      };
}
