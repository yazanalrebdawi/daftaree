enum MovementType { income, expense, customerPayment }

enum PaymentMethod { cash, credit }

enum MovementCurrency { usd, syp }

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
    this.originalAmountHundredths,
    this.currency = MovementCurrency.usd,
    this.exchangeRateSyp,
    this.category,
    this.voicePath,
  });

  final String id;
  final String title;

  /// Customer name. Empty for an expense, which keeps its category separately.
  final String counterparty;
  final MovementType type;
  final PaymentMethod paymentMethod;

  /// US cents, so totals stay in dollars after the rate used at save time.
  final int amountCents;

  /// The amount the user typed, in hundredths of [currency].
  final int? originalAmountHundredths;
  final MovementCurrency currency;

  /// Syrian pounds per dollar when this movement was saved.
  final int? exchangeRateSyp;

  /// Income or expense category. Empty for a customer payment.
  final String? category;
  final DateTime occurredAt;

  int get enteredHundredths => originalAmountHundredths ?? amountCents;

  /// Temp recording for this session. Not copied into app storage.
  final String? voicePath;
}
