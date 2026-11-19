enum MovementType { income, expense }

enum PaymentMethod { cash, credit }

/// A money movement the shop recorded. Amounts are in US cents.
class Movement {
  const Movement({
    required this.id,
    required this.title,
    required this.counterparty,
    required this.type,
    required this.paymentMethod,
    required this.amountCents,
    required this.occurredAt,
  });

  final String id;
  final String title;

  /// The customer for a sale, or the expense category for a cost.
  final String counterparty;
  final MovementType type;
  final PaymentMethod paymentMethod;
  final int amountCents;
  final DateTime occurredAt;
}
