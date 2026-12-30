import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/app_manager/safe_emit.dart';
import 'package:daftare/core/network/logger/log.dart';
import 'package:daftare/features/customers/domain/repositories/customers_repository.dart';
import 'package:daftare/features/customers/params/customers_search_params.dart';
import 'package:daftare/features/customers/presentation/bloc/customer_search/customer_search_event.dart';
import 'package:daftare/features/customers/presentation/bloc/customer_search/customer_search_state.dart';

const _customersSearchPageSize = 20;
const _customersSearchMaxLength = 100;
const _customersSearchDebounce = Duration(milliseconds: 400);

/// Owns customer name search. The screen stays empty until the user types.
class CustomerSearchBloc
    extends Bloc<CustomerSearchEvent, CustomerSearchState> {
  CustomerSearchBloc({
    required CustomersRepository customersRepository,
  })  : _customersRepository = customersRepository,
        super(const CustomerSearchState()) {
    on<CustomerSearchQueryChanged>(_onQueryChanged);
    on<CustomerSearchSubmitted>(_onSubmitted);
    on<CustomerSearchRetryRequested>(_onRetryRequested);
    on<CustomerSearchRefreshed>(_onRefreshed);
    on<CustomerSearchLoadMoreRequested>(_onLoadMoreRequested);
  }

  final CustomersRepository _customersRepository;
  Timer? _searchDebounce;

  void _onQueryChanged(
    CustomerSearchQueryChanged event,
    Emitter<CustomerSearchState> emit,
  ) {
    final search = _normalizedSearch(event.search);
    if (search == state.search) return;

    _searchDebounce?.cancel();

    if (search.isEmpty) {
      safeEmit(emit, const CustomerSearchState());
      return;
    }

    safeEmit(
      emit,
      CustomerSearchState(search: search, isLoading: true),
    );
    _searchDebounce = Timer(_customersSearchDebounce, () {
      if (!isClosed) add(const CustomerSearchSubmitted());
    });
  }

  Future<void> _onSubmitted(
    CustomerSearchSubmitted event,
    Emitter<CustomerSearchState> emit,
  ) async {
    if (!state.hasQuery) return;
    await _loadFirstPage(emit);
  }

  Future<void> _onRetryRequested(
    CustomerSearchRetryRequested event,
    Emitter<CustomerSearchState> emit,
  ) async {
    if (!state.hasQuery || state.isLoading) return;
    await _loadFirstPage(emit);
  }

  Future<void> _onRefreshed(
    CustomerSearchRefreshed event,
    Emitter<CustomerSearchState> emit,
  ) async {
    if (!state.hasQuery || state.isLoading || state.isRefreshing) return;
    await _loadFirstPage(emit, refreshing: state.hasLoaded);
  }

  Future<void> _onLoadMoreRequested(
    CustomerSearchLoadMoreRequested event,
    Emitter<CustomerSearchState> emit,
  ) async {
    if (state.isLoading ||
        state.isLoadingMore ||
        state.isRefreshing ||
        !state.hasLoaded ||
        !state.hasMore ||
        !state.hasQuery) {
      return;
    }

    final search = state.search;
    safeEmit(
      emit,
      state.copyWith(
        isLoadingMore: true,
        clearError: true,
      ),
    );

    final result = await _customersRepository.searchCustomers(
      _searchParams(search: search, page: state.currentPage + 1),
    );

    if (state.search != search) return;

    result.fold(
      (failure) {
        Logger.logError(failure, 'CustomerSearchBloc.loadMore');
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
            currentPage: page.currentPage,
            lastPage: page.data.isEmpty ? state.currentPage : page.lastPage,
            total: page.total,
            isLoadingMore: false,
          ),
        );
      },
    );
  }

  Future<void> _loadFirstPage(
    Emitter<CustomerSearchState> emit, {
    bool refreshing = false,
  }) async {
    final search = state.search;
    if (search.isEmpty) return;

    safeEmit(
      emit,
      state.copyWith(
        isLoading: !refreshing,
        isRefreshing: refreshing,
        isLoadingMore: false,
        clearError: true,
      ),
    );

    final result = await _customersRepository.searchCustomers(
      _searchParams(search: search, page: 1),
    );

    if (state.search != search) return;

    result.fold(
      (failure) {
        Logger.logError(failure, 'CustomerSearchBloc.load');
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

  CustomersSearchParams _searchParams({
    required String search,
    required int page,
  }) {
    return CustomersSearchParams(
      search: search,
      offset: (page - 1) * _customersSearchPageSize,
      pageSize: _customersSearchPageSize,
    );
  }

  String _normalizedSearch(String search) {
    final trimmed = search.trim();
    if (trimmed.length <= _customersSearchMaxLength) return trimmed;
    return trimmed.substring(0, _customersSearchMaxLength);
  }

  @override
  Future<void> close() {
    _searchDebounce?.cancel();
    return super.close();
  }
}
