import 'package:dio/dio.dart';

/// OAuth2 `/connect/token` must not carry a stale `Authorization: Bearer ...`
/// from [Dio.options]. Per-request `Authorization: null` does not reliably
/// remove merged defaults; strip it in [onRequest] before the request is sent.
class StripOAuthTokenAuthHeaderInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final path = options.uri.path.toLowerCase();
    if (path.contains('/connect/token')) {
      options.headers.remove('Authorization');
      options.headers.remove('authorization');
    }
    handler.next(options);
  }
}
