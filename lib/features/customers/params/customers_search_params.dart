import 'package:daftare/core/pagination/pagination_params.dart';

class CustomersSearchParams extends PaginationParams {
  const CustomersSearchParams({
    required this.search,
    super.offset = 0,
    super.pageSize = 20,
  });

  final String search;

  @override
  Map<String, dynamic> toQuery() => {
        'page': (offset ~/ pageSize) + 1,
        'search': search,
      };
}
