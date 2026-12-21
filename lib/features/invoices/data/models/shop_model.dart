import 'package:daftare/core/network/json_read.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'shop_model.freezed.dart';

@Freezed(fromJson: true, toJson: false)
class ShopModel with _$ShopModel {
  const ShopModel._();

  const factory ShopModel({
    required String name,
    required String phone,
  }) = _ShopModel;

  factory ShopModel.fromJson(Map<String, dynamic> json) => ShopModel(
        name: jsonString(json['name']),
        phone: jsonString(json['phone']),
      );

  Map<String, dynamic> toJson() => {
        'name': name,
        'phone': phone,
      };
}

_$ShopModelImpl _$$ShopModelImplFromJson(Map<String, dynamic> json) =>
    ShopModel.fromJson(json) as _$ShopModelImpl;
