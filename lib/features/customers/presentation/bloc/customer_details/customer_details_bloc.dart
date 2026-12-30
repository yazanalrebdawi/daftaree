import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/app_manager/safe_emit.dart';
import 'package:daftare/core/network/logger/log.dart';
import 'package:daftare/features/customers/customers_enums.dart';
import 'package:daftare/features/customers/domain/repositories/customers_repository.dart';
import 'package:daftare/features/customers/params/customer_write_params.dart';
import 'package:daftare/features/customers/presentation/bloc/customer_details/customer_details_event.dart';
import 'package:daftare/features/customers/presentation/bloc/customer_details/customer_details_state.dart';
import 'package:daftare/features/home/helpers/movement_choices.dart';
import 'package:daftare/features/transactions/domain/repositories/transactions_repository.dart';
import 'package:daftare/features/transactions/params/transaction_write_params.dart';
import 'package:daftare/features/transactions/params/transactions_list_params.dart';

const _statementPageSize = 20;

/// Owns one customer's record, statement, edit, delete, and payment.
class CustomerDetailsBloc
    extends Bloc<CustomerDetailsEvent, CustomerDetailsState> {
  CustomerDetailsBloc({
    required CustomersRepository customersRepository,
    required TransactionsRepository transactionsRepository,
  })  : _customersRepository = customersRepository,
        _transactionsRepository = transactionsRepository,
        super(const CustomerDetailsState()) {
    on<CustomerDetailsRequested>(_onRequested);
    on<CustomerDetailsRefreshed>(_onRefreshed);
    on<CustomerDetailsRetryRequested>(_onRetryRequested);
    on<CustomerStatementLoadMoreRequested>(_onStatementLoadMoreRequested);
    on<CustomerUpdateRequested>(_onUpdateRequested);
    on<CustomerDeleteRequested>(_onDeleteRequested);
    on<CustomerPaymentRequested>(_onPaymentRequested);
  }

  final CustomersRepository _customersRepository;
  final TransactionsRepository _transactionsRepository;

  Future<void> _onRequested(
    CustomerDetailsRequested event,
    Emitter<CustomerDetailsState> emit,
  ) async {
    if (state.isLoading) return;
    if (state.customerId == event.id && state.hasLoaded) return;

    safeEmit(
      emit,
      CustomerDetailsState(customerId: event.id),
    );
    await _loadDetails(emit);
  }

  Future<void> _onRefreshed(
    CustomerDetailsRefreshed event,
    Emitter<CustomerDetailsState> emit,
  ) async {
    if (state.customerId == null || state.isLoading || state.isRefreshing) {
      return;
    }
    await _loadDetails(emit, refreshing: state.hasLoaded);
  }

  Future<void> _onRetryRequested(
    CustomerDetailsRetryRequested event,
    Emitter<CustomerDetailsState> emit,
  ) async {
    if (state.customerId == null || state.isLoading) return;
    await _loadDetails(emit);
  }

  Future<void> _onStatementLoadMoreRequested(
    CustomerStatementLoadMoreRequested event,
    Emitter<CustomerDetailsState> emit,
  ) async {
    final customerId = state.customerId;
    if (customerId == null ||
        state.isLoading ||
        state.isLoadingMore ||
        state.isRefreshing ||
        !state.hasLoaded ||
        !state.hasMoreStatement) {
      return;
    }

    safeEmit(
      emit,
      state.copyWith(
        isLoadingMore: true,
        clearSuccess: true,
        clearError: true,
      ),
    );

    final result = await _transactionsRepository.getTransactions(
      TransactionsListParams(
        offset: state.statementPage * _statementPageSize,
        pageSize: _statementPageSize,
        customerId: customerId,
      ),
    );

    result.fold(
      (failure) {
        Logger.logError(failure, 'CustomerDetailsBloc.loadMoreStatement');
        safeEmit(
          emit,
          state.copyWith(
            isLoadingMore: false,
            errorMessage: failure.message,
          ),
        );
      },
      (page) {
        safeEmit(
          emit,
          state.copyWith(
            statement: [...state.statement, ...page.items],
            statementPage: state.statementPage + 1,
            statementTotal:
                page.items.isEmpty ? state.statement.length : page.meta.totalCount,
            isLoadingMore: false,
          ),
        );
      },
    );
  }

  Future<void> _onUpdateRequested(
    CustomerUpdateRequested event,
    Emitter<CustomerDetailsState> emit,
  ) async {
    final customerId = state.customerId;
    if (customerId == null || state.isBusy) return;

    safeEmit(
      emit,
      state.copyWith(
        isUpdating: true,
        clearSuccess: true,
        clearError: true,
      ),
    );

    final phone = event.phone?.trim();
    final result = await _customersRepository.updateCustomer(
      customerId,
      CustomerWriteParams(
        name: event.name.trim(),
        phone: (phone == null || phone.isEmpty) ? null : phone,
      ),
    );

    result.fold(
      (failure) {
        Logger.logError(failure, 'CustomerDetailsBloc.update');
        safeEmit(
          emit,
          state.copyWith(
            isUpdating: false,
            errorMessage: failure.message,
          ),
        );
      },
      (response) {
        safeEmit(
          emit,
          state.copyWith(
            customer: response.customer,
            isUpdating: false,
            success: CustomerDetailsSuccess.updated,
          ),
        );
      },
    );
  }

  Future<void> _onDeleteRequested(
    CustomerDeleteRequested event,
    Emitter<CustomerDetailsState> emit,
  ) async {
    final customerId = state.customerId;
    if (customerId == null || state.isBusy) return;

    safeEmit(
      emit,
      state.copyWith(
        isDeleting: true,
        clearSuccess: true,
        clearError: true,
      ),
    );

    final result = await _customersRepository.deleteCustomer(customerId);

    result.fold(
      (failure) {
        Logger.logError(failure, 'CustomerDetailsBloc.delete');
        safeEmit(
          emit,
          state.copyWith(
            isDeleting: false,
            errorMessage: failure.message,
          ),
        );
      },
      (_) {
        safeEmit(
          emit,
          state.copyWith(
            isDeleting: false,
            success: CustomerDetailsSuccess.deleted,
          ),
        );
      },
    );
  }

  Future<void> _onPaymentRequested(
    CustomerPaymentRequested event,
    Emitter<CustomerDetailsState> emit,
  ) async {
    final customerId = state.customerId;
    if (customerId == null || state.isBusy) return;

    safeEmit(
      emit,
      state.copyWith(
        isPaying: true,
        clearSuccess: true,
        clearError: true,
      ),
    );

    final result = await _transactionsRepository.createTransaction(
      TransactionWriteParams(
        type: movementTypeCode(MovementType.customerPayment),
        amount: event.amount,
        currency: event.currency,
        paymentMethod: paymentMethodCode(PaymentMethod.cash),
        customerId: customerId,
      ),
    );

    await result.fold(
      (failure) async {
        Logger.logError(failure, 'CustomerDetailsBloc.payment');
        safeEmit(
          emit,
          state.copyWith(
            isPaying: false,
            errorMessage: failure.message,
          ),
        );
      },
      (_) async {
        safeEmit(
          emit,
          state.copyWith(
            isPaying: false,
            success: CustomerDetailsSuccess.paymentRecorded,
          ),
        );
        await _loadDetails(emit, refreshing: true, keepSuccess: true);
      },
    );
  }

  Future<void> _loadDetails(
    Emitter<CustomerDetailsState> emit, {
    bool refreshing = false,
    bool keepSuccess = false,
  }) async {
    final customerId = state.customerId;
    if (customerId == null) return;

    safeEmit(
      emit,
      state.copyWith(
        isLoading: !refreshing,
        isRefreshing: refreshing,
        isLoadingMore: false,
        clearSuccess: !keepSuccess,
        clearError: true,
      ),
    );

    final customerResult = await _customersRepository.getCustomer(customerId);
    final statementResult = await _transactionsRepository.getTransactions(
      TransactionsListParams(
        pageSize: _statementPageSize,
        customerId: customerId,
      ),
    );

    final customerFailure = customerResult.fold((failure) => failure, (_) => null);
    if (customerFailure != null) {
      Logger.logError(customerFailure, 'CustomerDetailsBloc.load');
      safeEmit(
        emit,
        state.copyWith(
          isLoading: false,
          isRefreshing: false,
          errorMessage: customerFailure.message,
        ),
      );
      return;
    }

    final customer = customerResult.fold((_) => null, (response) => response.customer);

    statementResult.fold(
      (failure) {
        Logger.logError(failure, 'CustomerDetailsBloc.loadStatement');
        safeEmit(
          emit,
          state.copyWith(
            customer: customer,
            hasLoaded: true,
            isLoading: false,
            isRefreshing: false,
            errorMessage: failure.message,
          ),
        );
      },
      (page) {
        safeEmit(
          emit,
          state.copyWith(
            customer: customer,
            statement: page.items,
            statementPage: 1,
            statementTotal: page.meta.totalCount,
            hasLoaded: true,
            isLoading: false,
            isRefreshing: false,
          ),
        );
      },
    );
  }
}
