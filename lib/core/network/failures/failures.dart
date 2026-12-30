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

  // Shown to the user, so Arabic (the server's own messages are Arabic too).
  static const String _slowConnection =
      'الاتصال بطيء أو مقطوع، حاول مرة أخرى.';
  static const String _noConnection =
      'تعذّر الاتصال بالخادم، تحقق من اتصالك بالإنترنت.';
  static const String _generic = 'حدث خطأ، حاول مرة أخرى.';
  static const String _server = 'حدث خطأ في الخادم، حاول لاحقاً.';
  static const String _cancelled = 'تم إلغاء الطلب.';

  factory Failure.fromException(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const Failure(message: _slowConnection);
      case DioExceptionType.badCertificate:
        return const Failure(message: _noConnection);
      case DioExceptionType.badResponse:
        final data = e.response?.data;
        final status = e.response?.statusCode ?? 0;
        // 4xx: the server's Arabic message (validation, 422 rules, 429...).
        // 5xx: the server's message if it sent one, else a general one.
        final message = _extractErrorMessage(data) ??
            (status >= 500 ? _server : _generic);
        return Failure(message: message, errorCode: status);
      case DioExceptionType.cancel:
        return const Failure(
          message: _cancelled,
          errorCode: userCancellationCode,
        );
      case DioExceptionType.connectionError:
        return const Failure(message: _noConnection);
      case DioExceptionType.unknown:
      case DioExceptionType.transformTimeout:
        return const Failure(message: _generic);
    }
  }
}
