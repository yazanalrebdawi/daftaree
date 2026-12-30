import 'package:decimal/decimal.dart';

/// Reads a JSON object that Dio may decode as `Map<dynamic, dynamic>`.
Map<String, dynamic> jsonMap(Object? value) =>
    Map<String, dynamic>.from(value as Map);

int jsonInt(Object? value) => (value as num).toInt();

int? jsonIntOrNull(Object? value) =>
    value == null ? null : (value as num).toInt();

String jsonString(Object? value) => value as String;

String? jsonStringOrNull(Object? value) => value as String?;

bool jsonBool(Object? value) => value as bool;

DateTime jsonDate(Object? value) => DateTime.parse(value as String).toLocal();

DateTime? jsonDateOrNull(Object? value) =>
    value == null ? null : DateTime.parse(value as String).toLocal();

Decimal jsonDecimal(Object? value) => Decimal.parse(value.toString());

Decimal? jsonDecimalOrNull(Object? value) =>
    value == null ? null : Decimal.parse(value.toString());

List<T> jsonList<T>(
  Object? value,
  T Function(Map<String, dynamic> json) parse,
) =>
    (value as List<dynamic>)
        .map((item) => parse(jsonMap(item)))
        .toList();

List<String> jsonStringList(Object? value) =>
    (value as List<dynamic>).map((item) => item as String).toList();

String jsonDateString(DateTime value) => value.toUtc().toIso8601String();

String? jsonDateStringOrNull(DateTime? value) =>
    value == null ? null : jsonDateString(value);
