import 'package:daftare/core/network/converters/decimal_converter.dart';
import 'package:daftare/core/network/json_read.dart';
import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'exchange_rate_model.freezed.dart';

@Freezed(fromJson: true, toJson: false)
class ExchangeRateModel with _$ExchangeRateModel {
  const ExchangeRateModel._();

  const factory ExchangeRateModel({
    required int id,
    required Decimal usdToSyp,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ExchangeRateModel;

  factory ExchangeRateModel.fromJson(Map<String, dynamic> json) =>
      ExchangeRateModel(
        id: jsonInt(json['id']),
        usdToSyp: decimalFromJson(json['usd_to_syp'] as Object),
        createdAt: jsonDate(json['created_at']),
        updatedAt: jsonDate(json['updated_at']),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'usd_to_syp': decimalToJson(usdToSyp),
        'created_at': jsonDateString(createdAt),
        'updated_at': jsonDateString(updatedAt),
      };
}

_$ExchangeRateModelImpl _$$ExchangeRateModelImplFromJson(
  Map<String, dynamic> json,
) =>
    ExchangeRateModel.fromJson(json) as _$ExchangeRateModelImpl;
