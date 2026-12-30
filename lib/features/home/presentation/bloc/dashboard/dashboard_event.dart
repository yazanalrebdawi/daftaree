import 'package:equatable/equatable.dart';

sealed class DashboardEvent extends Equatable {
  const DashboardEvent();

  @override
  List<Object?> get props => [];
}

/// Load the home dashboard when it has not been fetched yet.
final class DashboardRequested extends DashboardEvent {
  const DashboardRequested();
}

/// Reload today's totals and recent movements.
final class DashboardRefreshed extends DashboardEvent {
  const DashboardRefreshed();
}

/// Retry after a failed first load.
final class DashboardRetryRequested extends DashboardEvent {
  const DashboardRetryRequested();
}
