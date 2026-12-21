import 'package:decimal/decimal.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/helpers/usd_formatter.dart';
import 'package:daftare/features/home/helpers/movement_choices.dart';
import 'package:daftare/features/home/helpers/transaction_view.dart';
import 'package:daftare/features/transactions/data/models/transaction_model.dart';

/// Formats a US-cent amount that may be negative, such as "+ $120.00" or "− $25.00".
String formatSignedUsd(int cents) {
  if (cents == 0) return formatUsd(0);
  final sign = cents > 0 ? '+' : AppStrings.minusSign;
  return '$sign ${formatUsd(cents.abs())}';
}

/// Formats the rate as "1 USD = 14,500 SYP".
String formatExchangeRateAmount(Decimal sypPerUsd) =>
    formatExchangeRate(sypPerUsd.round().toBigInt().toInt());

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

/// Clock time on the rate history list, such as "10:30".
String formatExchangeRateClock(DateTime at) {
  final hour = at.hour.toString().padLeft(2, '0');
  final minute = at.minute.toString().padLeft(2, '0');
  return '$hour:$minute';
}

/// Date under a history time: "اليوم" or "الاثنين 23 تشرين الثاني".
String formatExchangeRateHistoryDate(DateTime date, DateTime now) {
  final day = DateTime(date.year, date.month, date.day);
  final today = DateTime(now.year, now.month, now.day);
  if (day == today) return AppStrings.lastMovementToday;
  return '${AppStrings.weekdays[day.weekday - 1]} ${day.day} ${AppStrings.months[day.month - 1]}';
}

/// Formats a time of day as "10:30 صباحًا" or "1:40 مساءً".
String formatMovementTime(DateTime at) {
  final hour12 = at.hour % 12 == 0 ? 12 : at.hour % 12;
  final minute = at.minute.toString().padLeft(2, '0');
  final period = at.hour < 12 ? AppStrings.timeMorning : AppStrings.timeEvening;

  return '$hour12:$minute $period';
}

/// "اليوم السبت 28 تشرين الثاني" when [date] is today, otherwise the weekday and date.
String formatMovementDate(DateTime date, DateTime now) {
  final day = DateTime(date.year, date.month, date.day);
  final today = DateTime(now.year, now.month, now.day);
  final label =
      '${AppStrings.weekdays[day.weekday - 1]} ${day.day} ${AppStrings.months[day.month - 1]}';
  if (day == today) return '${AppStrings.lastMovementToday} $label';
  return label;
}

/// Day heading on the full list: "اليوم، السبت 28 تشرين الثاني" or "أمس، ...".
String formatMovementDayHeading(DateTime date, DateTime now) {
  final day = DateTime(date.year, date.month, date.day);
  final today = DateTime(now.year, now.month, now.day);
  final yesterday = today.subtract(const Duration(days: 1));
  final label =
      '${AppStrings.weekdays[day.weekday - 1]} ${day.day} ${AppStrings.months[day.month - 1]}';
  if (day == today) return '${AppStrings.lastMovementToday}، $label';
  if (day == yesterday) return '${AppStrings.lastMovementYesterday}، $label';
  return label;
}

/// Short date for a filter field, such as "28 تشرين الثاني".
String formatFilterDate(DateTime date) =>
    '${date.day} ${AppStrings.months[date.month - 1]}';

String movementTypeLabel(MovementType type) => switch (type) {
      MovementType.income => AppStrings.movementTypeIncome,
      MovementType.expense => AppStrings.movementTypeExpense,
      MovementType.customerPayment => AppStrings.movementTypeCustomerPayment,
    };

/// US cents stored on the movement from the amount the user typed.
int usdCentsFromEntry({
  required int enteredHundredths,
  required MovementCurrency currency,
  required int? sypPerUsd,
}) {
  if (currency != MovementCurrency.syp || sypPerUsd == null || sypPerUsd <= 0) {
    return enteredHundredths;
  }
  return (enteredHundredths / sypPerUsd).round();
}

/// Grouped Syrian pounds from hundredths, such as "1,232,500".
String formatSypGrouped(int hundredths) {
  final whole = hundredths.abs() ~/ 100;
  final fraction = hundredths.abs() % 100;
  final digits = whole.toString();
  final grouped = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) grouped.write(',');
    grouped.write(digits[i]);
  }
  if (fraction == 0) return grouped.toString();
  return '$grouped.${fraction.toString().padLeft(2, '0')}';
}

/// The amount line on the details screen, in the currency the user entered.
class MovementAmountView {
  const MovementAmountView({
    required this.signedAmount,
    this.unit,
    this.equivalent,
  });

  final String signedAmount;
  final String? unit;
  final String? equivalent;
}

MovementAmountView movementAmountView(TransactionModel movement) {
  final type = movementTypeFromCode(movement.type);
  final sign = type == MovementType.expense ? AppStrings.minusSign : '+';
  final entered = transactionEnteredHundredths(movement);
  if (movementCurrencyFromCode(movement.currency) == MovementCurrency.syp) {
    return MovementAmountView(
      signedAmount: '$sign ${formatSypGrouped(entered)}',
      unit: AppStrings.sypShort,
      equivalent: '= ${formatUsdAmount(movement.amountUsd)}',
    );
  }
  final rate = transactionRateSyp(movement);
  return MovementAmountView(
    signedAmount: '$sign ${formatUsd(entered)}',
    equivalent: rate == null
        ? null
        : '= ${formatSypGrouped(entered * rate)} ${AppStrings.sypShort}',
  );
}

/// "السبت 28 تشرين الثاني · 10:30 صباحًا".
String formatMovementDetailsDate(DateTime date) {
  final label =
      '${AppStrings.weekdays[date.weekday - 1]} ${date.day} ${AppStrings.months[date.month - 1]}';
  return '$label · ${formatMovementTime(date)}';
}

String paymentMethodLabel(PaymentMethod method) => switch (method) {
      PaymentMethod.cash => AppStrings.paymentCash,
      PaymentMethod.credit => AppStrings.paymentCredit,
    };
