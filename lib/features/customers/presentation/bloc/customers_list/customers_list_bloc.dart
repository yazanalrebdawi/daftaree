import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/app_manager/safe_emit.dart';
import 'package:daftare/core/network/logger/log.dart';
import 'package:daftare/features/customers/customers_enums.dart';
import 'package:daftare/features/customers/domain/repositories/customers_repository.dart';
import 'package:daftare/features/customers/params/customer_write_params.dart';
import 'package:daftare/features/customers/params/customers_list_params.dart';
import 'package:daftare/features/customers/presentation/bloc/customers_list/customers_list_event.dart';
import 'package:daftare/features/customers/presentation/bloc/customers_list/customers_list_state.dart';

const _customersPageSize = 20;

/// Owns the API-backed customers list: owing filter and paging.
class CustomersListBloc extends Bloc<CustomersListEvent, CustomersListState> {
  CustomersListBloc({
    required CustomersRepository customersRepository,
  })  : _customersRepository = customersRepository,
        super(const CustomersListState()) {
    on<CustomersRequested>(_onRequested);
    on<CustomersRefreshed>(_onRefreshed);
    on<CustomersRetryRequested>(_onRetryRequested);
    on<CustomersOwingFilterChanged>(_onOwingFilterChanged);
    on<CustomersLoadMoreRequested>(_onLoadMoreRequested);
    on<CustomerCreateRequested>(_onCreateRequested);
  }

  final CustomersRepository _customersRepository;

  Future<void> _onRequested(
    CustomersRequested event,
    Emitter<CustomersListState> emit,
  ) async {
    if (state.isLoading || state.hasLoaded) return;
    await _loadFirstPage(emit);
  }

  Future<void> _onRefreshed(
    CustomersRefreshed event,
    Emitter<CustomersListState> emit,
  ) async {
    if (state.isLoading || state.isRefreshing) return;
    await _loadFirstPage(emit, refreshing: state.hasLoaded);
  }

  Future<void> _onRetryRequested(
    CustomersRetryRequested event,
    Emitter<CustomersListState> emit,
  ) async {
    if (state.isLoading) return;
    await _loadFirstPage(emit);
  }

  Future<void> _onOwingFilterChanged(
    CustomersOwingFilterChanged event,
    Emitter<CustomersListState> emit,
  ) async {
    if (event.owingOnly == state.owingOnly) return;

    safeEmit(
      emit,
      state.copyWith(
        owingOnly: event.owingOnly,
        clearSuccess: true,
        clearError: true,
      ),
    );
    await _loadFirstPage(emit);
  }

  Future<void> _onLoadMoreRequested(
    CustomersLoadMoreRequested event,
    Emitter<CustomersListState> emit,
  ) async {
    if (state.isLoading ||
        state.isLoadingMore ||
        state.isRefreshing ||
        !state.hasLoaded ||
        !state.hasMore) {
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

    final result = await _customersRepository.getCustomers(
      _listParams(page: state.currentPage + 1),
    );

    result.fold(
      (failure) {
        Logger.logError(failure, 'CustomersListBloc.loadMore');
        safeEmit(
          emit,
          state.copyWith(
            isLoadingMore: false,
            errorMessage: failure.message,
          ),
        );
      },
      (page) {
        final customers = [...state.customers, ...page.data];
        safeEmit(
          emit,
          state.copyWith(
            customers: customers,
            summary: page.summary,
            currentPage: page.currentPage,
            lastPage: page.data.isEmpty ? state.currentPage : page.lastPage,
            total: page.total,
            isLoadingMore: false,
          ),
        );
      },
    );
  }

  Future<void> _onCreateRequested(
    CustomerCreateRequested event,
    Emitter<CustomersListState> emit,
  ) async {
    if (state.isCreating) return;

    safeEmit(
      emit,
      state.copyWith(
        isCreating: true,
        clearSuccess: true,
        clearError: true,
      ),
    );

    final phone = event.phone?.trim();
    final result = await _customersRepository.createCustomer(
      CustomerWriteParams(
        name: event.name.trim(),
        phone: (phone == null || phone.isEmpty) ? null : phone,
      ),
    );

    await result.fold(
      (failure) async {
        Logger.logError(failure, 'CustomersListBloc.create');
        safeEmit(
          emit,
          state.copyWith(
            isCreating: false,
            errorMessage: failure.message,
          ),
        );
      },
      (_) async {
        safeEmit(
          emit,
          state.copyWith(
            isCreating: false,
            success: CustomersListSuccess.created,
          ),
        );
        await _loadFirstPage(emit, keepSuccess: true);
      },
    );
  }

  Future<void> _loadFirstPage(
    Emitter<CustomersListState> emit, {
    bool refreshing = false,
    bool keepSuccess = false,
  }) async {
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

    final result = await _customersRepository.getCustomers(_listParams(page: 1));

    result.fold(
      (failure) {
        Logger.logError(failure, 'CustomersListBloc.load');
        safeEmit(
          emit,
          state.copyWith(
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
            customers: page.data,
            summary: page.summary,
            currentPage: page.currentPage,
            lastPage: page.lastPage,
            total: page.total,
            hasLoaded: true,
            isLoading: false,
            isRefreshing: false,
          ),
        );
      },
    );
  }

  CustomersListParams _listParams({required int page}) {
    return CustomersListParams(
      offset: (page - 1) * _customersPageSize,
      pageSize: _customersPageSize,
      owing: state.owingOnly ? true : null,
    );
  }
}
