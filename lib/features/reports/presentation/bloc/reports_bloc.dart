import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/app_manager/safe_emit.dart';
import 'package:daftare/core/network/logger/log.dart';
import 'package:daftare/features/reports/domain/repositories/reports_repository.dart';
import 'package:daftare/features/reports/helpers/report_formatters.dart';
import 'package:daftare/features/reports/helpers/report_period.dart';
import 'package:daftare/features/reports/params/report_summary_params.dart';
import 'package:daftare/features/reports/presentation/bloc/reports_event.dart';
import 'package:daftare/features/reports/presentation/bloc/reports_state.dart';

/// Owns the API-backed weekly and monthly report.
class ReportsBloc extends Bloc<ReportsEvent, ReportsState> {
  ReportsBloc({
    required ReportsRepository reportsRepository,
  })  : _reportsRepository = reportsRepository,
        super(ReportsState()) {
    on<ReportsRequested>(_onRequested);
    on<ReportsRefreshed>(_onRefreshed);
    on<ReportsRetryRequested>(_onRetryRequested);
    on<ReportsPeriodChanged>(_onPeriodChanged);
    on<ReportsDateShifted>(_onDateShifted);
    on<ReportsDateChanged>(_onDateChanged);
  }

  final ReportsRepository _reportsRepository;

  Future<void> _onRequested(
    ReportsRequested event,
    Emitter<ReportsState> emit,
  ) async {
    if (state.isLoading || state.hasLoaded) return;
    await _load(emit);
  }

  Future<void> _onRefreshed(
    ReportsRefreshed event,
    Emitter<ReportsState> emit,
  ) async {
    if (state.isLoading || state.isRefreshing) return;
    await _load(emit, refreshing: state.hasLoaded);
  }

  Future<void> _onRetryRequested(
    ReportsRetryRequested event,
    Emitter<ReportsState> emit,
  ) async {
    if (state.isLoading) return;
    await _load(emit);
  }

  Future<void> _onPeriodChanged(
    ReportsPeriodChanged event,
    Emitter<ReportsState> emit,
  ) async {
    if (event.period == state.period) return;
    safeEmit(
      emit,
      state.copyWith(
        period: event.period,
        clearSummary: true,
        hasLoaded: false,
        clearError: true,
      ),
    );
    await _load(emit);
  }

  Future<void> _onDateShifted(
    ReportsDateShifted event,
    Emitter<ReportsState> emit,
  ) async {
    final next = state.period == ReportPeriod.monthly
        ? DateTime(state.anchor.year, state.anchor.month + event.direction)
        : state.anchor.add(Duration(days: 7 * event.direction));
    await _changeDate(next, emit);
  }

  Future<void> _onDateChanged(
    ReportsDateChanged event,
    Emitter<ReportsState> emit,
  ) async {
    await _changeDate(event.date, emit);
  }

  Future<void> _changeDate(
    DateTime date,
    Emitter<ReportsState> emit,
  ) async {
    final next = reportDateOnly(date);
    if (next == state.anchor) return;
    safeEmit(
      emit,
      state.copyWith(
        anchor: next,
        clearSummary: true,
        hasLoaded: false,
        clearError: true,
      ),
    );
    await _load(emit);
  }

  Future<void> _load(
    Emitter<ReportsState> emit, {
    bool refreshing = false,
  }) async {
    safeEmit(
      emit,
      state.copyWith(
        isLoading: !refreshing,
        isRefreshing: refreshing,
        clearError: true,
      ),
    );

    final result = await _reportsRepository.getSummary(
      ReportSummaryParams(
        period: reportPeriodCode(state.period),
        date: reportDateQuery(state.anchor),
      ),
    );

    result.fold(
      (failure) {
        Logger.logError(failure, 'ReportsBloc.load');
        safeEmit(
          emit,
          state.copyWith(
            isLoading: false,
            isRefreshing: false,
            errorMessage: failure.message,
          ),
        );
      },
      (summary) {
        safeEmit(
          emit,
          state.copyWith(
            summary: summary,
            hasLoaded: true,
            isLoading: false,
            isRefreshing: false,
          ),
        );
      },
    );
  }
}
