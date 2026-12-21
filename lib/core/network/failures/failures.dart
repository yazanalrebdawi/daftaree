import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';

String? _extractErrorMessage(dynamic data) {
  if (data == null || data is! Map) return null;

  final message = data['message'];
  if (message is String && message.trim().isNotEmpty) {
    return message;
  }

  final error = data['error'];
  if (error is Map) {
    final nestedMessage = error['message'];
    if (nestedMessage is String && nestedMessage.trim().isNotEmpty) {
      return nestedMessage;
    }
  }
  if (error is String && error.trim().isNotEmpty) {
    return error;
  }

  return null;
}

class Failure extends Equatable {
  final String message;
  final int? errorCode;
  static const int userCancellationCode = -1;

  const Failure({
    required this.message,
    this.errorCode,
  });

  bool get isUserCancellation => errorCode == userCancellationCode;

  @override
  List<Object?> get props => [message, errorCode];

  factory Failure.fromException(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return const Failure(message: 'Internet error');
      case DioExceptionType.sendTimeout:
        return const Failure(message: 'Internet error');
      case DioExceptionType.receiveTimeout:
        return const Failure(message: 'Internet error');
      case DioExceptionType.badCertificate:
        return const Failure(message: 'Internet error');
      case DioExceptionType.badResponse:
        final data = e.response?.data;
        final String message;
        if (e.response!.statusCode! >= 400 && e.response!.statusCode! <= 500) {
          message = _extractErrorMessage(data) ?? 'Error happened, Try again';
        } else if (e.response!.statusCode! >= 500) {
          message = _extractErrorMessage(data) ?? 'Server error';
        } else {
          message = 'Error happened, Try again';
        }
        return Failure(message: message);
      case DioExceptionType.cancel:
        return const Failure(
          message: 'Error by user cancellation',
          errorCode: userCancellationCode,
        );
      case DioExceptionType.connectionError:
        return const Failure(message: 'Check Your Internet');
      case DioExceptionType.unknown:
      case DioExceptionType.transformTimeout:
        return const Failure(message: 'Error happened, Try again');
    }
  }
}
