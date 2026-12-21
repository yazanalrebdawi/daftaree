import 'package:decimal/decimal.dart';
import 'package:daftare/features/customers/data/models/customer_ref_model.dart';
import 'package:daftare/features/home/helpers/home_formatters.dart';
import 'package:daftare/features/home/helpers/movement_choices.dart';
import 'package:daftare/features/transactions/data/models/transaction_model.dart';

/// Builds a session transaction from the amounts typed in the movement form.
TransactionModel transactionFromEntry({
  required int id,
  required MovementType type,
  required int enteredHundredths,
  required MovementCurrency currency,
  required PaymentMethod paymentMethod,
  required String customerName,
  required String? categoryLabel,
  required DateTime occurredAt,
  required String description,
  required int? exchangeRateSyp,
  DateTime? createdAt,
}) {
  final now = createdAt ?? DateTime.now();
  final rate = exchangeRateSyp ?? 1;
  final amountUsdCents = usdCentsFromEntry(
    enteredHundredths: enteredHundredths,
    currency: currency,
    sypPerUsd: exchangeRateSyp,
  );
  final amount = (Decimal.fromInt(enteredHundredths) / Decimal.fromInt(100))
      .toDecimal();
  final amountUsd =
      (Decimal.fromInt(amountUsdCents) / Decimal.fromInt(100)).toDecimal();
  final customer = customerName.trim().isEmpty
      ? null
      : CustomerRefModel(id: 0, name: customerName.trim());

  return TransactionModel(
    id: id,
    type: movementTypeCode(type),
    amount: amount,
    currency: movementCurrencyCode(currency),
    exchangeRate: Decimal.fromInt(rate),
    amountUsd: amountUsd,
    paymentMethod: paymentMethodCode(
      type == MovementType.expense ? PaymentMethod.cash : paymentMethod,
    ),
    categoryLabel: categoryLabel,
    customer: customer,
    description: description.isEmpty ? null : description,
    rawInput: description.isEmpty ? null : description,
    occurredAt: occurredAt,
    createdAt: now,
    updatedAt: DateTime.now(),
  );
}
