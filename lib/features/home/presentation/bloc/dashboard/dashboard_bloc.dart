import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/app_manager/safe_emit.dart';
import 'package:daftare/core/network/logger/log.dart';
import 'package:daftare/features/home/domain/repositories/home_repository.dart';
import 'package:daftare/features/home/home_enums.dart';
import 'package:daftare/features/home/presentation/bloc/dashboard/dashboard_event.dart';
import 'package:daftare/features/home/presentation/bloc/dashboard/dashboard_state.dart';

/// Owns today's totals, recent movements, and the rate on the home screen.
class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  DashboardBloc({
    required HomeRepository homeRepository,
  })  : _homeRepository = homeRepository,
        super(const DashboardState()) {
    on<DashboardRequested>(_onRequested);
    on<DashboardRefreshed>(_onRefreshed);
    on<DashboardRetryRequested>(_onRetryRequested);
  }

  final HomeRepository _homeRepository;

  Future<void> _onRequested(
    DashboardRequested event,
    Emitter<DashboardState> emit,
  ) async {
    if (state.isLoading || state.hasLoaded) return;
    await _load(emit);
  }

  Future<void> _onRefreshed(
    DashboardRefreshed event,
    Emitter<DashboardState> emit,
  ) async {
    if (state.isLoading || state.isRefreshing) return;
    await _load(emit, refreshing: state.hasLoaded);
  }

  Future<void> _onRetryRequested(
    DashboardRetryRequested event,
    Emitter<DashboardState> emit,
  ) async {
    if (state.isLoading) return;
    await _load(emit);
  }

  Future<void> _load(
    Emitter<DashboardState> emit, {
    bool refreshing = false,
  }) async {
    safeEmit(
      emit,
      state.copyWith(
        isLoading: !refreshing,
        isRefreshing: refreshing,
        clearSuccess: true,
        clearError: true,
      ),
    );

    final result = await _homeRepository.getDashboard();

    result.fold(
      (failure) {
        Logger.logError(failure, 'DashboardBloc.load');
        safeEmit(
          emit,
          state.copyWith(
            isLoading: false,
            isRefreshing: false,
            errorMessage: failure.message,
          ),
        );
      },
      (dashboard) {
        safeEmit(
          emit,
          state.copyWith(
            dashboard: dashboard,
            hasLoaded: true,
            isLoading: false,
            isRefreshing: false,
            success: DashboardSuccess.loaded,
          ),
        );
      },
    );
  }
}
