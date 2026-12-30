import 'package:equatable/equatable.dart';
import 'package:daftare/features/reports/data/models/report_summary_model.dart';
import 'package:daftare/features/reports/helpers/report_formatters.dart';
import 'package:daftare/features/reports/helpers/report_period.dart';

class ReportsState extends Equatable {
  ReportsState({
    this.period = ReportPeriod.monthly,
    DateTime? anchor,
    this.summary,
    this.hasLoaded = false,
    this.isLoading = false,
    this.isRefreshing = false,
    this.errorMessage,
  }) : anchor = reportDateOnly(anchor ?? DateTime.now());

  final ReportPeriod period;
  final DateTime anchor;
  final ReportSummaryModel? summary;
  final bool hasLoaded;
  final bool isLoading;
  final bool isRefreshing;
  final String? errorMessage;

  ReportsState copyWith({
    ReportPeriod? period,
    DateTime? anchor,
    ReportSummaryModel? summary,
    bool clearSummary = false,
    bool? hasLoaded,
    bool? isLoading,
    bool? isRefreshing,
    String? errorMessage,
    bool clearError = false,
  }) {
    return ReportsState(
      period: period ?? this.period,
      anchor: anchor ?? this.anchor,
      summary: clearSummary ? null : (summary ?? this.summary),
      hasLoaded: hasLoaded ?? this.hasLoaded,
      isLoading: isLoading ?? this.isLoading,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [
        period,
        anchor,
        summary,
        hasLoaded,
        isLoading,
        isRefreshing,
        errorMessage,
      ];
}
