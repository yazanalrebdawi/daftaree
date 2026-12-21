import 'package:daftare/core/network/json_read.dart';
import 'package:daftare/features/invoices/data/models/invoice_model.dart';
import 'package:daftare/features/invoices/data/models/shop_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'cancel_invoice_model.freezed.dart';

@Freezed(fromJson: true, toJson: false)
class CancelInvoiceModel with _$CancelInvoiceModel {
  const CancelInvoiceModel._();

  const factory CancelInvoiceModel({
    required String message,
    required InvoiceModel invoice,
    required ShopModel shop,
  }) = _CancelInvoiceModel;

  factory CancelInvoiceModel.fromJson(Map<String, dynamic> json) =>
      CancelInvoiceModel(
        message: jsonString(json['message']),
        invoice: InvoiceModel.fromJson(jsonMap(json['invoice'])),
        shop: ShopModel.fromJson(jsonMap(json['shop'])),
      );

  Map<String, dynamic> toJson() => {
        'message': message,
        'invoice': invoice.toJson(),
        'shop': shop.toJson(),
      };
}

_$CancelInvoiceModelImpl _$$CancelInvoiceModelImplFromJson(
  Map<String, dynamic> json,
) =>
    CancelInvoiceModel.fromJson(json) as _$CancelInvoiceModelImpl;
