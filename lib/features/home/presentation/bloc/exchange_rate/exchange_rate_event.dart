import 'package:equatable/equatable.dart';

sealed class ExchangeRateEvent extends Equatable {
  const ExchangeRateEvent();

  @override
  List<Object?> get props => [];
}

/// Load the current rate when it has not been fetched yet.
final class ExchangeRateRequested extends ExchangeRateEvent {
  const ExchangeRateRequested();
}

/// Reload the current rate after a save or a dashboard refresh.
final class ExchangeRateRefreshed extends ExchangeRateEvent {
  const ExchangeRateRefreshed();
}

/// Load the first page of past rates.
final class ExchangeRateHistoryRequested extends ExchangeRateEvent {
  const ExchangeRateHistoryRequested();
}

/// Load the next page of past rates.
final class ExchangeRateHistoryLoadMoreRequested extends ExchangeRateEvent {
  const ExchangeRateHistoryLoadMoreRequested();
}

/// The sheet opened, so the field should show the saved rate.
final class ExchangeRateEditStarted extends ExchangeRateEvent {
  const ExchangeRateEditStarted();

  @override
  List<Object?> get props => [];
}

/// The user changed the rate field.
final class ExchangeRateDraftChanged extends ExchangeRateEvent {
  const ExchangeRateDraftChanged(this.draft);

  final String draft;

  @override
  List<Object?> get props => [draft];
}

/// The user asked to store the typed rate as a new history entry.
final class ExchangeRateSaveRequested extends ExchangeRateEvent {
  const ExchangeRateSaveRequested();

  @override
  List<Object?> get props => [];
}

/// The user asked to replace the latest saved rate instead of adding one.
final class ExchangeRateLastCorrectionRequested extends ExchangeRateEvent {
  const ExchangeRateLastCorrectionRequested();

  @override
  List<Object?> get props => [];
}
