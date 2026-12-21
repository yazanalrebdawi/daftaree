import 'package:daftare/core/network/json_read.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_model.freezed.dart';

@Freezed(fromJson: true, toJson: false)
class UserModel with _$UserModel {
  const UserModel._();

  const factory UserModel({
    required int id,
    String? name,
    required String shopName,
    required String phone,
    required String defaultCurrency,
    required bool dualCurrencyEnabled,
    required DateTime createdAt,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        id: jsonInt(json['id']),
        name: jsonStringOrNull(json['name']),
        shopName: jsonString(json['shop_name']),
        phone: jsonString(json['phone']),
        defaultCurrency: jsonString(json['default_currency']),
        dualCurrencyEnabled: jsonBool(json['dual_currency_enabled']),
        createdAt: jsonDate(json['created_at']),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'shop_name': shopName,
        'phone': phone,
        'default_currency': defaultCurrency,
        'dual_currency_enabled': dualCurrencyEnabled,
        'created_at': jsonDateString(createdAt),
      };
}

_$UserModelImpl _$$UserModelImplFromJson(Map<String, dynamic> json) =>
    UserModel.fromJson(json) as _$UserModelImpl;
