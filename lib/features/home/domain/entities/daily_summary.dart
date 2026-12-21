import 'package:daftare/features/home/domain/entities/movement.dart';

/// Income, expenses, and net profit for the day. Amounts are in US cents.
class DailySummary {
  const DailySummary({required this.incomeCents, required this.expenseCents});

  factory DailySummary.fromMovements(List<Movement> movements) {
    int sumOf(MovementType type) => movements
        .where((movement) => movement.type == type)
        .fold(0, (sum, movement) => sum + movement.amountCents);

    // A customer payment is money in, but it is not a new sale or a new cost.
    return DailySummary(
      incomeCents: sumOf(MovementType.income),
      expenseCents: sumOf(MovementType.expense),
    );
  }

  final int incomeCents;
  final int expenseCents;

  int get profitCents => incomeCents - expenseCents;
}
