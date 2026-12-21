import 'package:equatable/equatable.dart';
import 'package:daftare/features/home/domain/entities/exchange_rate_record.dart';

/// The shop's current rate, past rates, and the value typed in the sheet.
class ExchangeRateState extends Equatable {
  const ExchangeRateState({
    this.history = const [],
    this.draft = '',
    this.errorMessage,
    this.saved = false,
  });

  /// Newest first. Past rates stay as they were when saved.
  final List<ExchangeRateRecord> history;

  /// Syrian pounds for one US dollar, after a successful save.
  int? get sypPerUsd => history.isEmpty ? null : history.first.sypPerUsd;

  bool get hasSavedRate => history.isNotEmpty;

  /// Text in the sheet field.
  final String draft;

  final String? errorMessage;

  /// True after the latest successful save, so the sheet can close.
  final bool saved;

  ExchangeRateState copyWith({
    List<ExchangeRateRecord>? history,
    String? draft,
    String? errorMessage,
    bool clearError = false,
    bool? saved,
  }) {
    return ExchangeRateState(
      history: history ?? this.history,
      draft: draft ?? this.draft,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
      saved: saved ?? this.saved,
    );
  }

  @override
  List<Object?> get props => [history, draft, errorMessage, saved];
}
