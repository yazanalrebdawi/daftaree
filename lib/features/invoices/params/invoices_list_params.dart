import 'package:daftare/core/pagination/pagination_params.dart';

class InvoicesListParams extends PaginationParams {
  const InvoicesListParams({
    super.offset = 0,
    super.pageSize = 20,
    this.status,
    this.customerId,
  });

  final String? status;
  final int? customerId;

  @override
  Map<String, dynamic> toQuery() => {
        'page': (offset ~/ pageSize) + 1,
        if (status != null && status!.isNotEmpty) 'status': status,
        if (customerId != null) 'customer_id': customerId,
      };
}
