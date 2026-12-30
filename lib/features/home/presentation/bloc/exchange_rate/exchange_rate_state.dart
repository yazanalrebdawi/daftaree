import 'package:equatable/equatable.dart';
import 'package:daftare/features/home/data/models/exchange_rate_model.dart';
import 'package:daftare/features/home/home_enums.dart';

/// The shop's current rate, past rates, and the value typed in the sheet.
class ExchangeRateState extends Equatable {
  const ExchangeRateState({
    this.current,
    this.history = const [],
    this.historyPage = 1,
    this.historyTotal = 0,
    this.draft = '',
    this.hasLoaded = false,
    this.isLoading = false,
    this.isLoadingHistory = false,
    this.isLoadingMore = false,
    this.isSaving = false,
    this.success,
    this.errorMessage,
  });

  final ExchangeRateModel? current;

  /// Newest first. Past rates stay as they were when saved.
  final List<ExchangeRateModel> history;
  final int historyPage;
  final int historyTotal;

  /// Syrian pounds for one US dollar, after a successful load or save.
  int? get sypPerUsd => current?.usdToSyp.round().toBigInt().toInt();

  bool get hasSavedRate => current != null;

  bool get hasMoreHistory => history.length < historyTotal;

  /// Text in the sheet field.
  final String draft;

  final bool hasLoaded;
  final bool isLoading;
  final bool isLoadingHistory;
  final bool isLoadingMore;
  final bool isSaving;
  final ExchangeRateSuccess? success;
  final String? errorMessage;

  /// True after the latest successful save, so the sheet can close.
  bool get saved =>
      success == ExchangeRateSuccess.saved ||
      success == ExchangeRateSuccess.corrected;

  ExchangeRateState copyWith({
    ExchangeRateModel? current,
    bool clearCurrent = false,
    List<ExchangeRateModel>? history,
    int? historyPage,
    int? historyTotal,
    String? draft,
    bool? hasLoaded,
    bool? isLoading,
    bool? isLoadingHistory,
    bool? isLoadingMore,
    bool? isSaving,
    ExchangeRateSuccess? success,
    bool clearSuccess = false,
    String? errorMessage,
    bool clearError = false,
  }) {
    return ExchangeRateState(
      current: clearCurrent ? null : (current ?? this.current),
      history: history ?? this.history,
      historyPage: historyPage ?? this.historyPage,
      historyTotal: historyTotal ?? this.historyTotal,
      draft: draft ?? this.draft,
      hasLoaded: hasLoaded ?? this.hasLoaded,
      isLoading: isLoading ?? this.isLoading,
      isLoadingHistory: isLoadingHistory ?? this.isLoadingHistory,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      isSaving: isSaving ?? this.isSaving,
      success: clearSuccess ? null : (success ?? this.success),
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [
        current,
        history,
        historyPage,
        historyTotal,
        draft,
        hasLoaded,
        isLoading,
        isLoadingHistory,
        isLoadingMore,
        isSaving,
        success,
        errorMessage,
      ];
}
