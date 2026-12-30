import 'package:equatable/equatable.dart';
import 'package:daftare/features/home/data/models/dashboard_model.dart';
import 'package:daftare/features/home/data/models/dashboard_today_model.dart';
import 'package:daftare/features/home/home_enums.dart';
import 'package:decimal/decimal.dart';

class DashboardState extends Equatable {
  const DashboardState({
    this.dashboard,
    this.hasLoaded = false,
    this.isLoading = false,
    this.isRefreshing = false,
    this.success,
    this.errorMessage,
  });

  final DashboardModel? dashboard;
  final bool hasLoaded;
  final bool isLoading;
  final bool isRefreshing;
  final DashboardSuccess? success;
  final String? errorMessage;

  DashboardTodayModel get today =>
      dashboard?.today ??
      DashboardTodayModel(
        incomeUsd: Decimal.zero,
        expenseUsd: Decimal.zero,
        netProfitUsd: Decimal.zero,
      );

  DashboardState copyWith({
    DashboardModel? dashboard,
    bool? hasLoaded,
    bool? isLoading,
    bool? isRefreshing,
    DashboardSuccess? success,
    bool clearSuccess = false,
    String? errorMessage,
    bool clearError = false,
  }) {
    return DashboardState(
      dashboard: dashboard ?? this.dashboard,
      hasLoaded: hasLoaded ?? this.hasLoaded,
      isLoading: isLoading ?? this.isLoading,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      success: clearSuccess ? null : (success ?? this.success),
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [
        dashboard,
        hasLoaded,
        isLoading,
        isRefreshing,
        success,
        errorMessage,
      ];
}
