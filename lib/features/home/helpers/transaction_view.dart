import 'package:decimal/decimal.dart';
import 'package:daftare/core/helpers/usd_formatter.dart';
import 'package:daftare/features/home/helpers/movement_choices.dart';
import 'package:daftare/features/transactions/data/models/transaction_model.dart';

String transactionTitle(TransactionModel transaction) =>
    transaction.description?.trim() ?? '';

String transactionOriginalSentence(TransactionModel transaction) {
  final raw = transaction.rawInput?.trim() ?? '';
  if (raw.isNotEmpty) return raw;
  return transactionTitle(transaction);
}

String transactionCounterparty(TransactionModel transaction) {
  final customer = transaction.customer?.name.trim() ?? '';
  if (customer.isNotEmpty) return customer;
  return transaction.categoryLabel?.trim() ?? '';
}

int transactionAmountCents(TransactionModel transaction) =>
    usdCentsFromDecimal(transaction.amountUsd);

int transactionEnteredHundredths(TransactionModel transaction) =>
    usdCentsFromDecimal(transaction.amount);

int? transactionRateSyp(TransactionModel transaction) {
  if (transaction.exchangeRate <= Decimal.zero) return null;
  return transaction.exchangeRate.round().toBigInt().toInt();
}

bool transactionIsMoneyIn(TransactionModel transaction) =>
    movementTypeFromCode(transaction.type) != MovementType.expense;
