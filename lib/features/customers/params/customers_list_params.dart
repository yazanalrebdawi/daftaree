import 'package:daftare/core/pagination/pagination_params.dart';

class CustomersListParams extends PaginationParams {
  const CustomersListParams({
    super.offset = 0,
    super.pageSize = 20,
    this.search,
    this.owing,
  });

  final String? search;
  final bool? owing;

  @override
  Map<String, dynamic> toQuery() => {
        'page': (offset ~/ pageSize) + 1,
        if (search != null && search!.isNotEmpty) 'search': search,
        if (owing != null) 'owing': owing! ? 1 : 0,
      };
}
