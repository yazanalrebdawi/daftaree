import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/features/home/domain/entities/exchange_rate_record.dart';
import 'package:daftare/features/home/presentation/bloc/exchange_rate/exchange_rate_event.dart';
import 'package:daftare/features/home/presentation/bloc/exchange_rate/exchange_rate_state.dart';

/// Owns the exchange rate shown on home and edited in the rate sheet.
class ExchangeRateBloc extends Bloc<ExchangeRateEvent, ExchangeRateState> {
  ExchangeRateBloc() : super(const ExchangeRateState()) {
    on<ExchangeRateEditStarted>(_onEditStarted);
    on<ExchangeRateDraftChanged>(_onDraftChanged);
    on<ExchangeRateSaveRequested>(_onSaveRequested);
    on<ExchangeRateLastCorrectionRequested>(_onLastCorrectionRequested);
  }

  void _onEditStarted(
    ExchangeRateEditStarted event,
    Emitter<ExchangeRateState> emit,
  ) {
    emit(
      state.copyWith(
        draft: state.sypPerUsd?.toString() ?? '',
        clearError: true,
        saved: false,
      ),
    );
  }

  void _onDraftChanged(
    ExchangeRateDraftChanged event,
    Emitter<ExchangeRateState> emit,
  ) {
    emit(
      state.copyWith(draft: event.draft, clearError: true, saved: false),
    );
  }

  void _onSaveRequested(
    ExchangeRateSaveRequested event,
    Emitter<ExchangeRateState> emit,
  ) {
    final parsed = _validatedRate(emit);
    if (parsed == null) return;

    emit(
      state.copyWith(
        history: [
          ExchangeRateRecord(sypPerUsd: parsed, recordedAt: DateTime.now()),
          ...state.history,
        ],
        draft: parsed.toString(),
        clearError: true,
        saved: true,
      ),
    );
  }

  void _onLastCorrectionRequested(
    ExchangeRateLastCorrectionRequested event,
    Emitter<ExchangeRateState> emit,
  ) {
    final parsed = _validatedRate(emit);
    if (parsed == null) return;

    final corrected = ExchangeRateRecord(
      sypPerUsd: parsed,
      recordedAt: DateTime.now(),
    );
    final rest = state.history.isEmpty
        ? const <ExchangeRateRecord>[]
        : state.history.skip(1);
    emit(
      state.copyWith(
        history: [corrected, ...rest],
        draft: parsed.toString(),
        clearError: true,
        saved: true,
      ),
    );
  }

  int? _validatedRate(Emitter<ExchangeRateState> emit) {
    final parsed = int.tryParse(state.draft.trim());
    if (parsed == null || parsed <= 0) {
      emit(
        state.copyWith(
          errorMessage: AppStrings.exchangeRateInvalid,
          saved: false,
        ),
      );
      return null;
    }
    return parsed;
  }
}
