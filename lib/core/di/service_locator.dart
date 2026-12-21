import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:daftare/core/network/network.dart';
import 'package:daftare/core/network/network/api/api_call_manager.dart';
import 'package:daftare/core/network/network/app_dio.dart';
import 'package:daftare/core/store/app_cash_keys.dart';
import 'package:daftare/core/store/secure_storage_service.dart';
import 'package:daftare/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:daftare/features/auth/data/datasources/auth_remote_data_source_impl.dart';
import 'package:daftare/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:daftare/features/auth/domain/repositories/auth_repository.dart';
import 'package:daftare/features/customers/data/datasources/customers_remote_data_source.dart';
import 'package:daftare/features/customers/data/datasources/customers_remote_data_source_impl.dart';
import 'package:daftare/features/customers/data/repositories/customers_repository_impl.dart';
import 'package:daftare/features/customers/domain/repositories/customers_repository.dart';
import 'package:daftare/features/home/data/datasources/home_remote_data_source.dart';
import 'package:daftare/features/home/data/datasources/home_remote_data_source_impl.dart';
import 'package:daftare/features/home/data/repositories/home_repository_impl.dart';
import 'package:daftare/features/home/domain/repositories/home_repository.dart';
import 'package:daftare/features/invoices/data/datasources/invoices_remote_data_source.dart';
import 'package:daftare/features/invoices/data/datasources/invoices_remote_data_source_impl.dart';
import 'package:daftare/features/invoices/data/repositories/invoices_repository_impl.dart';
import 'package:daftare/features/invoices/domain/repositories/invoices_repository.dart';
import 'package:daftare/features/reports/data/datasources/reports_remote_data_source.dart';
import 'package:daftare/features/reports/data/datasources/reports_remote_data_source_impl.dart';
import 'package:daftare/features/reports/data/repositories/reports_repository_impl.dart';
import 'package:daftare/features/reports/domain/repositories/reports_repository.dart';
import 'package:daftare/features/transactions/data/datasources/transactions_remote_data_source.dart';
import 'package:daftare/features/transactions/data/datasources/transactions_remote_data_source_impl.dart';
import 'package:daftare/features/transactions/data/repositories/transactions_repository_impl.dart';
import 'package:daftare/features/transactions/domain/repositories/transactions_repository.dart';

final di = GetIt.instance;

const _authApiName = 'authApi';

Future<void> initDependencyInjection() async {
  await _initNetworkDependencies();
  _initFeatureDependencies();
  await _restoreStoredToken();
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
    ..registerLazySingleton<APICallManager>(() => APICallManagerImpl());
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
      () => AuthRepositoryImpl(
        remoteDataSource: di(),
        secureStorage: di(),
        appDio: di(),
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
    ..registerLazySingleton<CustomersRemoteDataSource>(
      () => CustomersRemoteDataSourceImpl(
        api: di(),
        apiCallManager: di(),
      ),
    )
    ..registerLazySingleton<CustomersRepository>(
      () => CustomersRepositoryImpl(remoteDataSource: di()),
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
    ..registerLazySingleton<InvoicesRemoteDataSource>(
      () => InvoicesRemoteDataSourceImpl(
        api: di(),
        apiCallManager: di(),
      ),
    )
    ..registerLazySingleton<InvoicesRepository>(
      () => InvoicesRepositoryImpl(remoteDataSource: di()),
    );
}

Future<void> _restoreStoredToken() async {
  final token = await di<SecureStorageService>().read(AppCashKeys.accessToken);
  if (token == null || token.isEmpty) return;
  di<AppDio>().addTokenToHeader(token);
}
