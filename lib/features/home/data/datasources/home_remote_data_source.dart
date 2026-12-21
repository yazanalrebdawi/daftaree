import 'package:daftare/core/pagination/paginated_list.dart';
import 'package:daftare/features/home/data/models/current_exchange_rate_model.dart';
import 'package:daftare/features/home/data/models/dashboard_model.dart';
import 'package:daftare/features/home/data/models/exchange_rate_model.dart';
import 'package:daftare/features/home/params/exchange_rate_history_params.dart';
import 'package:daftare/features/home/params/exchange_rate_params.dart';

abstract class HomeRemoteDataSource {
  Future<CurrentExchangeRateModel> getCurrentExchangeRate();

  Future<PaginatedList<ExchangeRateModel>> getExchangeRateHistory(
    ExchangeRateHistoryParams params,
  );

  Future<CurrentExchangeRateModel> addExchangeRate(ExchangeRateParams params);

  Future<CurrentExchangeRateModel> updateExchangeRate(
    int id,
    ExchangeRateParams params,
  );

  Future<DashboardModel> getDashboard();
}
