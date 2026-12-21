import 'package:daftare/core/network/json_read.dart';
import 'package:daftare/features/home/data/models/exchange_rate_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'current_exchange_rate_model.freezed.dart';

@Freezed(fromJson: true, toJson: false)
class CurrentExchangeRateModel with _$CurrentExchangeRateModel {
  const CurrentExchangeRateModel._();

  const factory CurrentExchangeRateModel({
    ExchangeRateModel? exchangeRate,
  }) = _CurrentExchangeRateModel;

  factory CurrentExchangeRateModel.fromJson(Map<String, dynamic> json) {
    final rate = json['exchange_rate'];
    return CurrentExchangeRateModel(
      exchangeRate:
          rate == null ? null : ExchangeRateModel.fromJson(jsonMap(rate)),
    );
  }

  Map<String, dynamic> toJson() => {
        'exchange_rate': exchangeRate?.toJson(),
      };
}

_$CurrentExchangeRateModelImpl _$$CurrentExchangeRateModelImplFromJson(
  Map<String, dynamic> json,
) =>
    CurrentExchangeRateModel.fromJson(json) as _$CurrentExchangeRateModelImpl;
