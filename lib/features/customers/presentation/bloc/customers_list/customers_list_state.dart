import 'package:equatable/equatable.dart';
import 'package:daftare/features/customers/customers_enums.dart';
import 'package:daftare/features/customers/data/models/customer_model.dart';
import 'package:daftare/features/customers/data/models/customers_summary_model.dart';

class CustomersListState extends Equatable {
  const CustomersListState({
    this.customers = const [],
    this.summary,
    this.owingOnly = false,
    this.currentPage = 1,
    this.lastPage = 1,
    this.total = 0,
    this.hasLoaded = false,
    this.isLoading = false,
    this.isLoadingMore = false,
    this.isRefreshing = false,
    this.isCreating = false,
    this.success,
    this.errorMessage,
  });

  final List<CustomerModel> customers;
  final CustomersSummaryModel? summary;
  final bool owingOnly;
  final int currentPage;
  final int lastPage;
  final int total;
  final bool hasLoaded;
  final bool isLoading;
  final bool isLoadingMore;
  final bool isRefreshing;
  final bool isCreating;
  final CustomersListSuccess? success;
  final String? errorMessage;

  bool get hasMore =>
      currentPage < lastPage || (total > 0 && customers.length < total);

  CustomersListState copyWith({
    List<CustomerModel>? customers,
    CustomersSummaryModel? summary,
    bool? owingOnly,
    int? currentPage,
    int? lastPage,
    int? total,
    bool? hasLoaded,
    bool? isLoading,
    bool? isLoadingMore,
    bool? isRefreshing,
    bool? isCreating,
    CustomersListSuccess? success,
    bool clearSuccess = false,
    String? errorMessage,
    bool clearError = false,
  }) {
    return CustomersListState(
      customers: customers ?? this.customers,
      summary: summary ?? this.summary,
      owingOnly: owingOnly ?? this.owingOnly,
      currentPage: currentPage ?? this.currentPage,
      lastPage: lastPage ?? this.lastPage,
      total: total ?? this.total,
      hasLoaded: hasLoaded ?? this.hasLoaded,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      isCreating: isCreating ?? this.isCreating,
      success: clearSuccess ? null : (success ?? this.success),
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [
        customers,
        summary,
        owingOnly,
        currentPage,
        lastPage,
        total,
        hasLoaded,
        isLoading,
        isLoadingMore,
        isRefreshing,
        isCreating,
        success,
        errorMessage,
      ];
}
