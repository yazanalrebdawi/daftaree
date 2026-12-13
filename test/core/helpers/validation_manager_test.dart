import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/helpers/validation_manager.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('validatePhone', () {
    test('rejects an empty value', () {
      expect(ValidationManager.validatePhone(null), AppStrings.phoneRequired);
      expect(ValidationManager.validatePhone(''), AppStrings.phoneRequired);
      expect(ValidationManager.validatePhone('   '), AppStrings.phoneRequired);
    });

    test('accepts a Syrian mobile with or without +963', () {
      expect(ValidationManager.validatePhone('912345678'), isNull);
      expect(ValidationManager.validatePhone('0912345678'), isNull);
      expect(ValidationManager.validatePhone('0912 345 678'), isNull);
      expect(ValidationManager.validatePhone('+963912345678'), isNull);
      expect(ValidationManager.validatePhone('٠٩١٢ ٣٤٥ ٦٧٨'), isNull);
      expect(ValidationManager.validatePhone('۰۹۱۲۳۴۵۶۷۸'), isNull);
      expect(ValidationManager.validatePhone('0912٣٤٥678'), isNull);
    });

    test('rejects a short, long, or non-mobile number', () {
      expect(
        ValidationManager.validatePhone('091234567'),
        AppStrings.phoneInvalid,
      );
      expect(
        ValidationManager.validatePhone('09123456789'),
        AppStrings.phoneInvalid,
      );
      expect(
        ValidationManager.validatePhone('0812345678'),
        AppStrings.phoneInvalid,
      );
      expect(
        ValidationManager.validatePhone('09ab345678'),
        AppStrings.phoneInvalid,
      );
    });
  });

  group('validateOptionalPhone', () {
    test('allows an empty value and still checks a filled one', () {
      expect(ValidationManager.validateOptionalPhone(null), isNull);
      expect(ValidationManager.validateOptionalPhone(''), isNull);
      expect(ValidationManager.validateOptionalPhone('0912345678'), isNull);
      expect(
        ValidationManager.validateOptionalPhone('123'),
        AppStrings.phoneInvalid,
      );
    });
  });

  group('validatePassword', () {
    test('requires at least 8 characters', () {
      expect(
        ValidationManager.validatePassword(null),
        AppStrings.passwordRequired,
      );
      expect(
        ValidationManager.validatePassword('short'),
        AppStrings.passwordTooShort,
      );
      expect(ValidationManager.validatePassword('12345678'), isNull);
    });
  });

  group('validatePasswordConfirmation', () {
    test('requires a matching confirmation', () {
      expect(
        ValidationManager.validatePasswordConfirmation(null, '12345678'),
        AppStrings.passwordConfirmRequired,
      );
      expect(
        ValidationManager.validatePasswordConfirmation('12345679', '12345678'),
        AppStrings.passwordMismatch,
      );
      expect(
        ValidationManager.validatePasswordConfirmation('12345678', '12345678'),
        isNull,
      );
    });
  });

  group('validateShopName', () {
    test('requires a non-blank name', () {
      expect(
        ValidationManager.validateShopName('   '),
        AppStrings.shopNameRequired,
      );
      expect(ValidationManager.validateShopName('دكان أبو أحمد'), isNull);
    });
  });

  group('isPhoneComplete', () {
    test('is true only for a full Syrian mobile number', () {
      expect(ValidationManager.isPhoneComplete('912345678'), isTrue);
      expect(ValidationManager.isPhoneComplete('+963 912 345 678'), isTrue);
      expect(ValidationManager.isPhoneComplete('0912 345 678'), isTrue);
      expect(ValidationManager.isPhoneComplete('091234567'), isFalse);
      expect(ValidationManager.isPhoneComplete(null), isFalse);
    });
  });
}
