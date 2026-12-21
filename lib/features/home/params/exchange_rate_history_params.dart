import 'package:daftare/core/pagination/pagination_params.dart';

class ExchangeRateHistoryParams extends PaginationParams {
  const ExchangeRateHistoryParams({
    super.offset = 0,
    super.pageSize = 20,
  });

  @override
  Map<String, dynamic> toQuery() => {
        'page': (offset ~/ pageSize) + 1,
      };
}
