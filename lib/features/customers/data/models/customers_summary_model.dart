import 'package:daftare/core/network/converters/decimal_converter.dart';
import 'package:daftare/core/network/json_read.dart';
import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'customers_summary_model.freezed.dart';

@Freezed(fromJson: true, toJson: false)
class CustomersSummaryModel with _$CustomersSummaryModel {
  const CustomersSummaryModel._();

  const factory CustomersSummaryModel({
    required Decimal totalReceivablesUsd,
    required int customersCount,
    required int owingCount,
  }) = _CustomersSummaryModel;

  factory CustomersSummaryModel.fromJson(Map<String, dynamic> json) =>
      CustomersSummaryModel(
        totalReceivablesUsd:
            decimalFromJson(json['total_receivables_usd'] as Object),
        customersCount: jsonInt(json['customers_count']),
        owingCount: jsonInt(json['owing_count']),
      );

  Map<String, dynamic> toJson() => {
        'total_receivables_usd': decimalToJson(totalReceivablesUsd),
        'customers_count': customersCount,
        'owing_count': owingCount,
      };
}

_$CustomersSummaryModelImpl _$$CustomersSummaryModelImplFromJson(
  Map<String, dynamic> json,
) =>
    CustomersSummaryModel.fromJson(json) as _$CustomersSummaryModelImpl;
