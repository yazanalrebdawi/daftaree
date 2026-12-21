import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:daftare/core/network/network.dart';
import 'package:daftare/core/network/network/api/api_call_manager.dart';
import 'package:daftare/core/network/network/app_dio.dart';
import 'package:daftare/core/store/secure_storage_service.dart';

final di = GetIt.instance;

const _authApiName = 'authApi';

Future<void> initDependencyInjection() async {
  await _initNetworkDependencies();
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
