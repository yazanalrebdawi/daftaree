class PaginationParams {
  final int offset;
  final int pageSize;

  const PaginationParams({
    this.offset = 0,
    this.pageSize = 5,
  });

  Map<String, dynamic> toQuery() => {
        'SkipCount': offset,
        'MaxResultCount': pageSize,
      };

  PaginationParams copyWith({
    int? offset,
    int? pageSize,
  }) {
    return PaginationParams(
      offset: offset ?? this.offset,
      pageSize: pageSize ?? this.pageSize,
    );
  }
}
