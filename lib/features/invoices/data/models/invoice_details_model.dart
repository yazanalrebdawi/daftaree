import 'package:daftare/core/network/json_read.dart';
import 'package:daftare/features/invoices/data/models/invoice_model.dart';
import 'package:daftare/features/invoices/data/models/shop_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'invoice_details_model.freezed.dart';

@Freezed(fromJson: true, toJson: false)
class InvoiceDetailsModel with _$InvoiceDetailsModel {
  const InvoiceDetailsModel._();

  const factory InvoiceDetailsModel({
    required InvoiceModel invoice,
    required ShopModel shop,
  }) = _InvoiceDetailsModel;

  factory InvoiceDetailsModel.fromJson(Map<String, dynamic> json) =>
      InvoiceDetailsModel(
        invoice: InvoiceModel.fromJson(jsonMap(json['invoice'])),
        shop: ShopModel.fromJson(jsonMap(json['shop'])),
      );

  Map<String, dynamic> toJson() => {
        'invoice': invoice.toJson(),
        'shop': shop.toJson(),
      };
}

_$InvoiceDetailsModelImpl _$$InvoiceDetailsModelImplFromJson(
  Map<String, dynamic> json,
) =>
    InvoiceDetailsModel.fromJson(json) as _$InvoiceDetailsModelImpl;
