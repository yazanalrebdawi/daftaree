import 'package:daftare/core/pagination/pagination_params.dart';

class TransactionsListParams extends PaginationParams {
  const TransactionsListParams({
    super.offset = 0,
    super.pageSize = 20,
    this.type,
    this.customerId,
    this.from,
    this.to,
  });

  final String? type;
  final int? customerId;
  final String? from;
  final String? to;

  @override
  Map<String, dynamic> toQuery() => {
        'page': (offset ~/ pageSize) + 1,
        if (type != null && type!.isNotEmpty) 'type': type,
        if (customerId != null) 'customer_id': customerId,
        if (from != null && from!.isNotEmpty) 'from': from,
        if (to != null && to!.isNotEmpty) 'to': to,
      };
}
