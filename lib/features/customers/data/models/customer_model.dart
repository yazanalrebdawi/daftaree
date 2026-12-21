import 'package:daftare/core/network/converters/decimal_converter.dart';
import 'package:daftare/core/network/json_read.dart';
import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'customer_model.freezed.dart';

@Freezed(fromJson: true, toJson: false)
class CustomerModel with _$CustomerModel {
  const CustomerModel._();

  const factory CustomerModel({
    required int id,
    required String name,
    String? phone,
    required Decimal balanceUsd,
    DateTime? lastTransactionAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _CustomerModel;

  factory CustomerModel.fromJson(Map<String, dynamic> json) => CustomerModel(
        id: jsonInt(json['id']),
        name: jsonString(json['name']),
        phone: jsonStringOrNull(json['phone']),
        balanceUsd: decimalFromJson(json['balance_usd'] as Object),
        lastTransactionAt: jsonDateOrNull(json['last_transaction_at']),
        createdAt: jsonDate(json['created_at']),
        updatedAt: jsonDate(json['updated_at']),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'phone': phone,
        'balance_usd': decimalToJson(balanceUsd),
        'last_transaction_at': jsonDateStringOrNull(lastTransactionAt),
        'created_at': jsonDateString(createdAt),
        'updated_at': jsonDateString(updatedAt),
      };
}

_$CustomerModelImpl _$$CustomerModelImplFromJson(Map<String, dynamic> json) =>
    CustomerModel.fromJson(json) as _$CustomerModelImpl;
