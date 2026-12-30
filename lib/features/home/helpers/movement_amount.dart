import 'package:decimal/decimal.dart';

const _arabicIndicDigits = '٠١٢٣٤٥٦٧٨٩';
const _persianDigits = '۰۱۲۳۴۵۶۷۸۹';

/// Turns Arabic and Persian digits into Latin digits. The API accepts both.
String latinDigits(String input) {
  final buffer = StringBuffer();
  for (final rune in input.runes) {
    final char = String.fromCharCode(rune);
    final arabic = _arabicIndicDigits.indexOf(char);
    if (arabic >= 0) {
      buffer.write(arabic);
      continue;
    }
    final persian = _persianDigits.indexOf(char);
    if (persian >= 0) {
      buffer.write(persian);
      continue;
    }
    buffer.write(char);
  }
  return buffer.toString();
}

/// Amount string for `POST /transactions`. Null when missing, not positive,
/// or more than two decimal places.
String? apiAmountFromInput(String raw) {
  final normalized = latinDigits(raw)
      .trim()
      .replaceAll(',', '.')
      .replaceAll('٫', '.');
  if (normalized.isEmpty) return null;
  final value = Decimal.tryParse(normalized);
  if (value == null || value <= Decimal.zero) return null;
  if (value.scale > 2) return null;
  return normalized;
}

/// Hundredths of the entered amount, for display only.
int? hundredthsFromAmount(String raw) {
  final amount = apiAmountFromInput(raw);
  if (amount == null) return null;
  return (Decimal.parse(amount) * Decimal.fromInt(100))
      .round()
      .toBigInt()
      .toInt();
}
