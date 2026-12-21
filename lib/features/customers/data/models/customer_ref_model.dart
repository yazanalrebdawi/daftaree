import 'package:daftare/core/network/json_read.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'customer_ref_model.freezed.dart';

@Freezed(fromJson: true, toJson: false)
class CustomerRefModel with _$CustomerRefModel {
  const CustomerRefModel._();

  const factory CustomerRefModel({
    required int id,
    required String name,
  }) = _CustomerRefModel;

  factory CustomerRefModel.fromJson(Map<String, dynamic> json) =>
      CustomerRefModel(
        id: jsonInt(json['id']),
        name: jsonString(json['name']),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
      };
}

_$CustomerRefModelImpl _$$CustomerRefModelImplFromJson(
  Map<String, dynamic> json,
) =>
    CustomerRefModel.fromJson(json) as _$CustomerRefModelImpl;
