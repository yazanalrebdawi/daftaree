import 'package:equatable/equatable.dart';

sealed class CustomerDetailsEvent extends Equatable {
  const CustomerDetailsEvent();

  @override
  List<Object?> get props => [];
}

/// Load one customer and the first page of their statement.
final class CustomerDetailsRequested extends CustomerDetailsEvent {
  const CustomerDetailsRequested(this.id);

  final int id;

  @override
  List<Object?> get props => [id];
}

/// Reload the customer and the first page of their statement.
final class CustomerDetailsRefreshed extends CustomerDetailsEvent {
  const CustomerDetailsRefreshed();
}

/// Retry after a failed load.
final class CustomerDetailsRetryRequested extends CustomerDetailsEvent {
  const CustomerDetailsRetryRequested();
}

/// Load the next page of the statement.
final class CustomerStatementLoadMoreRequested extends CustomerDetailsEvent {
  const CustomerStatementLoadMoreRequested();
}

/// The user saved a new name or phone for this customer.
final class CustomerUpdateRequested extends CustomerDetailsEvent {
  const CustomerUpdateRequested({required this.name, this.phone});

  final String name;
  final String? phone;

  @override
  List<Object?> get props => [name, phone];
}

/// The user confirmed deleting this customer.
final class CustomerDeleteRequested extends CustomerDetailsEvent {
  const CustomerDeleteRequested();
}

/// The customer paid part or all of their debt.
final class CustomerPaymentRequested extends CustomerDetailsEvent {
  const CustomerPaymentRequested({
    required this.amount,
    required this.currency,
  });

  final String amount;
  final String currency;

  @override
  List<Object?> get props => [amount, currency];
}
