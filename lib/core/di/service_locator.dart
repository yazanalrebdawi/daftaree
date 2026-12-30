import 'dart:async';

import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:daftare/core/app_manager/app_manager_bloc.dart';
import 'package:daftare/core/app_manager/app_manager_event.dart';
import 'package:daftare/core/app_manager/app_manager_state.dart';
import 'package:daftare/core/currency/display_currency.dart';
import 'package:daftare/core/network/logger/log.dart';
import 'package:daftare/core/network/network.dart';
import 'package:daftare/core/network/network/api/api_call_manager.dart';
import 'package:daftare/core/network/network/app_dio.dart';
import 'package:daftare/core/store/secure_storage_service.dart';
import 'package:daftare/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:daftare/features/auth/data/datasources/auth_remote_data_source_impl.dart';
import 'package:daftare/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:daftare/features/auth/domain/repositories/auth_repository.dart';
import 'package:daftare/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:daftare/features/customers/data/datasources/customers_remote_data_source.dart';
import 'package:daftare/features/customers/data/datasources/customers_remote_data_source_impl.dart';
import 'package:daftare/features/customers/data/repositories/customers_repository_impl.dart';
import 'package:daftare/features/customers/domain/repositories/customers_repository.dart';
import 'package:daftare/features/customers/presentation/bloc/customer_details/customer_details_bloc.dart';
import 'package:daftare/features/customers/presentation/bloc/customer_search/customer_search_bloc.dart';
import 'package:daftare/features/customers/presentation/bloc/customers_list/customers_list_bloc.dart';
import 'package:daftare/features/home/data/datasources/home_remote_data_source.dart';
import 'package:daftare/features/home/data/datasources/home_remote_data_source_impl.dart';
import 'package:daftare/features/home/data/repositories/home_repository_impl.dart';
import 'package:daftare/features/home/domain/repositories/home_repository.dart';
import 'package:daftare/features/home/presentation/bloc/dashboard/dashboard_bloc.dart';
import 'package:daftare/features/home/presentation/bloc/exchange_rate/exchange_rate_bloc.dart';
import 'package:daftare/features/home/presentation/bloc/movements/movements_bloc.dart';
import 'package:daftare/features/invoices/data/datasources/invoices_remote_data_source.dart';
import 'package:daftare/features/invoices/data/datasources/invoices_remote_data_source_impl.dart';
import 'package:daftare/features/invoices/data/repositories/invoices_repository_impl.dart';
import 'package:daftare/features/invoices/domain/repositories/invoices_repository.dart';
import 'package:daftare/features/invoices/presentation/bloc/invoices_bloc.dart';
import 'package:daftare/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:daftare/features/reports/data/datasources/reports_remote_data_source.dart';
import 'package:daftare/features/reports/data/datasources/reports_remote_data_source_impl.dart';
import 'package:daftare/features/reports/data/repositories/reports_repository_impl.dart';
import 'package:daftare/features/reports/domain/repositories/reports_repository.dart';
import 'package:daftare/features/reports/presentation/bloc/reports_bloc.dart';
import 'package:daftare/features/transactions/data/datasources/transactions_remote_data_source.dart';
import 'package:daftare/features/transactions/data/datasources/transactions_remote_data_source_impl.dart';
import 'package:daftare/features/transactions/data/repositories/transactions_repository_impl.dart';
import 'package:daftare/features/transactions/domain/repositories/transactions_repository.dart';

final di = GetIt.instance;

const _authApiName = 'authApi';

bool _endingSession = false;

Future<void> initDependencyInjection() async {
  await _initNetworkDependencies();
  _initFeatureDependencies();
  await _restoreSession();
}

Future<void> _initNetworkDependencies() async {
  di
    ..registerLazySingleton(SecureStorageService.new)
    ..registerLazySingleton(() => AppDio(secureStorage: di()))
    ..registerLazySingleton<Dio>(() => di<AppDio>().instance)
    ..registerLazySingleton<API>(() => ApiImpl(di()))
    ..registerLazySingleton<API>(
      () => ApiImpl(di<AppDio>().authDio),
      instanceName: _authApiName,
    )
    ..registerLazySingleton<APICallManager>(() => APICallManagerImpl())
    // Which currency totals are shown in (USD / SYP), for the whole app
    ..registerLazySingleton(DisplayCurrencyController.new);
}

void _initFeatureDependencies() {
  di
    ..registerLazySingleton<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl(
        api: di(),
        apiCallManager: di(),
      ),
    )
    ..registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(remoteDataSource: di()),
    )
    ..registerLazySingleton(
      () => AppManagerBloc(
        di<AppDio>(),
        di<SecureStorageService>(),
        resetSessionEndGuard: () {
          _endingSession = false;
        },
      ),
    )
    ..registerFactory(
      () => AuthBloc(
        authRepository: di(),
      ),
    )
    ..registerLazySingleton<HomeRemoteDataSource>(
      () => HomeRemoteDataSourceImpl(
        api: di(),
        apiCallManager: di(),
      ),
    )
    ..registerLazySingleton<HomeRepository>(
      () => HomeRepositoryImpl(remoteDataSource: di()),
    )
    ..registerFactory(
      () => DashboardBloc(
        homeRepository: di(),
      ),
    )
    ..registerFactory(
      () => ExchangeRateBloc(
        homeRepository: di(),
      ),
    )
    ..registerFactory(
      () => MovementsBloc(
        transactionsRepository: di(),
      ),
    )
    ..registerLazySingleton<CustomersRemoteDataSource>(
      () => CustomersRemoteDataSourceImpl(
        api: di(),
        apiCallManager: di(),
      ),
    )
    ..registerLazySingleton<CustomersRepository>(
      () => CustomersRepositoryImpl(remoteDataSource: di()),
    )
    ..registerFactory(
      () => CustomersListBloc(
        customersRepository: di(),
      ),
    )
    ..registerFactory(
      () => CustomerDetailsBloc(
        customersRepository: di(),
        transactionsRepository: di(),
      ),
    )
    ..registerFactory(
      () => CustomerSearchBloc(
        customersRepository: di(),
      ),
    )
    ..registerLazySingleton<TransactionsRemoteDataSource>(
      () => TransactionsRemoteDataSourceImpl(
        api: di(),
        apiCallManager: di(),
      ),
    )
    ..registerLazySingleton<TransactionsRepository>(
      () => TransactionsRepositoryImpl(remoteDataSource: di()),
    )
    ..registerLazySingleton<ReportsRemoteDataSource>(
      () => ReportsRemoteDataSourceImpl(
        api: di(),
        apiCallManager: di(),
      ),
    )
    ..registerLazySingleton<ReportsRepository>(
      () => ReportsRepositoryImpl(remoteDataSource: di()),
    )
    ..registerFactory(
      () => ReportsBloc(
        reportsRepository: di(),
      ),
    )
    ..registerLazySingleton<InvoicesRemoteDataSource>(
      () => InvoicesRemoteDataSourceImpl(
        api: di(),
        apiCallManager: di(),
      ),
    )
    ..registerLazySingleton<InvoicesRepository>(
      () => InvoicesRepositoryImpl(remoteDataSource: di()),
    )
    ..registerFactory(
      () => InvoicesBloc(
        invoicesRepository: di(),
      ),
    )
    ..registerFactory(
      () => SettingsBloc(
        authRepository: di(),
      ),
    );

  final appDio = di<AppDio>();
  appDio.onRefreshToken = di<AppManagerBloc>().refreshAccessToken;
  appDio.onSessionExpired = () {
    unawaited(_endExpiredSession());
  };
}

Future<void> _restoreSession() async {
  final bloc = di<AppManagerBloc>();
  final restored = bloc.stream.firstWhere(
    (state) => state is! AppManagerInitial,
  );
  bloc.add(const SessionRestoreRequested());
  await restored;
}

Future<void> _endExpiredSession() async {
  if (_endingSession) return;
  _endingSession = true;

  final bloc = di<AppManagerBloc>();
  try {
    if (!bloc.isClosed) bloc.add(const SessionCleared());
  } catch (error) {
    Logger.logError(error, '_endExpiredSession');
    if (!bloc.isClosed) bloc.add(const SessionCleared());
  } finally {
    _endingSession = false;
  }
}
