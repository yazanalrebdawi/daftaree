import 'package:daftare/features/home/helpers/client_uuid.dart';
import 'package:daftare/features/home/helpers/movement_choices.dart';
import 'package:daftare/features/transactions/params/transaction_write_params.dart';

TransactionWriteParams movementWriteParams({
  required MovementType type,
  required String amount,
  required MovementCurrency currency,
  required PaymentMethod paymentMethod,
  required int? customerId,
  required String? category,
  required DateTime occurredAt,
  required String description,
  String? rawInput,
  String? clientUuid,
}) {
  final cashOnly = type != MovementType.income;
  return TransactionWriteParams(
    type: movementTypeCode(type),
    amount: amount,
    currency: movementCurrencyCode(currency),
    paymentMethod: paymentMethodCode(
      cashOnly ? PaymentMethod.cash : paymentMethod,
    ),
    customerId: type == MovementType.expense ? null : customerId,
    category: category,
    occurredAt: occurredAt,
    description: description.isEmpty ? null : description,
    rawInput: rawInput,
    clientUuid: clientUuid ?? newClientUuid(),
  );
}
