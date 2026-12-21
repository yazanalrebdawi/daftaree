import 'package:daftare/core/network/converters/decimal_converter.dart';
import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'dashboard_today_model.freezed.dart';

@Freezed(fromJson: true, toJson: false)
class DashboardTodayModel with _$DashboardTodayModel {
  const DashboardTodayModel._();

  const factory DashboardTodayModel({
    required Decimal incomeUsd,
    required Decimal expenseUsd,
    required Decimal netProfitUsd,
  }) = _DashboardTodayModel;

  factory DashboardTodayModel.fromJson(Map<String, dynamic> json) =>
      DashboardTodayModel(
        incomeUsd: decimalFromJson(json['income_usd'] as Object),
        expenseUsd: decimalFromJson(json['expense_usd'] as Object),
        netProfitUsd: decimalFromJson(json['net_profit_usd'] as Object),
      );

  Map<String, dynamic> toJson() => {
        'income_usd': decimalToJson(incomeUsd),
        'expense_usd': decimalToJson(expenseUsd),
        'net_profit_usd': decimalToJson(netProfitUsd),
      };
}

_$DashboardTodayModelImpl _$$DashboardTodayModelImplFromJson(
  Map<String, dynamic> json,
) =>
    DashboardTodayModel.fromJson(json) as _$DashboardTodayModelImpl;
