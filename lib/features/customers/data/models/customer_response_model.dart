import 'package:daftare/core/network/json_read.dart';
import 'package:daftare/features/customers/data/models/customer_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'customer_response_model.freezed.dart';

@Freezed(fromJson: true, toJson: false)
class CustomerResponseModel with _$CustomerResponseModel {
  const CustomerResponseModel._();

  const factory CustomerResponseModel({
    required CustomerModel customer,
  }) = _CustomerResponseModel;

  factory CustomerResponseModel.fromJson(Map<String, dynamic> json) =>
      CustomerResponseModel(
        customer: CustomerModel.fromJson(jsonMap(json['customer'])),
      );

  Map<String, dynamic> toJson() => {
        'customer': customer.toJson(),
      };
}

_$CustomerResponseModelImpl _$$CustomerResponseModelImplFromJson(
  Map<String, dynamic> json,
) =>
    CustomerResponseModel.fromJson(json) as _$CustomerResponseModelImpl;
