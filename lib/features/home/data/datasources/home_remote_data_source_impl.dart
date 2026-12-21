import 'package:daftare/core/api/api_endpoints.dart';
import 'package:daftare/core/network/network.dart';
import 'package:daftare/core/network/network/api/api_call_manager.dart';
import 'package:daftare/core/network/network/api/api_request.dart';
import 'package:daftare/features/home/data/datasources/home_remote_data_source.dart';
import 'package:daftare/features/home/data/models/current_exchange_rate_model.dart';
import 'package:daftare/features/home/data/models/dashboard_model.dart';
import 'package:daftare/features/home/data/models/exchange_rate_model.dart';
import 'package:daftare/features/home/params/exchange_rate_history_params.dart';
import 'package:daftare/features/home/params/exchange_rate_params.dart';

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  HomeRemoteDataSourceImpl({
    required this.api,
    required this.apiCallManager,
  });

  final API api;
  final APICallManager apiCallManager;

  @override
  Future<CurrentExchangeRateModel> getCurrentExchangeRate() {
    return apiCallManager.callForBodyValue(
      apiMethod: () => api.get(
        ApiRequest(url: ApiEndpoints.exchangeRatesCurrent),
      ),
      fromBody: CurrentExchangeRateModel.fromJson,
    );
  }

  @override
  Future<PaginatedList<ExchangeRateModel>> getExchangeRateHistory(
    ExchangeRateHistoryParams params,
  ) {
    return apiCallManager.callForBodyValue(
      apiMethod: () => api.get(
        ApiRequest(
          url: ApiEndpoints.exchangeRates,
          params: params.toQuery(),
        ),
      ),
      fromBody: (body) => parseLaravelPage(body, ExchangeRateModel.fromJson),
    );
  }

  @override
  Future<CurrentExchangeRateModel> addExchangeRate(ExchangeRateParams params) {
    return apiCallManager.callForBodyValue(
      apiMethod: () => api.post(
        ApiRequest(
          url: ApiEndpoints.exchangeRates,
          body: params.toJson(),
        ),
      ),
      fromBody: CurrentExchangeRateModel.fromJson,
    );
  }

  @override
  Future<CurrentExchangeRateModel> updateExchangeRate(
    int id,
    ExchangeRateParams params,
  ) {
    return apiCallManager.callForBodyValue(
      apiMethod: () => api.put(
        ApiRequest(
          url: ApiEndpoints.exchangeRateById(id),
          body: params.toJson(),
        ),
      ),
      fromBody: CurrentExchangeRateModel.fromJson,
    );
  }

  @override
  Future<DashboardModel> getDashboard() {
    return apiCallManager.callForBodyValue(
      apiMethod: () => api.get(
        ApiRequest(url: ApiEndpoints.dashboard),
      ),
      fromBody: DashboardModel.fromJson,
    );
  }
}
