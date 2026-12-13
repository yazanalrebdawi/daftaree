import 'package:daftare/core/constants/app_strings.dart';

/// Field checks for phone, password, and shop name.
///
/// The +963 prefix is fixed on the field. The number itself is 9 digits.
/// A leading 0 or a pasted +963 code is stripped before the length check.
/// Arabic-Indic and Persian digits are accepted and checked as Latin digits.
abstract final class ValidationManager {
  static const String dialCode = '+963';
  static const int nationalPhoneLength = 9;
  static const int phoneMaxLength = nationalPhoneLength;
  static const int passwordMinLength = 8;

  static const int _asciiDigitZero = 0x30;
  static const int _arabicIndicDigitZero = 0x0660;
  static const int _persianDigitZero = 0x06F0;
  static const int _digitsPerScript = 10;

  static String? validatePhone(String? value) {
    if (_isBlank(value)) return AppStrings.phoneRequired;
    if (!_hasNationalLength(value)) return AppStrings.phoneInvalid;
    return null;
  }

  /// Empty is allowed. A filled value must still be 9 digits.
  static String? validateOptionalPhone(String? value) {
    if (_isBlank(value)) return null;
    if (!_hasNationalLength(value)) return AppStrings.phoneInvalid;
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) return AppStrings.passwordRequired;
    if (value.length < passwordMinLength) return AppStrings.passwordTooShort;
    return null;
  }

  static String? validatePasswordConfirmation(String? value, String password) {
    if (value == null || value.isEmpty) {
      return AppStrings.passwordConfirmRequired;
    }
    if (value != password) return AppStrings.passwordMismatch;
    return null;
  }

  static String? validateShopName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppStrings.shopNameRequired;
    }
    return null;
  }

  static bool isPhoneComplete(String? value) => _hasNationalLength(value);

  static bool _hasNationalLength(String? value) =>
      nationalDigits(value).length == nationalPhoneLength;

  /// Digits of the mobile number after +963, without a leading 0.
  static String nationalDigits(String? value) {
    var digits = _asciiDigits(value);
    if (digits.startsWith('00963')) {
      digits = digits.substring(5);
    } else if (digits.startsWith('963') &&
        digits.length > nationalPhoneLength) {
      digits = digits.substring(3);
    }
    if (digits.startsWith('0')) digits = digits.substring(1);
    return digits;
  }

  static bool _isBlank(String? value) => value == null || value.trim().isEmpty;

  static String _asciiDigits(String? value) {
    final buffer = StringBuffer();
    for (final char in (value ?? '').runes) {
      final ascii = _toAsciiDigit(char);
      final isDigit = ascii >= _asciiDigitZero &&
          ascii < _asciiDigitZero + _digitsPerScript;
      if (isDigit) buffer.writeCharCode(ascii);
    }
    return buffer.toString();
  }

  static int _toAsciiDigit(int char) {
    for (final zero in [_arabicIndicDigitZero, _persianDigitZero]) {
      if (_isDigitRun(char, zero)) return _asciiDigitZero + (char - zero);
    }
    return char;
  }

  static bool _isDigitRun(int char, int zero) =>
      char >= zero && char < zero + _digitsPerScript;
}
