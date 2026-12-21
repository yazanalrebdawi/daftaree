import 'package:decimal/decimal.dart';

/// Parses a money or rate value that the API sends as a string.
Decimal decimalFromJson(Object json) => Decimal.parse(json.toString());

Decimal? nullableDecimalFromJson(Object? json) {
  if (json == null) return null;
  return Decimal.parse(json.toString());
}

String decimalToJson(Decimal value) => value.toString();

String? nullableDecimalToJson(Decimal? value) => value?.toString();
