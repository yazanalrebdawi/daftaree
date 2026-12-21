import 'package:daftare/core/network/json_read.dart';
import 'package:daftare/features/home/data/models/dashboard_today_model.dart';
import 'package:daftare/features/home/data/models/exchange_rate_model.dart';
import 'package:daftare/features/transactions/data/models/transaction_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'dashboard_model.freezed.dart';

@Freezed(fromJson: true, toJson: false)
class DashboardModel with _$DashboardModel {
  const DashboardModel._();

  const factory DashboardModel({
    required String date,
    ExchangeRateModel? exchangeRate,
    required DashboardTodayModel today,
    required List<TransactionModel> recentTransactions,
  }) = _DashboardModel;

  factory DashboardModel.fromJson(Map<String, dynamic> json) {
    final rate = json['exchange_rate'];
    return DashboardModel(
      date: jsonString(json['date']),
      exchangeRate:
          rate == null ? null : ExchangeRateModel.fromJson(jsonMap(rate)),
      today: DashboardTodayModel.fromJson(jsonMap(json['today'])),
      recentTransactions:
          jsonList(json['recent_transactions'], TransactionModel.fromJson),
    );
  }

  Map<String, dynamic> toJson() => {
        'date': date,
        'exchange_rate': exchangeRate?.toJson(),
        'today': today.toJson(),
        'recent_transactions': [
          for (final transaction in recentTransactions) transaction.toJson(),
        ],
      };
}

_$DashboardModelImpl _$$DashboardModelImplFromJson(Map<String, dynamic> json) =>
    DashboardModel.fromJson(json) as _$DashboardModelImpl;
