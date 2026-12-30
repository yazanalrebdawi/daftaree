import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/helpers/usd_formatter.dart';
import 'package:daftare/features/home/helpers/home_formatters.dart';
import 'package:daftare/features/home/helpers/movement_choices.dart';
import 'package:daftare/features/home/helpers/transaction_view.dart';
import 'package:daftare/features/transactions/data/models/transaction_model.dart';

String customerStatementTitle(TransactionModel transaction) {
  final type = movementTypeFromCode(transaction.type);
  final method = paymentMethodFromCode(transaction.paymentMethod);
  final base = switch (type) {
    MovementType.customerPayment => AppStrings.customerStatementPayment,
    MovementType.income when method == PaymentMethod.credit =>
      AppStrings.customerCreditSale,
    MovementType.income => AppStrings.customerCashSale,
    MovementType.expense => AppStrings.movementTypeExpense,
  };
  final invoice = transaction.invoice?.number;
  if (invoice == null || invoice.isEmpty) return base;
  return '$base · $invoice';
}

bool customerStatementIncreasesDebt(TransactionModel transaction) =>
    movementTypeFromCode(transaction.type) != MovementType.customerPayment;

String customerStatementAmount(TransactionModel transaction) {
  final hundredths = transactionEnteredHundredths(transaction);
  final sign = customerStatementIncreasesDebt(transaction)
      ? '+'
      : AppStrings.minusSign;
  if (movementCurrencyFromCode(transaction.currency) == MovementCurrency.syp) {
    return '$sign ${formatSypGrouped(hundredths)} ${AppStrings.sypShort}';
  }
  return '$sign ${formatUsd(hundredths)}';
}

String? customerStatementUsdEquivalent(TransactionModel transaction) {
  if (movementCurrencyFromCode(transaction.currency) != MovementCurrency.syp) {
    return null;
  }
  return formatUsdAmount(transaction.amountUsd);
}
