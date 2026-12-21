enum InvoiceStatus { paid, unpaid, voided }

enum InvoicePaymentMethod { cash, credit }

/// A sales invoice. Amounts are in US cents.
class Invoice {
  const Invoice({
    required this.number,
    required this.customerName,
    required this.itemDescription,
    required this.quantity,
    required this.unitPriceCents,
    required this.status,
    required this.issuedAt,
    required this.paymentMethod,
    this.paidCents = 0,
    this.voidedAt,
    this.cancelBlocked = false,
  });

  final String number;
  final String customerName;
  final String itemDescription;
  final int quantity;
  final int unitPriceCents;
  final InvoiceStatus status;
  final DateTime issuedAt;
  final InvoicePaymentMethod paymentMethod;
  final int paidCents;

  /// Set when the invoice was cancelled. The number stays on the voided copy.
  final DateTime? voidedAt;

  /// True when cancelling would make this customer's payments exceed the debt.
  /// A stand-in until invoices share a payment ledger with customers.
  final bool cancelBlocked;

  int get totalCents => quantity * unitPriceCents;

  int get remainingCents {
    final remaining = totalCents - paidCents;
    if (remaining < 0) return 0;
    return remaining;
  }

  bool get isVoided => status == InvoiceStatus.voided;

  /// A voided copy. The original invoice is left unchanged.
  Invoice voidedCopy(DateTime voidedAt) {
    return Invoice(
      number: number,
      customerName: customerName,
      itemDescription: itemDescription,
      quantity: quantity,
      unitPriceCents: unitPriceCents,
      status: InvoiceStatus.voided,
      issuedAt: issuedAt,
      paymentMethod: paymentMethod,
      paidCents: paidCents,
      voidedAt: voidedAt,
      cancelBlocked: cancelBlocked,
    );
  }
}
