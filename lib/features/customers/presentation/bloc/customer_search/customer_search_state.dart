import 'package:equatable/equatable.dart';
import 'package:daftare/features/customers/data/models/customer_model.dart';

class CustomerSearchState extends Equatable {
  const CustomerSearchState({
    this.customers = const [],
    this.search = '',
    this.currentPage = 1,
    this.lastPage = 1,
    this.total = 0,
    this.hasLoaded = false,
    this.isLoading = false,
    this.isLoadingMore = false,
    this.isRefreshing = false,
    this.errorMessage,
  });

  final List<CustomerModel> customers;
  final String search;
  final int currentPage;
  final int lastPage;
  final int total;
  final bool hasLoaded;
  final bool isLoading;
  final bool isLoadingMore;
  final bool isRefreshing;
  final String? errorMessage;

  bool get hasQuery => search.isNotEmpty;

  bool get hasMore =>
      currentPage < lastPage || (total > 0 && customers.length < total);

  CustomerSearchState copyWith({
    List<CustomerModel>? customers,
    String? search,
    int? currentPage,
    int? lastPage,
    int? total,
    bool? hasLoaded,
    bool? isLoading,
    bool? isLoadingMore,
    bool? isRefreshing,
    String? errorMessage,
    bool clearError = false,
  }) {
    return CustomerSearchState(
      customers: customers ?? this.customers,
      search: search ?? this.search,
      currentPage: currentPage ?? this.currentPage,
      lastPage: lastPage ?? this.lastPage,
      total: total ?? this.total,
      hasLoaded: hasLoaded ?? this.hasLoaded,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [
        customers,
        search,
        currentPage,
        lastPage,
        total,
        hasLoaded,
        isLoading,
        isLoadingMore,
        isRefreshing,
        errorMessage,
      ];
}
