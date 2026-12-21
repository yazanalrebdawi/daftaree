import 'package:dio/dio.dart';
import 'package:daftare/core/network/network/security/network_security.dart';

class SecurityBlockInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (NetworkSecurity.isBlocked) {
      handler.reject(
        DioException(
          requestOptions: options,
          type: DioExceptionType.cancel,
          error: 'SECURITY_BLOCKED',
          message: 'Requests are blocked due to security policy.',
        ),
      );
      return;
    }
    super.onRequest(options, handler);
  }
}
