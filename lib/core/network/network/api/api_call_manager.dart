// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:daftare/core/network/enums/app_enums.dart';
import 'package:daftare/core/network/exceptions/exceptions.dart';
import 'package:daftare/core/network/manager_base.dart';
import 'package:daftare/core/network/network.dart';
import 'package:daftare/core/network/network/api/api_response.dart';

abstract class APICallManager {
  Future<List<T>> callForListOf<T extends Model>({
    required Future<ApiResponse> Function() apiMethod,
    required T Function(Map<String, dynamic> fromJSon) fromJSon,
  });

  Future<T> callForObject<T extends Model>({
    required Future<ApiResponse> Function() apiMethod,
    required T Function(Map<String, dynamic> fromJSon) fromJSon,
  });

  Future<T> callForValue<T>({
    required Future<ApiResponse> Function() apiMethod,
    required T Function(dynamic value) fromValue,
  });

  /// Use this when the API returns a JSON object at the root level
  /// (not wrapped in `{ data: ... }`).
  Future<T> callForBodyValue<T>({
    required Future<ApiResponse> Function() apiMethod,
    required T Function(Map<String, dynamic> body) fromBody,
  });

  Future<PaginatedList<T>> callForPaginatedListOf<T extends Model>({
    required Future<ApiResponse> Function() apiMethod,
    required T Function(Map<String, dynamic> fromJSon) fromJSon,
  });
}

class APICallManagerImpl implements APICallManager {
  bool _isJsonMap(dynamic value) => value is Map;

  Map<String, dynamic>? _extractSingleObjectBody(ApiResponse response) {
    final body = response.body;
    if (body == null || body.isEmpty) return null;
    if (body.containsKey('error')) return null;

    final dynamic data = body['data'];
    if (_isJsonMap(data)) return Map<String, dynamic>.from(data as Map);

    if (_isJsonMap(body) && body.containsKey('id')) {
      return Map<String, dynamic>.from(body);
    }

    if (_isJsonMap(body) &&
        !body.containsKey('data') &&
        !body.containsKey('message') &&
        !body.containsKey('success')) {
      return Map<String, dynamic>.from(body);
    }

    return null;
  }

  String _safeMessage(
    ApiResponse response, [
    String fallback = 'Request failed',
  ]) {
    final body = response.body;
    if (body == null) return fallback;
    final dynamic error = body['error'];
    if (error is Map && error['message'] is String) {
      final msg = error['message'] as String;
      if (msg.trim().isNotEmpty) return msg;
    }
    if (error is String && error.trim().isNotEmpty) return error;
    final dynamic message = body['message'];
    if (message is String && message.trim().isNotEmpty) return message;
    return fallback;
  }

  Never _throwRequestFailed(ApiResponse response) {
    throw ApiRequestException(
      message: _safeMessage(response),
      code: ExceptionCode.HTTP,
    );
  }

  /// Supports:
  /// - `{ "data": [ ... ] }`
  /// - `{ "data": { "items": [ ... ] } }`
  /// - `{ "items": [ ... ] }`
  List<dynamic>? _extractListBody(ApiResponse response) {
    final body = response.body;
    if (body == null) return null;

    final dynamic data = body['data'];
    if (data is List) return data;
    if (data is Map) {
      final dynamic nestedItems = data['items'];
      if (nestedItems is List) return nestedItems;
    }

    final dynamic rootItems = body['items'];
    if (rootItems is List) return rootItems;

    return null;
  }

  Map<String, dynamic>? _extractPaginatedBody(ApiResponse response) {
    final body = response.body;
    if (body == null) return null;

    final dynamic data = body['data'];
    if (data is List) {
      return Map<String, dynamic>.from(body);
    }
    if (data is Map && data['items'] is List) {
      return Map<String, dynamic>.from(data);
    }
    if (body['items'] is List) {
      return Map<String, dynamic>.from(body);
    }
    return null;
  }

  @override
  Future<T> callForObject<T extends Model>({
    required Future<ApiResponse> Function() apiMethod,
    required T Function(Map<String, dynamic> fromJSon) fromJSon,
  }) async {
    final response = await apiMethod();
    final rawData = _extractSingleObjectBody(response);

    if (rawData == null) {
      _throwRequestFailed(response);
    }

    return Manager.mapper.mapFromJson<T>(rawData, fromJSon);
  }

  @override
  Future<T> callForValue<T>({
    required Future<ApiResponse> Function() apiMethod,
    required T Function(dynamic value) fromValue,
  }) async {
    final response = await apiMethod();
    if (!response.success) {
      _throwRequestFailed(response);
    }
    return fromValue(response.body?['data']);
  }

  @override
  Future<T> callForBodyValue<T>({
    required Future<ApiResponse> Function() apiMethod,
    required T Function(Map<String, dynamic> body) fromBody,
  }) async {
    final response = await apiMethod();
    final body = response.body;
    if (!response.success || body == null) {
      _throwRequestFailed(response);
    }
    return fromBody(Map<String, dynamic>.from(body));
  }

  @override
  Future<List<T>> callForListOf<T extends Model>({
    required Future<ApiResponse> Function() apiMethod,
    required T Function(Map<String, dynamic> fromJSon) fromJSon,
  }) async {
    final response = await apiMethod();
    final rawData = _extractListBody(response);
    if (rawData == null) {
      _throwRequestFailed(response);
    }
    return Manager.mapper.mapFromList<T>(rawData, fromJSon);
  }

  @override
  Future<PaginatedList<T>> callForPaginatedListOf<T extends Model>({
    required Future<ApiResponse> Function() apiMethod,
    required T Function(Map<String, dynamic> fromJSon) fromJSon,
  }) async {
    final response = await apiMethod();
    final paginatedBody = _extractPaginatedBody(response);
    if (paginatedBody == null) {
      _throwRequestFailed(response);
    }
    return Manager.mapper.mapFromPaginatedList<T>(
      paginatedBody,
      fromJSon,
    );
  }
}
