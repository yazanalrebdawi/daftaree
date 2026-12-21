import 'package:daftare/core/network/converters/decimal_converter.dart';
import 'package:daftare/core/network/json_read.dart';
import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'invoice_item_model.freezed.dart';

@Freezed(fromJson: true, toJson: false)
class InvoiceItemModel with _$InvoiceItemModel {
  const InvoiceItemModel._();

  const factory InvoiceItemModel({
    required int id,
    required String description,
    required Decimal quantity,
    required Decimal unitPrice,
    required Decimal lineTotal,
  }) = _InvoiceItemModel;

  factory InvoiceItemModel.fromJson(Map<String, dynamic> json) =>
      InvoiceItemModel(
        id: jsonInt(json['id']),
        description: jsonString(json['description']),
        quantity: decimalFromJson(json['quantity'] as Object),
        unitPrice: decimalFromJson(json['unit_price'] as Object),
        lineTotal: decimalFromJson(json['line_total'] as Object),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'description': description,
        'quantity': decimalToJson(quantity),
        'unit_price': decimalToJson(unitPrice),
        'line_total': decimalToJson(lineTotal),
      };
}

_$InvoiceItemModelImpl _$$InvoiceItemModelImplFromJson(
  Map<String, dynamic> json,
) =>
    InvoiceItemModel.fromJson(json) as _$InvoiceItemModelImpl;
