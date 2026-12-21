import 'package:daftare/core/network/json_read.dart';
import 'package:daftare/features/customers/data/models/customer_model.dart';
import 'package:daftare/features/customers/data/models/customers_summary_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'customers_page_model.freezed.dart';

@Freezed(fromJson: true, toJson: false)
class CustomersPageModel with _$CustomersPageModel {
  const CustomersPageModel._();

  const factory CustomersPageModel({
    required List<CustomerModel> data,
    required CustomersSummaryModel summary,
    @Default(0) int total,
    @Default(1) int currentPage,
    @Default(1) int lastPage,
  }) = _CustomersPageModel;

  factory CustomersPageModel.fromJson(Map<String, dynamic> json) =>
      CustomersPageModel(
        data: jsonList(json['data'], CustomerModel.fromJson),
        summary: CustomersSummaryModel.fromJson(jsonMap(json['summary'])),
      );

  Map<String, dynamic> toJson() => {
        'data': [for (final customer in data) customer.toJson()],
        'summary': summary.toJson(),
      };
}

_$CustomersPageModelImpl _$$CustomersPageModelImplFromJson(
  Map<String, dynamic> json,
) =>
    CustomersPageModel.fromJson(json) as _$CustomersPageModelImpl;
