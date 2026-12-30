import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/app_manager/app_manager_event.dart';
import 'package:daftare/core/app_manager/app_manager_state.dart';
import 'package:daftare/core/app_manager/safe_emit.dart';
import 'package:daftare/core/network/logger/log.dart';
import 'package:daftare/core/network/network/app_dio.dart';
import 'package:daftare/core/store/app_cash_keys.dart';
import 'package:daftare/core/store/secure_storage_service.dart';

/// Owns the signed-in session: the stored token, the Dio header, and the user.
class AppManagerBloc extends Bloc<AppManagerEvent, AppManagerState> {
  AppManagerBloc(
    this._appDio,
    this._secureStorage, {
    required this.resetSessionEndGuard,
  }) : super(const AppManagerInitial()) {
    on<SessionRestoreRequested>(_onSessionRestoreRequested);
    on<AddAuthHeaderRequested>(_onAddAuthHeaderRequested);
    on<SessionCleared>(_onSessionCleared);
  }

  final AppDio _appDio;
  final SecureStorageService _secureStorage;

  /// Clears the one-shot "session is ending" guard after a new login.
  final void Function() resetSessionEndGuard;

  /// Daftare issues a Sanctum token with no refresh endpoint.
  /// A 401 therefore ends the session instead of rotating credentials.
  Future<String?> refreshAccessToken() async => null;

  Future<void> _onSessionRestoreRequested(
    SessionRestoreRequested event,
    Emitter<AppManagerState> emit,
  ) async {
    if (state is! AppManagerInitial) return;

    try {
      final accessToken = await _secureStorage.read(AppCashKeys.accessToken);
      if (accessToken != null && accessToken.isNotEmpty) {
        _appDio.addTokenToHeader(accessToken);
        safeEmit(emit, const AppManagerLoggedIn());
        return;
      }

      await _wipe();
      safeEmit(emit, const AppManagerUnauthenticated());
    } catch (error) {
      Logger.logError(error, 'AppManagerBloc.restore');
      await _wipe();
      safeEmit(emit, const AppManagerUnauthenticated());
    }
  }

  Future<void> _onAddAuthHeaderRequested(
    AddAuthHeaderRequested event,
    Emitter<AppManagerState> emit,
  ) async {
    resetSessionEndGuard();
    final session = event.session;

    _appDio.addTokenToHeader(session.token);
    await _secureStorage.write(AppCashKeys.accessToken, session.token);

    safeEmit(emit, AppManagerAuthenticated(session));
  }

  Future<void> _onSessionCleared(
    SessionCleared event,
    Emitter<AppManagerState> emit,
  ) async {
    _appDio.clearAuthorizationHeader();
    safeEmit(emit, const AppManagerUnauthenticated());
    await _wipe();
  }

  Future<void> _wipe() async {
    try {
      await Future.wait([
        _secureStorage.delete(AppCashKeys.accessToken),
        _secureStorage.delete(AppCashKeys.refreshToken),
        _secureStorage.delete(AppCashKeys.tokenType),
        _secureStorage.delete(AppCashKeys.expiresAt),
      ]);
    } catch (error) {
      Logger.logError(error, 'AppManagerBloc.wipe');
    }
  }
}
