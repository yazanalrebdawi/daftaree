import 'package:dio/dio.dart';
import 'package:daftare/core/network/enums/app_enums.dart';
import 'package:daftare/core/network/exceptions/exceptions.dart';
import 'package:daftare/core/network/failures/failures.dart';
import 'package:daftare/core/network/logger/log.dart';

extension ExceptionToFailure on Exception {
  Failure toFailure([String errorLocation = LogTags.unknown]) {
    final temp = this;
    if (temp is ExceptionBase) {
      return Failure(
        errorCode: temp.code.extractCode,
        message: temp.message,
      );
    } else if (temp is DioException) {
      return Failure.fromException(temp);
    } else {
      return Failure(
        message: 'حدث خطأ، حاول مرة أخرى.',
        errorCode: ExceptionCode.UNKNOWN.extractCode,
      );
    }
  }
}

extension ExceptionCodeEx on ExceptionCode {
  int get extractCode {
    switch (this) {
      case ExceptionCode.PHONE_ALREADY_TAKEN:
        return 9;
      case ExceptionCode.WRONG_EMAIL_PASSWORD:
        return 8;
      case ExceptionCode.CANCELED_BY_USER:
        return 7;
      case ExceptionCode.FIREBASE:
        return 6;
      case ExceptionCode.NO_INTERNET:
        return 5;
      case ExceptionCode.OTPNOTCOMPLETED:
        return 4;
      case ExceptionCode.MISSING_MEDIA:
        return 3;
      case ExceptionCode.UNKNOWN:
        return 0;
      case ExceptionCode.CASH:
        return 1;
      case ExceptionCode.HTTP:
        return 2;
      default:
        return 0;
    }
  }

  String get extractMessage {
    final Map translationMap = {};
    switch (this) {
      case ExceptionCode.PHONE_ALREADY_TAKEN:
        return translationMap['phone_already_taken'] ?? 'رقم الهاتف مستخدم مسبقاً.';
      case ExceptionCode.MISIING_DATA:
        return translationMap[
                'you_need_to_choose_to_choose_some_thing_first'] ??
            'اختر شيئاً أولاً.';
      case ExceptionCode.SAVING_IMAGE_TO_GALLERY:
        return translationMap['saving_image_error'] ??
            'تعذّر حفظ الصورة.';
      case ExceptionCode.DOWNLOADING:
        return translationMap['error_in_downloading'] ??
            'تعذّر تنزيل الصورة.';
      case ExceptionCode.WRONG_EMAIL_PASSWORD:
        return translationMap['wrong_email_password'] ??
            'رقم الهاتف أو كلمة المرور غير صحيحة.';
      case ExceptionCode.CANCELED_BY_USER:
        return translationMap['canceled_by_user'] ??
            'تم إلغاء العملية.';
      case ExceptionCode.WRONG_DATA:
        return translationMap['wrong_data'] ??
            'البيانات ناقصة أو غير صحيحة.';
      case ExceptionCode.USER_NOT_FOUND:
        return translationMap['user_not_found'] ?? 'المستخدم غير موجود.';
      case ExceptionCode.OTPNOTCOMPLETED:
        return translationMap['otp_not_completed'] ??
            'أكمل رمز التحقق أولاً.';
      case ExceptionCode.MAPPING:
        return translationMap['error_in_mapping'] ?? 'خطأ في قراءة البيانات.';
      case ExceptionCode.LOCATION_ACCESS:
        return translationMap['cant_access_location'] ?? '';
      case ExceptionCode.MISSING_MEDIA:
        return translationMap['you_missing_media'] ?? 'الملف غير موجود.';
      case ExceptionCode.CASH:
        return '';
      case ExceptionCode.HTTP:
        return translationMap['failed_in_send_request'] ??
            'تعذّر إرسال الطلب، حاول لاحقاً.';
      case ExceptionCode.NO_INTERNET:
        return translationMap['no_internet_connection'] ??
            'لا يوجد اتصال بالإنترنت.';
      case ExceptionCode.UNKNOWN:
      default:
        return translationMap['unknown'] ?? 'حدث خطأ غير معروف.';
    }
  }
}
