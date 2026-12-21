import 'package:daftare/core/network/json_read.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'transaction_invoice_ref_model.freezed.dart';

@Freezed(fromJson: true, toJson: false)
class TransactionInvoiceRefModel with _$TransactionInvoiceRefModel {
  const TransactionInvoiceRefModel._();

  const factory TransactionInvoiceRefModel({
    required int id,
    required String number,
  }) = _TransactionInvoiceRefModel;

  factory TransactionInvoiceRefModel.fromJson(Map<String, dynamic> json) =>
      TransactionInvoiceRefModel(
        id: jsonInt(json['id']),
        number: jsonString(json['number']),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'number': number,
      };
}

_$TransactionInvoiceRefModelImpl _$$TransactionInvoiceRefModelImplFromJson(
  Map<String, dynamic> json,
) =>
    TransactionInvoiceRefModel.fromJson(json) as _$TransactionInvoiceRefModelImpl;
