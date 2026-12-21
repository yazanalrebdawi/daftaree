import 'package:dartz/dartz.dart';
import 'package:daftare/core/network/failures/failures.dart';
import 'package:daftare/core/pagination/paginated_list.dart';
import 'package:daftare/features/home/data/models/current_exchange_rate_model.dart';
import 'package:daftare/features/home/data/models/dashboard_model.dart';
import 'package:daftare/features/home/data/models/exchange_rate_model.dart';
import 'package:daftare/features/home/params/exchange_rate_history_params.dart';
import 'package:daftare/features/home/params/exchange_rate_params.dart';

abstract class HomeRepository {
  Future<Either<Failure, CurrentExchangeRateModel>> getCurrentExchangeRate();

  Future<Either<Failure, PaginatedList<ExchangeRateModel>>>
      getExchangeRateHistory(ExchangeRateHistoryParams params);

  Future<Either<Failure, CurrentExchangeRateModel>> addExchangeRate(
    ExchangeRateParams params,
  );

  Future<Either<Failure, CurrentExchangeRateModel>> updateExchangeRate(
    int id,
    ExchangeRateParams params,
  );

  Future<Either<Failure, DashboardModel>> getDashboard();
}
