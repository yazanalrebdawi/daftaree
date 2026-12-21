import 'package:daftare/core/network/json_read.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'invoice_customer_model.freezed.dart';

@Freezed(fromJson: true, toJson: false)
class InvoiceCustomerModel with _$InvoiceCustomerModel {
  const InvoiceCustomerModel._();

  const factory InvoiceCustomerModel({
    int? id,
    required String name,
  }) = _InvoiceCustomerModel;

  factory InvoiceCustomerModel.fromJson(Map<String, dynamic> json) =>
      InvoiceCustomerModel(
        id: jsonIntOrNull(json['id']),
        name: jsonString(json['name']),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
      };
}

_$InvoiceCustomerModelImpl _$$InvoiceCustomerModelImplFromJson(
  Map<String, dynamic> json,
) =>
    InvoiceCustomerModel.fromJson(json) as _$InvoiceCustomerModelImpl;
