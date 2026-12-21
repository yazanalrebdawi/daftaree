import 'dart:async';
import 'dart:developer';
import 'dart:ui';

import 'package:dio/dio.dart';
import 'package:daftare/core/api/api_endpoints.dart';
import 'package:daftare/core/store/app_cash_keys.dart';
import 'package:daftare/core/store/secure_storage_service.dart';

import 'queued_request.dart';

typedef RefreshTokenCall = Future<String?> Function();

class RefreshInterceptor extends Interceptor {
  final Dio authDio;
  final SecureStorageService secureStorage;
  final RefreshTokenCall onRefreshToken;
  final VoidCallback onSessionExpired;

  bool _isRefreshing = false;
  final List<QueuedRequest> _queue = [];

  RefreshInterceptor({
    required this.authDio,
    required this.secureStorage,
    required this.onRefreshToken,
    required this.onSessionExpired,
  });

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode != 401) {
      return handler.next(err);
    }

    final requestOptions = err.requestOptions;

    if (requestOptions.extra['__retried__'] == true) {
      return handler.reject(err);
    }

    if (_skipsRefresh(requestOptions)) {
      _failAll(err);
      return handler.reject(err);
    }

    if (_isRefreshing) {
      final completer = Completer<Response>();
      _queue.add(QueuedRequest(requestOptions, completer));

      try {
        final response = await completer.future;
        return handler.resolve(response);
      } catch (_) {
        return handler.reject(err);
      }
    }

    _isRefreshing = true;

    final String newToken;
    try {
      final refreshToken = await secureStorage.read(AppCashKeys.refreshToken);
      if (refreshToken == null || refreshToken.isEmpty) {
        log('Refresh skipped: no refresh token');
        _failAll(err);
        return handler.reject(err);
      }

      log('Refreshing token...');

      final refreshed = await onRefreshToken();
      if (refreshed == null || refreshed.isEmpty) {
        _failAll(err);
        return handler.reject(err);
      }
      newToken = refreshed;
    } catch (_) {
      _failAll(err);
      return handler.reject(err);
    }

    try {
      final response = await _retry(requestOptions, newToken);
      await _flushQueue(newToken);
      _isRefreshing = false;
      return handler.resolve(response);
    } catch (error) {
      _isRefreshing = false;
      _rejectQueue(error);
      if (error is DioException) return handler.reject(error);
      return handler.reject(err);
    }
  }

  bool _skipsRefresh(RequestOptions options) {
    final path = options.path.toLowerCase();
    return path.contains(ApiEndpoints.authLogin) ||
        path.contains(ApiEndpoints.authRegister) ||
        path.contains(ApiEndpoints.authLogout);
  }

  Future<Response<dynamic>> _retry(
    RequestOptions requestOptions,
    String accessToken,
  ) {
    requestOptions.headers['Authorization'] = 'Bearer $accessToken';
    requestOptions.extra['__retried__'] = true;
    return authDio.fetch<dynamic>(requestOptions);
  }

  Future<void> _flushQueue(String accessToken) async {
    final pending = List<QueuedRequest>.of(_queue);
    _queue.clear();
    for (final item in pending) {
      try {
        final response = await _retry(item.requestOptions, accessToken);
        if (!item.completer.isCompleted) item.completer.complete(response);
      } catch (error) {
        if (!item.completer.isCompleted) item.completer.completeError(error);
      }
    }
  }

  void _rejectQueue(Object error) {
    for (final item in _queue) {
      if (!item.completer.isCompleted) item.completer.completeError(error);
    }
    _queue.clear();
  }

  void _failAll(DioException error) {
    _isRefreshing = false;

    for (final item in _queue) {
      if (!item.completer.isCompleted) {
        item.completer.completeError(error);
      }
    }

    _queue.clear();
    onSessionExpired();
  }
}
