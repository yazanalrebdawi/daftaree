import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/app_manager/safe_emit.dart';
import 'package:daftare/core/network/logger/log.dart';
import 'package:daftare/features/invoices/data/models/invoice_model.dart';
import 'package:daftare/features/invoices/domain/repositories/invoices_repository.dart';
import 'package:daftare/features/invoices/helpers/invoice_view.dart';
import 'package:daftare/features/invoices/invoices_enums.dart';
import 'package:daftare/features/invoices/params/invoices_list_params.dart';
import 'package:daftare/features/invoices/presentation/bloc/invoices_event.dart';
import 'package:daftare/features/invoices/presentation/bloc/invoices_state.dart';
import 'package:daftare/features/invoices/presentation/widgets/list/invoice_filter_chips.dart';

const _invoicesPageSize = 20;

/// Owns the API-backed invoices list, details, create, cancel, and issue-from-sale.
class InvoicesBloc extends Bloc<InvoicesEvent, InvoicesState> {
  InvoicesBloc({
    required InvoicesRepository invoicesRepository,
  })  : _invoicesRepository = invoicesRepository,
        super(const InvoicesState()) {
    on<InvoicesRequested>(_onRequested);
    on<InvoicesRefreshed>(_onRefreshed);
    on<InvoicesRetryRequested>(_onRetryRequested);
    on<InvoicesFilterChanged>(_onFilterChanged);
    on<InvoicesLoadMoreRequested>(_onLoadMoreRequested);
    on<InvoiceCreateRequested>(_onCreateRequested);
    on<InvoiceDetailsRequested>(_onDetailsRequested);
    on<InvoiceCancelRequested>(_onCancelRequested);
    on<InvoiceIssueFromSaleRequested>(_onIssueFromSaleRequested);
  }

  final InvoicesRepository _invoicesRepository;

  Future<void> _onRequested(
    InvoicesRequested event,
    Emitter<InvoicesState> emit,
  ) async {
    if (state.isLoading || state.hasLoaded) return;
    await _loadFirstPage(emit);
  }

  Future<void> _onRefreshed(
    InvoicesRefreshed event,
    Emitter<InvoicesState> emit,
  ) async {
    if (state.isLoading || state.isRefreshing) return;
    await _loadFirstPage(emit, refreshing: state.hasLoaded);
  }

  Future<void> _onRetryRequested(
    InvoicesRetryRequested event,
    Emitter<InvoicesState> emit,
  ) async {
    if (state.isLoading) return;
    await _loadFirstPage(emit);
  }

  Future<void> _onFilterChanged(
    InvoicesFilterChanged event,
    Emitter<InvoicesState> emit,
  ) async {
    if (event.filter == state.filter) return;

    safeEmit(
      emit,
      state.copyWith(
        filter: event.filter,
        clearSuccess: true,
        clearError: true,
      ),
    );
    await _loadFirstPage(emit);
  }

  Future<void> _onLoadMoreRequested(
    InvoicesLoadMoreRequested event,
    Emitter<InvoicesState> emit,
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

    final result = await _invoicesRepository.getInvoices(
      _listParams(page: state.currentPage + 1),
    );

    result.fold(
      (failure) {
        Logger.logError(failure, 'InvoicesBloc.loadMore');
        safeEmit(
          emit,
          state.copyWith(
            isLoadingMore: false,
            errorMessage: failure.message,
          ),
        );
      },
      (page) {
        final invoices = [...state.invoices, ...page.data];
        safeEmit(
          emit,
          state.copyWith(
            invoices: invoices,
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
    InvoiceCreateRequested event,
    Emitter<InvoicesState> emit,
  ) async {
    if (state.isSubmitting) return;

    safeEmit(
      emit,
      state.copyWith(
        isCreating: true,
        clearSuccess: true,
        clearError: true,
        clearCreatedInvoiceId: true,
      ),
    );

    final result = await _invoicesRepository.createInvoice(event.params);

    await result.fold(
      (failure) async {
        Logger.logError(failure, 'InvoicesBloc.create');
        safeEmit(
          emit,
          state.copyWith(
            isCreating: false,
            errorMessage: failure.message,
          ),
        );
      },
      (details) async {
        safeEmit(
          emit,
          state.copyWith(
            isCreating: false,
            success: InvoicesSuccess.created,
            createdInvoiceId: details.invoice.id,
            selectedId: details.invoice.id,
            selectedInvoice: details.invoice,
            shop: details.shop,
          ),
        );
        await _loadFirstPage(emit, keepSuccess: true);
      },
    );
  }

  Future<void> _onDetailsRequested(
    InvoiceDetailsRequested event,
    Emitter<InvoicesState> emit,
  ) async {
    if (state.isLoadingDetails && state.selectedId == event.id) return;

    safeEmit(
      emit,
      state.copyWith(
        selectedId: event.id,
        isLoadingDetails: true,
        clearDetailsError: true,
        clearSuccess: true,
        clearError: true,
      ),
    );

    final result = await _invoicesRepository.getInvoice(event.id);

    result.fold(
      (failure) {
        Logger.logError(failure, 'InvoicesBloc.details');
        safeEmit(
          emit,
          state.copyWith(
            isLoadingDetails: false,
            detailsError: failure.message,
          ),
        );
      },
      (details) {
        safeEmit(
          emit,
          state.copyWith(
            selectedInvoice: details.invoice,
            shop: details.shop,
            invoices: _replace(state.invoices, details.invoice),
            isLoadingDetails: false,
          ),
        );
      },
    );
  }

  Future<void> _onCancelRequested(
    InvoiceCancelRequested event,
    Emitter<InvoicesState> emit,
  ) async {
    if (state.isCancelling) return;

    safeEmit(
      emit,
      state.copyWith(
        isCancelling: true,
        clearSuccess: true,
        clearError: true,
      ),
    );

    final result = await _invoicesRepository.cancelInvoice(event.id);

    await result.fold(
      (failure) async {
        Logger.logError(failure, 'InvoicesBloc.cancel');
        safeEmit(
          emit,
          state.copyWith(
            isCancelling: false,
            errorMessage: failure.message,
          ),
        );
      },
      (cancelled) async {
        safeEmit(
          emit,
          state.copyWith(
            isCancelling: false,
            success: InvoicesSuccess.cancelled,
            selectedInvoice: cancelled.invoice,
            shop: cancelled.shop,
            invoices: _replace(state.invoices, cancelled.invoice),
          ),
        );
        await _loadFirstPage(emit, keepSuccess: true);
      },
    );
  }

  Future<void> _onIssueFromSaleRequested(
    InvoiceIssueFromSaleRequested event,
    Emitter<InvoicesState> emit,
  ) async {
    if (state.isSubmitting) return;

    safeEmit(
      emit,
      state.copyWith(
        isIssuingFromSale: true,
        clearSuccess: true,
        clearError: true,
        clearCreatedInvoiceId: true,
      ),
    );

    final result = await _invoicesRepository.issueInvoiceFromSale(
      event.transactionId,
      event.params,
    );

    await result.fold(
      (failure) async {
        Logger.logError(failure, 'InvoicesBloc.issueFromSale');
        safeEmit(
          emit,
          state.copyWith(
            isIssuingFromSale: false,
            errorMessage: failure.message,
          ),
        );
      },
      (details) async {
        safeEmit(
          emit,
          state.copyWith(
            isIssuingFromSale: false,
            success: InvoicesSuccess.issuedFromSale,
            createdInvoiceId: details.invoice.id,
            selectedId: details.invoice.id,
            selectedInvoice: details.invoice,
            shop: details.shop,
          ),
        );
        await _loadFirstPage(emit, keepSuccess: true);
      },
    );
  }

  Future<void> _loadFirstPage(
    Emitter<InvoicesState> emit, {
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

    final result = await _invoicesRepository.getInvoices(_listParams(page: 1));

    result.fold(
      (failure) {
        Logger.logError(failure, 'InvoicesBloc.load');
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
            invoices: page.data,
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

  InvoicesListParams _listParams({required int page}) {
    return InvoicesListParams(
      offset: (page - 1) * _invoicesPageSize,
      pageSize: _invoicesPageSize,
      status: invoiceFilterStatus(state.filter),
    );
  }

  List<InvoiceModel> _replace(
    List<InvoiceModel> invoices,
    InvoiceModel invoice,
  ) {
    return [
      for (final item in invoices)
        if (item.id == invoice.id) invoice else item,
    ];
  }
}

String? invoiceFilterStatus(InvoiceListFilter filter) {
  return switch (filter) {
    InvoiceListFilter.all => null,
    InvoiceListFilter.paid => invoiceStatusPaid,
    InvoiceListFilter.unpaid => invoiceStatusUnpaid,
    InvoiceListFilter.voided => invoiceStatusCancelled,
  };
}
