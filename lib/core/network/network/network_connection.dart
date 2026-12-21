import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:daftare/core/network/enums/app_enums.dart';
import 'package:daftare/core/network/exceptions/exceptions.dart';
import 'package:daftare/core/network/extensions/exception_extension.dart';

abstract class NetworkConnection {
  Stream<bool> get onConnectivityChanged;
  Future<bool> hasInternetConnection();
}

bool _isLinkConnected(List<ConnectivityResult> results) {
  if (results.isEmpty) return false;
  return results.any((r) => r != ConnectivityResult.none);
}

class NetworkConnectionImpl implements NetworkConnection {
  NetworkConnectionImpl() : _connectivity = Connectivity() {
    _reachabilityDio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 3),
        receiveTimeout: const Duration(seconds: 3),
        sendTimeout: const Duration(seconds: 3),
        responseType: ResponseType.plain,
        validateStatus: (status) => status != null,
      ),
    );
  }

  final Connectivity _connectivity;
  late final Dio _reachabilityDio;

  @override
  Stream<bool> get onConnectivityChanged =>
      _connectivity.onConnectivityChanged.asyncMap((_) => hasInternetConnection());

  @override
  Future<bool> hasInternetConnection() async {
    try {
      final results = await _connectivity.checkConnectivity();
      if (!_isLinkConnected(results)) {
        return false;
      }
      return await _hasHttpReachability();
    } on Exception {
      throw ConnectionToInternetException(
        message: ExceptionCode.NO_INTERNET.extractMessage,
        code: ExceptionCode.NO_INTERNET,
      );
    }
  }

  Future<bool> _hasHttpReachability() async {
    try {
      final response = await _reachabilityDio.get<void>(
        'https://www.gstatic.com/generate_204',
      );
      return response.statusCode != null;
    } on Object {
      return false;
    }
  }
}
