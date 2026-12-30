import 'package:equatable/equatable.dart';
import 'package:daftare/features/reports/helpers/report_period.dart';

sealed class ReportsEvent extends Equatable {
  const ReportsEvent();

  @override
  List<Object?> get props => [];
}

/// Load the current week or month when the report has not been fetched yet.
final class ReportsRequested extends ReportsEvent {
  const ReportsRequested();
}

/// Reload the report for the selected period and date.
final class ReportsRefreshed extends ReportsEvent {
  const ReportsRefreshed();
}

/// Retry after a failed first load.
final class ReportsRetryRequested extends ReportsEvent {
  const ReportsRetryRequested();
}

/// Switch between the weekly and monthly report.
final class ReportsPeriodChanged extends ReportsEvent {
  const ReportsPeriodChanged(this.period);

  final ReportPeriod period;

  @override
  List<Object?> get props => [period];
}

/// Move to the previous or next week or month.
final class ReportsDateShifted extends ReportsEvent {
  const ReportsDateShifted(this.direction);

  final int direction;

  @override
  List<Object?> get props => [direction];
}

/// Jump to the week or month that contains [date].
final class ReportsDateChanged extends ReportsEvent {
  const ReportsDateChanged(this.date);

  final DateTime date;

  @override
  List<Object?> get props => [date];
}
