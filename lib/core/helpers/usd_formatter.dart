import 'package:decimal/decimal.dart';

/// US cents for a dollar amount, rounded to the nearest cent.
int usdCentsFromDecimal(Decimal amount) =>
    (amount * Decimal.fromInt(100)).round().toBigInt().toInt();

/// Formats a dollar amount as "$1,450.00".
String formatUsdAmount(Decimal amount) =>
    formatUsd(usdCentsFromDecimal(amount).abs());

/// Formats a non-negative amount stored in US cents as "$1,450.00".
String formatUsd(int cents) {
  final whole = (cents ~/ 100).toString();
  final fraction = (cents % 100).toString().padLeft(2, '0');

  final grouped = StringBuffer();
  for (var i = 0; i < whole.length; i++) {
    if (i > 0 && (whole.length - i) % 3 == 0) grouped.write(',');
    grouped.write(whole[i]);
  }

  return '\$$grouped.$fraction';
}
