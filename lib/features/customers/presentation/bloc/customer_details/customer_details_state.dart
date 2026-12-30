import 'package:equatable/equatable.dart';
import 'package:daftare/features/customers/customers_enums.dart';
import 'package:daftare/features/customers/data/models/customer_model.dart';
import 'package:daftare/features/transactions/data/models/transaction_model.dart';

class CustomerDetailsState extends Equatable {
  const CustomerDetailsState({
    this.customerId,
    this.customer,
    this.statement = const [],
    this.statementPage = 1,
    this.statementTotal = 0,
    this.hasLoaded = false,
    this.isLoading = false,
    this.isLoadingMore = false,
    this.isRefreshing = false,
    this.isUpdating = false,
    this.isDeleting = false,
    this.isPaying = false,
    this.success,
    this.errorMessage,
  });

  final int? customerId;
  final CustomerModel? customer;
  final List<TransactionModel> statement;
  final int statementPage;
  final int statementTotal;
  final bool hasLoaded;
  final bool isLoading;
  final bool isLoadingMore;
  final bool isRefreshing;
  final bool isUpdating;
  final bool isDeleting;
  final bool isPaying;
  final CustomerDetailsSuccess? success;
  final String? errorMessage;

  bool get hasMoreStatement => statement.length < statementTotal;

  bool get isBusy => isUpdating || isDeleting || isPaying;

  CustomerDetailsState copyWith({
    int? customerId,
    CustomerModel? customer,
    bool clearCustomer = false,
    List<TransactionModel>? statement,
    int? statementPage,
    int? statementTotal,
    bool? hasLoaded,
    bool? isLoading,
    bool? isLoadingMore,
    bool? isRefreshing,
    bool? isUpdating,
    bool? isDeleting,
    bool? isPaying,
    CustomerDetailsSuccess? success,
    bool clearSuccess = false,
    String? errorMessage,
    bool clearError = false,
  }) {
    return CustomerDetailsState(
      customerId: customerId ?? this.customerId,
      customer: clearCustomer ? null : (customer ?? this.customer),
      statement: statement ?? this.statement,
      statementPage: statementPage ?? this.statementPage,
      statementTotal: statementTotal ?? this.statementTotal,
      hasLoaded: hasLoaded ?? this.hasLoaded,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      isUpdating: isUpdating ?? this.isUpdating,
      isDeleting: isDeleting ?? this.isDeleting,
      isPaying: isPaying ?? this.isPaying,
      success: clearSuccess ? null : (success ?? this.success),
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [
        customerId,
        customer,
        statement,
        statementPage,
        statementTotal,
        hasLoaded,
        isLoading,
        isLoadingMore,
        isRefreshing,
        isUpdating,
        isDeleting,
        isPaying,
        success,
        errorMessage,
      ];
}
