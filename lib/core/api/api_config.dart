import 'package:flutter/foundation.dart';

class ApiConfig {
  const ApiConfig({
    required this.baseUrl,
    required this.timeout,
    required this.enableLogging,
  });

  final String baseUrl;
  final Duration timeout;
  final bool enableLogging;

  static const ApiConfig current = ApiConfig(
    baseUrl: 'http://10.0.2.2:8000/api/',
    timeout: Duration(seconds: 30),
    enableLogging: kDebugMode,
  );

  static const Map<String, dynamic> defaultHeaders = {
    'Accept': 'application/json',
    'Content-Type': 'application/json',
  };
}
