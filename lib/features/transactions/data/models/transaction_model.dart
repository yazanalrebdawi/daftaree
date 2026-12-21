import 'package:daftare/core/network/converters/decimal_converter.dart';
import 'package:daftare/core/network/json_read.dart';
import 'package:daftare/features/customers/data/models/customer_ref_model.dart';
import 'package:daftare/features/transactions/data/models/transaction_invoice_ref_model.dart';
import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'transaction_model.freezed.dart';

@Freezed(fromJson: true, toJson: false)
class TransactionModel with _$TransactionModel {
  const TransactionModel._();

  const factory TransactionModel({
    required int id,
    String? clientUuid,
    required String type,
    required Decimal amount,
    required String currency,
    required Decimal exchangeRate,
    required Decimal amountUsd,
    required String paymentMethod,
    String? category,
    String? categoryLabel,
    CustomerRefModel? customer,
    TransactionInvoiceRefModel? invoice,
    String? description,
    String? rawInput,
    required DateTime occurredAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _TransactionModel;

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    final customer = json['customer'];
    final invoice = json['invoice'];
    return TransactionModel(
      id: jsonInt(json['id']),
      clientUuid: jsonStringOrNull(json['client_uuid']),
      type: jsonString(json['type']),
      amount: decimalFromJson(json['amount'] as Object),
      currency: jsonString(json['currency']),
      exchangeRate: decimalFromJson(json['exchange_rate'] as Object),
      amountUsd: decimalFromJson(json['amount_usd'] as Object),
      paymentMethod: jsonString(json['payment_method']),
      category: jsonStringOrNull(json['category']),
      categoryLabel: jsonStringOrNull(json['category_label']),
      customer:
          customer == null ? null : CustomerRefModel.fromJson(jsonMap(customer)),
      invoice: invoice == null
          ? null
          : TransactionInvoiceRefModel.fromJson(jsonMap(invoice)),
      description: jsonStringOrNull(json['description']),
      rawInput: jsonStringOrNull(json['raw_input']),
      occurredAt: jsonDate(json['occurred_at']),
      createdAt: jsonDate(json['created_at']),
      updatedAt: jsonDate(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'client_uuid': clientUuid,
        'type': type,
        'amount': decimalToJson(amount),
        'currency': currency,
        'exchange_rate': decimalToJson(exchangeRate),
        'amount_usd': decimalToJson(amountUsd),
        'payment_method': paymentMethod,
        'category': category,
        'category_label': categoryLabel,
        'customer': customer?.toJson(),
        'invoice': invoice?.toJson(),
        'description': description,
        'raw_input': rawInput,
        'occurred_at': jsonDateString(occurredAt),
        'created_at': jsonDateString(createdAt),
        'updated_at': jsonDateString(updatedAt),
      };
}

_$TransactionModelImpl _$$TransactionModelImplFromJson(
  Map<String, dynamic> json,
) =>
    TransactionModel.fromJson(json) as _$TransactionModelImpl;
