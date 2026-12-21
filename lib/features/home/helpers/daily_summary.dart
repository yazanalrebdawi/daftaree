import 'package:decimal/decimal.dart';
import 'package:daftare/features/home/data/models/dashboard_today_model.dart';
import 'package:daftare/features/home/helpers/movement_choices.dart';
import 'package:daftare/features/transactions/data/models/transaction_model.dart';

/// Income, expenses, and net profit for the movements on screen.
DashboardTodayModel dailySummaryFromTransactions(
  List<TransactionModel> movements,
) {
  Decimal sumOf(MovementType type) => movements
      .where(
        (movement) => movementTypeFromCode(movement.type) == type,
      )
      .fold(Decimal.zero, (sum, movement) => sum + movement.amountUsd);

  final income = sumOf(MovementType.income);
  final expense = sumOf(MovementType.expense);
  return DashboardTodayModel(
    incomeUsd: income,
    expenseUsd: expense,
    netProfitUsd: income - expense,
  );
}
