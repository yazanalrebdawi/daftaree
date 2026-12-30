import 'package:equatable/equatable.dart';

sealed class CustomerSearchEvent extends Equatable {
  const CustomerSearchEvent();

  @override
  List<Object?> get props => [];
}

/// The user typed in the search field. The request is debounced.
final class CustomerSearchQueryChanged extends CustomerSearchEvent {
  const CustomerSearchQueryChanged(this.search);

  final String search;

  @override
  List<Object?> get props => [search];
}

/// Debounced search is ready to fetch.
final class CustomerSearchSubmitted extends CustomerSearchEvent {
  const CustomerSearchSubmitted();
}

/// Retry after a failed search.
final class CustomerSearchRetryRequested extends CustomerSearchEvent {
  const CustomerSearchRetryRequested();
}

/// Reload the current query after returning from a customer.
final class CustomerSearchRefreshed extends CustomerSearchEvent {
  const CustomerSearchRefreshed();
}

/// Load the next page of the current query.
final class CustomerSearchLoadMoreRequested extends CustomerSearchEvent {
  const CustomerSearchLoadMoreRequested();
}
