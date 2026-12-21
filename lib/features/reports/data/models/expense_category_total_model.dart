import 'package:daftare/core/network/converters/decimal_converter.dart';
import 'package:daftare/core/network/json_read.dart';
import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'expense_category_total_model.freezed.dart';

@Freezed(fromJson: true, toJson: false)
class ExpenseCategoryTotalModel with _$ExpenseCategoryTotalModel {
  const ExpenseCategoryTotalModel._();

  const factory ExpenseCategoryTotalModel({
    required String category,
    required String label,
    required Decimal amountUsd,
  }) = _ExpenseCategoryTotalModel;

  factory ExpenseCategoryTotalModel.fromJson(Map<String, dynamic> json) =>
      ExpenseCategoryTotalModel(
        category: jsonString(json['category']),
        label: jsonString(json['label']),
        amountUsd: decimalFromJson(json['amount_usd'] as Object),
      );

  Map<String, dynamic> toJson() => {
        'category': category,
        'label': label,
        'amount_usd': decimalToJson(amountUsd),
      };
}

_$ExpenseCategoryTotalModelImpl _$$ExpenseCategoryTotalModelImplFromJson(
  Map<String, dynamic> json,
) =>
    ExpenseCategoryTotalModel.fromJson(json) as _$ExpenseCategoryTotalModelImpl;
