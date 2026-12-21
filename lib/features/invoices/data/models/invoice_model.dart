import 'package:daftare/core/network/converters/decimal_converter.dart';
import 'package:daftare/core/network/json_read.dart';
import 'package:daftare/features/invoices/data/models/invoice_customer_model.dart';
import 'package:daftare/features/invoices/data/models/invoice_item_model.dart';
import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'invoice_model.freezed.dart';

@Freezed(fromJson: true, toJson: false)
class InvoiceModel with _$InvoiceModel {
  const InvoiceModel._();

  const factory InvoiceModel({
    required int id,
    required String number,
    required String status,
    required String statusLabel,
    InvoiceCustomerModel? customer,
    required String currency,
    required String paymentMethod,
    required Decimal total,
    Decimal? totalUsd,
    Decimal? exchangeRate,
    Decimal? remainingUsd,
    int? transactionId,
    required List<InvoiceItemModel> items,
    required DateTime issuedAt,
    DateTime? cancelledAt,
    required DateTime createdAt,
  }) = _InvoiceModel;

  factory InvoiceModel.fromJson(Map<String, dynamic> json) {
    final customer = json['customer'];
    return InvoiceModel(
      id: jsonInt(json['id']),
      number: jsonString(json['number']),
      status: jsonString(json['status']),
      statusLabel: jsonString(json['status_label']),
      customer: customer == null
          ? null
          : InvoiceCustomerModel.fromJson(jsonMap(customer)),
      currency: jsonString(json['currency']),
      paymentMethod: jsonString(json['payment_method']),
      total: decimalFromJson(json['total'] as Object),
      totalUsd: nullableDecimalFromJson(json['total_usd']),
      exchangeRate: nullableDecimalFromJson(json['exchange_rate']),
      remainingUsd: nullableDecimalFromJson(json['remaining_usd']),
      transactionId: jsonIntOrNull(json['transaction_id']),
      items: jsonList(json['items'], InvoiceItemModel.fromJson),
      issuedAt: jsonDate(json['issued_at']),
      cancelledAt: jsonDateOrNull(json['cancelled_at']),
      createdAt: jsonDate(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'number': number,
        'status': status,
        'status_label': statusLabel,
        'customer': customer?.toJson(),
        'currency': currency,
        'payment_method': paymentMethod,
        'total': decimalToJson(total),
        'total_usd': nullableDecimalToJson(totalUsd),
        'exchange_rate': nullableDecimalToJson(exchangeRate),
        'remaining_usd': nullableDecimalToJson(remainingUsd),
        'transaction_id': transactionId,
        'items': [for (final item in items) item.toJson()],
        'issued_at': jsonDateString(issuedAt),
        'cancelled_at': jsonDateStringOrNull(cancelledAt),
        'created_at': jsonDateString(createdAt),
      };
}

_$InvoiceModelImpl _$$InvoiceModelImplFromJson(Map<String, dynamic> json) =>
    InvoiceModel.fromJson(json) as _$InvoiceModelImpl;
