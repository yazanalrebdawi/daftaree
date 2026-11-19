enum InvoiceStatus { paid, unpaid }

/// A sales invoice. Amounts are in US cents.
class Invoice {
  const Invoice({
    required this.number,
    required this.customerName,
    required this.itemDescription,
    required this.quantity,
    required this.unitPriceCents,
    required this.status,
  });

  final String number;
  final String customerName;
  final String itemDescription;
  final int quantity;
  final int unitPriceCents;
  final InvoiceStatus status;

  int get totalCents => quantity * unitPriceCents;
}
