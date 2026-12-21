import 'package:daftare/core/network/converters/decimal_converter.dart';
import 'package:daftare/core/network/json_read.dart';
import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'report_chart_point_model.freezed.dart';

@Freezed(fromJson: true, toJson: false)
class ReportChartPointModel with _$ReportChartPointModel {
  const ReportChartPointModel._();

  const factory ReportChartPointModel({
    required String label,
    required String from,
    required String to,
    required Decimal incomeUsd,
    required Decimal expenseUsd,
    required Decimal netProfitUsd,
  }) = _ReportChartPointModel;

  factory ReportChartPointModel.fromJson(Map<String, dynamic> json) =>
      ReportChartPointModel(
        label: jsonString(json['label']),
        from: jsonString(json['from']),
        to: jsonString(json['to']),
        incomeUsd: decimalFromJson(json['income_usd'] as Object),
        expenseUsd: decimalFromJson(json['expense_usd'] as Object),
        netProfitUsd: decimalFromJson(json['net_profit_usd'] as Object),
      );

  Map<String, dynamic> toJson() => {
        'label': label,
        'from': from,
        'to': to,
        'income_usd': decimalToJson(incomeUsd),
        'expense_usd': decimalToJson(expenseUsd),
        'net_profit_usd': decimalToJson(netProfitUsd),
      };
}

_$ReportChartPointModelImpl _$$ReportChartPointModelImplFromJson(
  Map<String, dynamic> json,
) =>
    ReportChartPointModel.fromJson(json) as _$ReportChartPointModelImpl;
