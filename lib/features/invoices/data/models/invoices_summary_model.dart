import 'package:daftare/core/network/json_read.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'invoices_summary_model.freezed.dart';

@Freezed(fromJson: true, toJson: false)
class InvoicesSummaryModel with _$InvoicesSummaryModel {
  const InvoicesSummaryModel._();

  const factory InvoicesSummaryModel({
    required int invoicesCount,
    required int paidCount,
    required int partialCount,
    required int unpaidCount,
    required int cancelledCount,
  }) = _InvoicesSummaryModel;

  factory InvoicesSummaryModel.fromJson(Map<String, dynamic> json) =>
      InvoicesSummaryModel(
        invoicesCount: jsonInt(json['invoices_count']),
        paidCount: jsonInt(json['paid_count']),
        partialCount: jsonInt(json['partial_count']),
        unpaidCount: jsonInt(json['unpaid_count']),
        cancelledCount: jsonInt(json['cancelled_count']),
      );

  Map<String, dynamic> toJson() => {
        'invoices_count': invoicesCount,
        'paid_count': paidCount,
        'partial_count': partialCount,
        'unpaid_count': unpaidCount,
        'cancelled_count': cancelledCount,
      };
}

_$InvoicesSummaryModelImpl _$$InvoicesSummaryModelImplFromJson(
  Map<String, dynamic> json,
) =>
    InvoicesSummaryModel.fromJson(json) as _$InvoicesSummaryModelImpl;
