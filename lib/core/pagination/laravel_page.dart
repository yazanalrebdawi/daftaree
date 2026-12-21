import 'package:daftare/core/pagination/paginated_list.dart';

Map<String, dynamic> asJsonMap(dynamic value) {
  return Map<String, dynamic>.from(value as Map);
}

PaginatedList<T> parseLaravelPage<T>(
  Map<String, dynamic> body,
  T Function(Map<String, dynamic> json) fromJson,
) {
  final data = body['data'] as List? ?? const [];
  final meta = body['meta'];
  return PaginatedList<T>(
    items: [
      for (final item in data) fromJson(asJsonMap(item)),
    ],
    meta: PaginationMetaData.fromJson(
      meta is Map ? meta : body,
    ),
  );
}
