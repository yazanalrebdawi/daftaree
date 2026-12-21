import 'package:dartz/dartz.dart';
import 'package:daftare/core/network/failures/failures.dart';
import 'package:daftare/core/network/helpers/repository_guard.dart';
import 'package:daftare/core/pagination/paginated_list.dart';
import 'package:daftare/features/home/data/datasources/home_remote_data_source.dart';
import 'package:daftare/features/home/data/models/current_exchange_rate_model.dart';
import 'package:daftare/features/home/data/models/dashboard_model.dart';
import 'package:daftare/features/home/data/models/exchange_rate_model.dart';
import 'package:daftare/features/home/domain/repositories/home_repository.dart';
import 'package:daftare/features/home/params/exchange_rate_history_params.dart';
import 'package:daftare/features/home/params/exchange_rate_params.dart';

class HomeRepositoryImpl implements HomeRepository {
  HomeRepositoryImpl({required this.remoteDataSource});

  final HomeRemoteDataSource remoteDataSource;

  @override
  Future<Either<Failure, CurrentExchangeRateModel>> getCurrentExchangeRate() {
    return guardRepositoryCall(remoteDataSource.getCurrentExchangeRate);
  }

  @override
  Future<Either<Failure, PaginatedList<ExchangeRateModel>>>
      getExchangeRateHistory(ExchangeRateHistoryParams params) {
    return guardRepositoryCall(
      () => remoteDataSource.getExchangeRateHistory(params),
    );
  }

  @override
  Future<Either<Failure, CurrentExchangeRateModel>> addExchangeRate(
    ExchangeRateParams params,
  ) {
    return guardRepositoryCall(() => remoteDataSource.addExchangeRate(params));
  }

  @override
  Future<Either<Failure, CurrentExchangeRateModel>> updateExchangeRate(
    int id,
    ExchangeRateParams params,
  ) {
    return guardRepositoryCall(
      () => remoteDataSource.updateExchangeRate(id, params),
    );
  }

  @override
  Future<Either<Failure, DashboardModel>> getDashboard() {
    return guardRepositoryCall(remoteDataSource.getDashboard);
  }
}
