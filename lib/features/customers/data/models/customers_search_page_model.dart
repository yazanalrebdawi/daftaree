import 'package:daftare/core/network/json_read.dart';
import 'package:daftare/features/customers/data/models/customer_model.dart';

class CustomersSearchPageModel {
  const CustomersSearchPageModel({
    required this.data,
    this.total = 0,
    this.currentPage = 1,
    this.lastPage = 1,
  });

  final List<CustomerModel> data;
  final int total;
  final int currentPage;
  final int lastPage;

  factory CustomersSearchPageModel.fromJson(Map<String, dynamic> json) {
    final meta = json['meta'];
    final metaMap = meta is Map ? Map<String, dynamic>.from(meta) : json;
    return CustomersSearchPageModel(
      data: jsonList(json['data'], CustomerModel.fromJson),
      total: (metaMap['total'] as num?)?.toInt() ?? 0,
      currentPage: (metaMap['current_page'] as num?)?.toInt() ?? 1,
      lastPage: (metaMap['last_page'] as num?)?.toInt() ?? 1,
    );
  }
}
