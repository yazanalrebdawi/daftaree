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
    // Set without editing code:
    //   flutter run --dart-define=API_URL=http://192.168.1.5:8000/api/
    // Default 10.0.2.2 = the PC from inside the Android emulator.
    baseUrl: String.fromEnvironment(
      'API_URL',
      defaultValue: 'http://10.0.2.2:8000/api/',
    ),
    timeout: Duration(seconds: 30),
    enableLogging: kDebugMode,
  );

  static const Map<String, dynamic> defaultHeaders = {
    'Accept': 'application/json',
    'Content-Type': 'application/json',
  };
}
