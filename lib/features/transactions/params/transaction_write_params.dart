class TransactionWriteParams {
  const TransactionWriteParams({
    required this.type,
    required this.amount,
    required this.currency,
    required this.paymentMethod,
    this.customerId,
    this.category,
    this.occurredAt,
    this.description,
    this.rawInput,
    this.clientUuid,
  });

  final String type;
  final String amount;
  final String currency;
  final String paymentMethod;
  final int? customerId;
  final String? category;
  final DateTime? occurredAt;
  final String? description;
  final String? rawInput;
  final String? clientUuid;

  Map<String, dynamic> toJson() => {
        'type': type,
        'amount': amount,
        'currency': currency,
        'payment_method': paymentMethod,
        if (customerId != null) 'customer_id': customerId,
        if (category != null) 'category': category,
        if (occurredAt != null)
          'occurred_at': occurredAt!.toUtc().toIso8601String(),
        if (description != null) 'description': description,
        if (rawInput != null) 'raw_input': rawInput,
        if (clientUuid != null) 'client_uuid': clientUuid,
      };
}
