import 'package:daftare/core/network/converters/decimal_converter.dart';
import 'package:daftare/core/network/json_read.dart';
import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'parse_result_model.freezed.dart';

@Freezed(fromJson: true, toJson: false)
class ParseResultModel with _$ParseResultModel {
  const ParseResultModel._();

  const factory ParseResultModel({
    String? type,
    Decimal? amount,
    required String currency,
    required String paymentMethod,
    String? category,
    String? description,
    String? customerName,
    int? customerId,
    DateTime? occurredAt,
    required String confidence,
    required List<String> missingFields,
  }) = _ParseResultModel;

  factory ParseResultModel.fromJson(Map<String, dynamic> json) =>
      ParseResultModel(
        type: jsonStringOrNull(json['type']),
        amount: nullableDecimalFromJson(json['amount']),
        currency: jsonString(json['currency']),
        paymentMethod: jsonString(json['payment_method']),
        category: jsonStringOrNull(json['category']),
        description: jsonStringOrNull(json['description']),
        customerName: jsonStringOrNull(json['customer_name']),
        customerId: jsonIntOrNull(json['customer_id']),
        occurredAt: jsonDateOrNull(json['occurred_at']),
        confidence: jsonString(json['confidence']),
        missingFields: jsonStringList(json['missing_fields']),
      );

  Map<String, dynamic> toJson() => {
        'type': type,
        'amount': nullableDecimalToJson(amount),
        'currency': currency,
        'payment_method': paymentMethod,
        'category': category,
        'description': description,
        'customer_name': customerName,
        'customer_id': customerId,
        'occurred_at': jsonDateStringOrNull(occurredAt),
        'confidence': confidence,
        'missing_fields': missingFields,
      };
}

_$ParseResultModelImpl _$$ParseResultModelImplFromJson(
  Map<String, dynamic> json,
) =>
    ParseResultModel.fromJson(json) as _$ParseResultModelImpl;
