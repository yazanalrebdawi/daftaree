import 'package:equatable/equatable.dart';

sealed class CustomersListEvent extends Equatable {
  const CustomersListEvent();

  @override
  List<Object?> get props => [];
}

/// Load the first page when the list has not been fetched yet.
final class CustomersRequested extends CustomersListEvent {
  const CustomersRequested();
}

/// Reload the first page with the current filter.
final class CustomersRefreshed extends CustomersListEvent {
  const CustomersRefreshed();
}

/// Retry after a failed first load.
final class CustomersRetryRequested extends CustomersListEvent {
  const CustomersRetryRequested();
}

/// Show every customer, or only those who still owe money.
final class CustomersOwingFilterChanged extends CustomersListEvent {
  const CustomersOwingFilterChanged(this.owingOnly);

  final bool owingOnly;

  @override
  List<Object?> get props => [owingOnly];
}

/// Load the next page of the current filter.
final class CustomersLoadMoreRequested extends CustomersListEvent {
  const CustomersLoadMoreRequested();
}

/// The user saved a new customer.
final class CustomerCreateRequested extends CustomersListEvent {
  const CustomerCreateRequested({required this.name, this.phone});

  final String name;
  final String? phone;

  @override
  List<Object?> get props => [name, phone];
}
