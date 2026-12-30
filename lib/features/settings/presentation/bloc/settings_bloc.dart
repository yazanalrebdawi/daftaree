import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/app_manager/safe_emit.dart';
import 'package:daftare/core/network/logger/log.dart';
import 'package:daftare/features/auth/domain/repositories/auth_repository.dart';
import 'package:daftare/features/auth/params/change_password_params.dart';
import 'package:daftare/features/auth/params/delete_account_params.dart';
import 'package:daftare/features/settings/helpers/update_profile_changes.dart';
import 'package:daftare/features/settings/presentation/bloc/settings_event.dart';
import 'package:daftare/features/settings/presentation/bloc/settings_state.dart';
import 'package:daftare/features/settings/settings_enums.dart';

/// Owns the shop profile shown on settings and the home header.
class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  SettingsBloc({
    required AuthRepository authRepository,
  })  : _authRepository = authRepository,
        super(const SettingsState()) {
    on<SettingsRequested>(_onRequested);
    on<SettingsRetryRequested>(_onRetryRequested);
    on<SettingsSaveRequested>(_onSaveRequested);
    on<SettingsPasswordChangeRequested>(_onPasswordChangeRequested);
    on<SettingsLogoutRequested>(_onLogoutRequested);
    on<SettingsDeleteAccountRequested>(_onDeleteAccountRequested);
  }

  final AuthRepository _authRepository;

  Future<void> _onRequested(
    SettingsRequested event,
    Emitter<SettingsState> emit,
  ) async {
    if (state.isLoading || state.hasLoaded) return;
    await _loadProfile(emit);
  }

  Future<void> _onRetryRequested(
    SettingsRetryRequested event,
    Emitter<SettingsState> emit,
  ) async {
    if (state.isLoading) return;
    await _loadProfile(emit);
  }

  Future<void> _onSaveRequested(
    SettingsSaveRequested event,
    Emitter<SettingsState> emit,
  ) async {
    final profile = state.profile;
    if (profile == null || state.isBusy) return;

    final shopName = event.shopName.trim();
    if (shopName.isEmpty) return;

    final params = updateProfileChanges(
      saved: profile,
      shopName: shopName,
      ownerName: event.ownerName,
      currency: event.currency,
      dualCurrencyEnabled: event.dualCurrencyEnabled,
    );
    if (params == null) return;

    safeEmit(
      emit,
      state.copyWith(
        isSaving: true,
        clearSuccess: true,
        clearSuccessMessage: true,
        clearError: true,
      ),
    );

    final result = await _authRepository.updateMe(params);

    result.fold(
      (failure) {
        Logger.logError(failure, 'SettingsBloc.save');
        safeEmit(
          emit,
          state.copyWith(
            isSaving: false,
            errorMessage: failure.message,
          ),
        );
      },
      (response) {
        safeEmit(
          emit,
          state.copyWith(
            profile: response.user,
            isSaving: false,
            success: SettingsSuccess.saved,
          ),
        );
      },
    );
  }

  Future<void> _onPasswordChangeRequested(
    SettingsPasswordChangeRequested event,
    Emitter<SettingsState> emit,
  ) async {
    if (state.isBusy) return;

    safeEmit(
      emit,
      state.copyWith(
        isChangingPassword: true,
        clearSuccess: true,
        clearSuccessMessage: true,
        clearError: true,
      ),
    );

    final result = await _authRepository.changePassword(
      ChangePasswordParams(
        currentPassword: event.currentPassword,
        password: event.password,
        passwordConfirmation: event.passwordConfirmation,
      ),
    );

    result.fold(
      (failure) {
        Logger.logError(failure, 'SettingsBloc.changePassword');
        safeEmit(
          emit,
          state.copyWith(
            isChangingPassword: false,
            errorMessage: failure.message,
          ),
        );
      },
      (response) {
        safeEmit(
          emit,
          state.copyWith(
            isChangingPassword: false,
            success: SettingsSuccess.passwordChanged,
            successMessage: response.message,
          ),
        );
      },
    );
  }

  Future<void> _onLogoutRequested(
    SettingsLogoutRequested event,
    Emitter<SettingsState> emit,
  ) async {
    if (state.isBusy) return;

    safeEmit(
      emit,
      state.copyWith(
        isLoggingOut: true,
        clearSuccess: true,
        clearSuccessMessage: true,
        clearError: true,
      ),
    );

    final result = await _authRepository.logout();
    result.fold(
      (failure) => Logger.logError(failure, 'SettingsBloc.logout'),
      (_) {},
    );

    safeEmit(
      emit,
      state.copyWith(
        isLoggingOut: false,
        success: SettingsSuccess.loggedOut,
      ),
    );
  }

  Future<void> _onDeleteAccountRequested(
    SettingsDeleteAccountRequested event,
    Emitter<SettingsState> emit,
  ) async {
    if (state.isBusy) return;

    safeEmit(
      emit,
      state.copyWith(
        isDeleting: true,
        clearSuccess: true,
        clearSuccessMessage: true,
        clearError: true,
      ),
    );

    final result = await _authRepository.deleteAccount(
      DeleteAccountParams(password: event.password),
    );

    result.fold(
      (failure) {
        Logger.logError(failure, 'SettingsBloc.deleteAccount');
        safeEmit(
          emit,
          state.copyWith(
            isDeleting: false,
            errorMessage: failure.message,
          ),
        );
      },
      (_) {
        safeEmit(
          emit,
          state.copyWith(
            isDeleting: false,
            success: SettingsSuccess.accountDeleted,
          ),
        );
      },
    );
  }

  Future<void> _loadProfile(Emitter<SettingsState> emit) async {
    safeEmit(
      emit,
      state.copyWith(
        isLoading: true,
        clearSuccess: true,
        clearSuccessMessage: true,
        clearError: true,
      ),
    );

    final result = await _authRepository.getMe();

    result.fold(
      (failure) {
        Logger.logError(failure, 'SettingsBloc.load');
        safeEmit(
          emit,
          state.copyWith(
            isLoading: false,
            errorMessage: failure.message,
          ),
        );
      },
      (response) {
        safeEmit(
          emit,
          state.copyWith(
            profile: response.user,
            hasLoaded: true,
            isLoading: false,
          ),
        );
      },
    );
  }
}
