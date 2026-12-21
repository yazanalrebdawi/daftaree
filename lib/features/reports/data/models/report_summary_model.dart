import 'package:daftare/core/network/converters/decimal_converter.dart';
import 'package:daftare/core/network/json_read.dart';
import 'package:daftare/features/reports/data/models/expense_category_total_model.dart';
import 'package:daftare/features/reports/data/models/report_chart_point_model.dart';
import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'report_summary_model.freezed.dart';

@Freezed(fromJson: true, toJson: false)
class ReportSummaryModel with _$ReportSummaryModel {
  const ReportSummaryModel._();

  const factory ReportSummaryModel({
    required String period,
    required String from,
    required String to,
    required Decimal incomeUsd,
    required Decimal expenseUsd,
    required Decimal netProfitUsd,
    required Decimal totalReceivablesUsd,
    required List<ReportChartPointModel> chart,
    required List<ExpenseCategoryTotalModel> expensesByCategory,
  }) = _ReportSummaryModel;

  factory ReportSummaryModel.fromJson(Map<String, dynamic> json) =>
      ReportSummaryModel(
        period: jsonString(json['period']),
        from: jsonString(json['from']),
        to: jsonString(json['to']),
        incomeUsd: decimalFromJson(json['income_usd'] as Object),
        expenseUsd: decimalFromJson(json['expense_usd'] as Object),
        netProfitUsd: decimalFromJson(json['net_profit_usd'] as Object),
        totalReceivablesUsd:
            decimalFromJson(json['total_receivables_usd'] as Object),
        chart: jsonList(json['chart'], ReportChartPointModel.fromJson),
        expensesByCategory: jsonList(
          json['expenses_by_category'],
          ExpenseCategoryTotalModel.fromJson,
        ),
      );

  Map<String, dynamic> toJson() => {
        'period': period,
        'from': from,
        'to': to,
        'income_usd': decimalToJson(incomeUsd),
        'expense_usd': decimalToJson(expenseUsd),
        'net_profit_usd': decimalToJson(netProfitUsd),
        'total_receivables_usd': decimalToJson(totalReceivablesUsd),
        'chart': [for (final point in chart) point.toJson()],
        'expenses_by_category': [
          for (final category in expensesByCategory) category.toJson(),
        ],
      };
}

_$ReportSummaryModelImpl _$$ReportSummaryModelImplFromJson(
  Map<String, dynamic> json,
) =>
    ReportSummaryModel.fromJson(json) as _$ReportSummaryModelImpl;
