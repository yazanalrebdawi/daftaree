import 'dart:convert';
import 'dart:developer' as dev;

import 'package:dio/dio.dart';
import 'package:daftare/core/network/durations/duration_manager.dart';
import 'package:daftare/core/network/enums/app_enums.dart';
import 'package:daftare/core/network/network/api/api_request.dart';
import 'package:daftare/core/network/network/api/api_response.dart';

abstract class API {
  final Dio dio;
  API({
    required this.dio,
  });

  Future<ApiResponse> post(ApiRequest request);

  Future<ApiResponse> get(ApiRequest request);

  Future<ApiResponse> put(ApiRequest request);

  Future<ApiResponse> patch(ApiRequest request);

  Future<ApiResponse> delete(ApiRequest request);

  Future<ApiResponse> uploadMedia(ApiRequest request);
}

class ApiImpl extends API {
  ApiImpl(Dio dio) : super(dio: dio);

  final CancelToken cancelToken = CancelToken();
  final Map<String, CancelToken> _cancelTokens = {};

  @override
  Future<ApiResponse> get(ApiRequest request) async {
    final requestKey = request.url;
    if (request.allowCancellation) {
      if (_cancelTokens[requestKey]?.isCancelled == false) {
        _cancelTokens[requestKey]?.cancel('Cancelled due to a new request.');
      }
    }

    final cancelToken = CancelToken();
    _cancelTokens[requestKey] = cancelToken;

    final response = await dio.get(
      request.url,
      queryParameters: request.params,
      options: Options(
        sendTimeout: DurationManager.apiTimeout,
        headers: request.headers,
      ),
      cancelToken: cancelToken,
    );

    return ApiResponse.fromResponse(response);
  }

  @override
  Future<ApiResponse> post(ApiRequest request) async {
    final resolvedContentType = _resolveContentType(request.headers);
    final dynamic payload =
        _encodeBodyIfJson(request.body, resolvedContentType);
    final response = await dio.post(
      request.url,
      queryParameters: request.params,
      data: payload,
      options: Options(
        receiveDataWhenStatusError: true,
        sendTimeout: DurationManager.apiTimeout,
        receiveTimeout: DurationManager.apiReceiveTimeout,
        headers: request.headers,
        contentType: resolvedContentType,
      ),
    );
    return ApiResponse.fromResponse(response);
  }

  String? _resolveContentType(Map<String, dynamic>? headers) {
    if (headers == null || headers.isEmpty) return Headers.jsonContentType;
    final dynamic explicit = headers['Content-Type'] ??
        headers['content-type'] ??
        headers['CONTENT-TYPE'];
    if (explicit is String && explicit.trim().isNotEmpty) return explicit;
    return Headers.jsonContentType;
  }

  dynamic _encodeBodyIfJson(dynamic body, String? contentType) {
    if (body == null) return null;
    final ct = (contentType ?? '').toLowerCase();
    final isJson = ct.contains('application/json') || ct.endsWith('+json');
    if (!isJson) return body;

    if (body is String) return body;
    return jsonEncode(body);
  }

  @override
  Future<ApiResponse> put(ApiRequest request) async {
    final resolvedContentType = _resolveContentType(request.headers);
    final dynamic payload =
        _encodeBodyIfJson(request.body, resolvedContentType);
    final response = await dio.put(
      request.url,
      queryParameters: request.params,
      data: payload,
      options: Options(
        sendTimeout: DurationManager.apiTimeout,
        headers: request.headers,
        contentType: resolvedContentType,
      ),
    );
    return ApiResponse.fromResponse(response);
  }

  @override
  Future<ApiResponse> patch(ApiRequest request) async {
    final resolvedContentType = _resolveContentType(request.headers);
    final dynamic payload =
        _encodeBodyIfJson(request.body, resolvedContentType);
    final response = await dio.patch(
      request.url,
      queryParameters: request.params,
      data: payload,
      options: Options(
        receiveDataWhenStatusError: true,
        sendTimeout: DurationManager.apiTimeout,
        receiveTimeout: DurationManager.apiReceiveTimeout,
        headers: request.headers,
        contentType: resolvedContentType,
      ),
    );
    return ApiResponse.fromResponse(response);
  }

  @override
  Future<ApiResponse> uploadMedia(ApiRequest request) async {
    final formDataMap = await request.toMultiPart();
    FormData formData = FormData.fromMap(formDataMap);

    final Options options = Options(headers: request.headers);
    final Map<String, dynamic>? queryParameters = request.params;

    final Response response = await _sendRequest(
      request.media!.requestType,
      request.url,
      formData,
      options,
      queryParameters,
    );

    return ApiResponse.fromResponse(response);
  }

  Future<Response> _sendRequest(
    RequestType type,
    String url,
    FormData data,
    Options options,
    Map<String, dynamic>? queryParameters,
  ) async {
    switch (type) {
      case RequestType.GET:
        return await dio.get(url, data: data, options: options);
      case RequestType.PUT:
        return await dio.put(
          url,
          data: data,
          queryParameters: queryParameters,
          options: options,
        );
      case RequestType.PATCH:
        return await dio.patch(
          url,
          data: data,
          queryParameters: queryParameters,
          options: options,
        );
      case RequestType.POST:
      default:
        return await dio.post(
          url,
          data: data,
          queryParameters: queryParameters,
          options: options.copyWith(
            followRedirects: false,
            validateStatus: (status) => status! < 500,
          ),
        );
    }
  }

  @override
  Future<ApiResponse> delete(ApiRequest request) async {
    final resolvedContentType = _resolveContentType(request.headers);
    final dynamic payload =
        _encodeBodyIfJson(request.body, resolvedContentType);
    final response = await dio.delete(
      request.url,
      queryParameters: request.params,
      data: payload,
      options: Options(
        sendTimeout: DurationManager.apiTimeout,
        headers: request.headers,
        contentType: resolvedContentType,
      ),
    );
    dev.log(response.toString(), name: 'ApiImpl.delete');
    return ApiResponse.fromResponse(response);
  }
}
