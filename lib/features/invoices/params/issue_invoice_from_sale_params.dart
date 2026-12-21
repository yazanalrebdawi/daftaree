import 'package:daftare/features/invoices/params/invoice_item_params.dart';

class IssueInvoiceFromSaleParams {
  const IssueInvoiceFromSaleParams({required this.items});

  final List<InvoiceItemParams> items;

  Map<String, dynamic> toJson() => {
        'items': [for (final item in items) item.toJson()],
      };
}
