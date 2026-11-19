import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/helpers/usd_formatter.dart';
import 'package:daftare/features/home/domain/entities/movement.dart';

/// Formats a US-cent amount that may be negative, such as "+ $120.00" or "− $25.00".
String formatSignedUsd(int cents) {
  if (cents == 0) return formatUsd(0);
  final sign = cents > 0 ? '+' : AppStrings.minusSign;
  return '$sign ${formatUsd(cents.abs())}';
}

/// Formats the rate as "1 USD = 14,500 SYP".
String formatExchangeRate(int sypPerUsd) {
  final digits = sypPerUsd.toString();
  final grouped = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) grouped.write(',');
    grouped.write(digits[i]);
  }

  return '1 ${AppStrings.usdCode} = $grouped ${AppStrings.sypCode}';
}

/// Formats a time of day as "10:30 صباحًا" or "1:40 مساءً".
String formatMovementTime(DateTime at) {
  final hour12 = at.hour % 12 == 0 ? 12 : at.hour % 12;
  final minute = at.minute.toString().padLeft(2, '0');
  final period = at.hour < 12 ? AppStrings.timeMorning : AppStrings.timeEvening;

  return '$hour12:$minute $period';
}

String paymentMethodLabel(PaymentMethod method) => switch (method) {
      PaymentMethod.cash => AppStrings.paymentCash,
      PaymentMethod.credit => AppStrings.paymentCredit,
    };
