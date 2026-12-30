import 'package:decimal/decimal.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/app_manager/safe_emit.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/network/logger/log.dart';
import 'package:daftare/features/home/domain/repositories/home_repository.dart';
import 'package:daftare/features/home/home_enums.dart';
import 'package:daftare/features/home/params/exchange_rate_history_params.dart';
import 'package:daftare/features/home/params/exchange_rate_params.dart';
import 'package:daftare/features/home/presentation/bloc/exchange_rate/exchange_rate_event.dart';
import 'package:daftare/features/home/presentation/bloc/exchange_rate/exchange_rate_state.dart';

const _exchangeRatePageSize = 20;

/// Owns the exchange rate shown on home and edited in the rate sheet.
class ExchangeRateBloc extends Bloc<ExchangeRateEvent, ExchangeRateState> {
  ExchangeRateBloc({
    required HomeRepository homeRepository,
  })  : _homeRepository = homeRepository,
        super(const ExchangeRateState()) {
    on<ExchangeRateRequested>(_onRequested);
    on<ExchangeRateRefreshed>(_onRefreshed);
    on<ExchangeRateHistoryRequested>(_onHistoryRequested);
    on<ExchangeRateHistoryLoadMoreRequested>(_onHistoryLoadMoreRequested);
    on<ExchangeRateEditStarted>(_onEditStarted);
    on<ExchangeRateDraftChanged>(_onDraftChanged);
    on<ExchangeRateSaveRequested>(_onSaveRequested);
    on<ExchangeRateLastCorrectionRequested>(_onLastCorrectionRequested);
  }

  final HomeRepository _homeRepository;

  Future<void> _onRequested(
    ExchangeRateRequested event,
    Emitter<ExchangeRateState> emit,
  ) async {
    if (state.isLoading || state.hasLoaded) return;
    await _loadCurrent(emit);
  }

  Future<void> _onRefreshed(
    ExchangeRateRefreshed event,
    Emitter<ExchangeRateState> emit,
  ) async {
    if (state.isLoading) return;
    await _loadCurrent(emit);
  }

  Future<void> _onHistoryRequested(
    ExchangeRateHistoryRequested event,
    Emitter<ExchangeRateState> emit,
  ) async {
    if (state.isLoadingHistory) return;
    await _loadHistory(emit, page: 1);
  }

  Future<void> _onHistoryLoadMoreRequested(
    ExchangeRateHistoryLoadMoreRequested event,
    Emitter<ExchangeRateState> emit,
  ) async {
    if (state.isLoadingHistory ||
        state.isLoadingMore ||
        !state.hasMoreHistory) {
      return;
    }
    await _loadHistory(emit, page: state.historyPage + 1, loadMore: true);
  }

  void _onEditStarted(
    ExchangeRateEditStarted event,
    Emitter<ExchangeRateState> emit,
  ) {
    emit(
      state.copyWith(
        draft: state.current?.usdToSyp.toString() ?? '',
        clearError: true,
        clearSuccess: true,
      ),
    );
  }

  void _onDraftChanged(
    ExchangeRateDraftChanged event,
    Emitter<ExchangeRateState> emit,
  ) {
    emit(
      state.copyWith(draft: event.draft, clearError: true, clearSuccess: true),
    );
  }

  Future<void> _onSaveRequested(
    ExchangeRateSaveRequested event,
    Emitter<ExchangeRateState> emit,
  ) async {
    final rate = _validatedRate(emit);
    if (rate == null || state.isSaving) return;

    safeEmit(
      emit,
      state.copyWith(isSaving: true, clearSuccess: true, clearError: true),
    );

    final result = await _homeRepository.addExchangeRate(
      ExchangeRateParams(usdToSyp: rate),
    );

    result.fold(
      (failure) {
        Logger.logError(failure, 'ExchangeRateBloc.save');
        safeEmit(
          emit,
          state.copyWith(isSaving: false, errorMessage: failure.message),
        );
      },
      (response) {
        safeEmit(
          emit,
          state.copyWith(
            current: response.exchangeRate,
            isSaving: false,
            success: ExchangeRateSuccess.saved,
          ),
        );
      },
    );
  }

  Future<void> _onLastCorrectionRequested(
    ExchangeRateLastCorrectionRequested event,
    Emitter<ExchangeRateState> emit,
  ) async {
    final current = state.current;
    final rate = _validatedRate(emit);
    if (current == null || rate == null || state.isSaving) return;

    safeEmit(
      emit,
      state.copyWith(isSaving: true, clearSuccess: true, clearError: true),
    );

    final result = await _homeRepository.updateExchangeRate(
      current.id,
      ExchangeRateParams(usdToSyp: rate),
    );

    result.fold(
      (failure) {
        Logger.logError(failure, 'ExchangeRateBloc.correct');
        safeEmit(
          emit,
          state.copyWith(isSaving: false, errorMessage: failure.message),
        );
      },
      (response) {
        safeEmit(
          emit,
          state.copyWith(
            current: response.exchangeRate,
            isSaving: false,
            success: ExchangeRateSuccess.corrected,
          ),
        );
      },
    );
  }

  Future<void> _loadCurrent(Emitter<ExchangeRateState> emit) async {
    safeEmit(
      emit,
      state.copyWith(
        isLoading: true,
        clearSuccess: true,
        clearError: true,
      ),
    );

    final result = await _homeRepository.getCurrentExchangeRate();

    result.fold(
      (failure) {
        Logger.logError(failure, 'ExchangeRateBloc.load');
        safeEmit(
          emit,
          state.copyWith(
            isLoading: false,
            errorMessage: failure.message,
          ),
        );
      },
      (response) {
        safeEmit(
          emit,
          state.copyWith(
            current: response.exchangeRate,
            clearCurrent: response.exchangeRate == null,
            hasLoaded: true,
            isLoading: false,
          ),
        );
      },
    );
  }

  Future<void> _loadHistory(
    Emitter<ExchangeRateState> emit, {
    required int page,
    bool loadMore = false,
  }) async {
    safeEmit(
      emit,
      state.copyWith(
        isLoadingHistory: !loadMore,
        isLoadingMore: loadMore,
        clearError: true,
      ),
    );

    final result = await _homeRepository.getExchangeRateHistory(
      ExchangeRateHistoryParams(
        offset: (page - 1) * _exchangeRatePageSize,
        pageSize: _exchangeRatePageSize,
      ),
    );

    result.fold(
      (failure) {
        Logger.logError(failure, 'ExchangeRateBloc.history');
        safeEmit(
          emit,
          state.copyWith(
            isLoadingHistory: false,
            isLoadingMore: false,
            errorMessage: failure.message,
          ),
        );
      },
      (pageResult) {
        final history = loadMore
            ? [...state.history, ...pageResult.items]
            : pageResult.items;
        safeEmit(
          emit,
          state.copyWith(
            history: history,
            historyPage: page,
            historyTotal: pageResult.items.isEmpty && loadMore
                ? history.length
                : pageResult.meta.totalCount,
            isLoadingHistory: false,
            isLoadingMore: false,
          ),
        );
      },
    );
  }

  String? _validatedRate(Emitter<ExchangeRateState> emit) {
    final raw = state.draft.trim().replaceAll(',', '.');
    final parsed = Decimal.tryParse(raw);
    if (parsed == null || parsed <= Decimal.zero) {
      emit(
        state.copyWith(
          errorMessage: AppStrings.exchangeRateInvalid,
          clearSuccess: true,
        ),
      );
      return null;
    }
    return raw;
  }
}
