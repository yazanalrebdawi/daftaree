import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:daftare/core/api/api_config.dart';
import 'package:daftare/core/store/secure_storage_service.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import 'refresh_interceptor.dart';
import 'security/security_block_interceptor.dart';
import 'strip_oauth_token_auth_header_interceptor.dart';

class AppDio {
  static late Dio dio;

  /// No [RefreshInterceptor]. Refresh and logout use this client so a 401
  /// from auth/refresh cannot re-enter the interceptor.
  late final Dio authDio;

  /// Assigned after DI, once the auth repository exists.
  RefreshTokenCall onRefreshToken = _refreshUnavailable;

  /// Assigned after DI. Logs the user out and clears the stored session.
  VoidCallback onSessionExpired = _sessionExpiredUnavailable;

  static Future<String?> _refreshUnavailable() async => null;

  static void _sessionExpiredUnavailable() {}

  AppDio({required SecureStorageService secureStorage}) {
    dio = Dio();
    authDio = Dio();
    _applyBaseOptions(dio);
    _applyBaseOptions(authDio);

    dio.interceptors.add(SecurityBlockInterceptor());
    dio.interceptors.add(StripOAuthTokenAuthHeaderInterceptor());
    dio.interceptors.add(
      RefreshInterceptor(
        authDio: authDio,
        secureStorage: secureStorage,
        onRefreshToken: () => onRefreshToken(),
        onSessionExpired: () => onSessionExpired(),
      ),
    );

    authDio.interceptors.add(SecurityBlockInterceptor());
    authDio.interceptors.add(StripOAuthTokenAuthHeaderInterceptor());

    _addLogger(dio);
    _addLogger(authDio);
  }

  Dio get instance => dio;

  void _applyBaseOptions(Dio client) {
    const config = ApiConfig.current;
    client.options = BaseOptions(
      baseUrl: config.baseUrl,
      connectTimeout: config.timeout,
      receiveTimeout: config.timeout,
      sendTimeout: config.timeout,
      headers: Map<String, dynamic>.from(ApiConfig.defaultHeaders),
    );
  }

  void addTokenToHeader(String token) {
    log('Set Authorization Token');
    final value = 'Bearer $token';
    dio.options.headers['Authorization'] = value;
    authDio.options.headers['Authorization'] = value;
  }

  void clearAuthorizationHeader() {
    for (final client in [dio, authDio]) {
      client.options.headers.remove('Authorization');
      client.options.headers.remove('authorization');
    }
  }

  void addFieldToHeader(Map<String, dynamic> data) {
    dio.options.headers.addAll(data);
  }

  void _addLogger(Dio client) {
    if (!ApiConfig.current.enableLogging) return;
    client.interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        error: true,
        compact: true,
        enabled: kDebugMode,
      ),
    );
  }
}
