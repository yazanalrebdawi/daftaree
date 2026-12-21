import 'package:equatable/equatable.dart';

class PaginatedList<T> extends Equatable {
  final List<T> items;
  final PaginationMetaData meta;

  const PaginatedList({
    this.items = const [],
    required this.meta,
  });

  bool get hasReachedMax => items.length >= meta.totalCount;

  @override
  List<Object?> get props => [items, meta];
}

class PaginationMetaData extends Equatable {
  final int totalCount;

  const PaginationMetaData({required this.totalCount});

  @override
  List<Object?> get props => [totalCount];

  /// ABP-style: { "totalCount": 50, "items": [...] }
  /// Also accepts `total` for page/limit APIs.
  factory PaginationMetaData.fromJson(Map<dynamic, dynamic> json) {
    final dynamic total = json['totalCount'] ?? json['total'];
    return PaginationMetaData(
      totalCount: (total as num?)?.toInt() ?? 0,
    );
  }
}
