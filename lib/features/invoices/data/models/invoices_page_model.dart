import 'package:daftare/core/network/json_read.dart';
import 'package:daftare/features/invoices/data/models/invoice_model.dart';
import 'package:daftare/features/invoices/data/models/invoices_summary_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'invoices_page_model.freezed.dart';

@Freezed(fromJson: true, toJson: false)
class InvoicesPageModel with _$InvoicesPageModel {
  const InvoicesPageModel._();

  const factory InvoicesPageModel({
    required List<InvoiceModel> data,
    required InvoicesSummaryModel summary,
    @Default(0) int total,
    @Default(1) int currentPage,
    @Default(1) int lastPage,
  }) = _InvoicesPageModel;

  factory InvoicesPageModel.fromJson(Map<String, dynamic> json) =>
      InvoicesPageModel(
        data: jsonList(json['data'], InvoiceModel.fromJson),
        summary: InvoicesSummaryModel.fromJson(jsonMap(json['summary'])),
      );

  Map<String, dynamic> toJson() => {
        'data': [for (final invoice in data) invoice.toJson()],
        'summary': summary.toJson(),
      };
}

_$InvoicesPageModelImpl _$$InvoicesPageModelImplFromJson(
  Map<String, dynamic> json,
) =>
    InvoicesPageModel.fromJson(json) as _$InvoicesPageModelImpl;
