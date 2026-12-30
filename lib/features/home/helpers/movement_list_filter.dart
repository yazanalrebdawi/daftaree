import 'package:daftare/features/home/helpers/movement_choices.dart';
import 'package:daftare/features/home/helpers/transaction_view.dart';
import 'package:daftare/features/transactions/data/models/transaction_model.dart';

/// View filter for the full movement list. Null fields mean "all".
class MovementListFilter {
  const MovementListFilter({
    this.type,
    this.customerId,
    this.customer,
    this.from,
    this.to,
  });

  final MovementType? type;
  final int? customerId;
  final String? customer;
  final DateTime? from;
  final DateTime? to;

  bool get isActive =>
      type != null ||
      customerId != null ||
      customer != null ||
      from != null ||
      to != null;
}

class MovementDayGroup {
  const MovementDayGroup({required this.day, required this.movements});

  final DateTime day;
  final List<TransactionModel> movements;

  int get netCents => movements.fold<int>(
        0,
        (sum, movement) => sum + signedMovementCents(movement),
      );
}

int signedMovementCents(TransactionModel movement) {
  final cents = transactionAmountCents(movement);
  if (movementTypeFromCode(movement.type) == MovementType.expense) {
    return -cents;
  }
  return cents;
}

List<TransactionModel> applyMovementFilter(
  List<TransactionModel> movements,
  MovementListFilter filter,
) {
  return [
    for (final movement in movements)
      if (_matches(movement, filter)) movement,
  ];
}

List<String> movementCustomerNames(List<TransactionModel> movements) {
  final names = <String>{
    for (final movement in movements)
      if (movementTypeFromCode(movement.type) != MovementType.expense &&
          transactionCounterparty(movement).trim().isNotEmpty)
        transactionCounterparty(movement),
  };
  return names.toList()..sort();
}

List<MovementDayGroup> groupMovementsByDay(List<TransactionModel> movements) {
  final byDay = <DateTime, List<TransactionModel>>{};
  final order = <DateTime>[];
  for (final movement in movements) {
    final local = movement.occurredAt.toLocal();
    final day = DateTime(local.year, local.month, local.day);
    final bucket = byDay[day];
    if (bucket == null) {
      byDay[day] = [movement];
      order.add(day);
    } else {
      bucket.add(movement);
    }
  }
  return [
    for (final day in order)
      MovementDayGroup(day: day, movements: List.unmodifiable(byDay[day]!)),
  ];
}

bool _matches(TransactionModel movement, MovementListFilter filter) {
  if (filter.type != null &&
      movementTypeFromCode(movement.type) != filter.type) {
    return false;
  }
  if (filter.customerId != null &&
      movement.customer?.id != filter.customerId) {
    return false;
  }
  if (filter.customer != null &&
      transactionCounterparty(movement) != filter.customer) {
    return false;
  }
  final local = movement.occurredAt.toLocal();
  final day = DateTime(local.year, local.month, local.day);
  final from = _dateOnly(filter.from);
  final to = _dateOnly(filter.to);
  if (from != null && day.isBefore(from)) return false;
  if (to != null && day.isAfter(to)) return false;
  return true;
}

DateTime? _dateOnly(DateTime? date) {
  if (date == null) return null;
  return DateTime(date.year, date.month, date.day);
}

String movementFilterDate(DateTime date) {
  final month = date.month.toString().padLeft(2, '0');
  final day = date.day.toString().padLeft(2, '0');
  return '${date.year}-$month-$day';
}
