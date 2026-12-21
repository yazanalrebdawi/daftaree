import 'package:daftare/core/network/json_read.dart';
import 'package:daftare/features/transactions/data/models/category_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'categories_model.freezed.dart';

@Freezed(fromJson: true, toJson: false)
class CategoriesModel with _$CategoriesModel {
  const CategoriesModel._();

  const factory CategoriesModel({
    required List<CategoryModel> income,
    required List<CategoryModel> expense,
  }) = _CategoriesModel;

  factory CategoriesModel.fromJson(Map<String, dynamic> json) =>
      CategoriesModel(
        income: jsonList(json['income'], CategoryModel.fromJson),
        expense: jsonList(json['expense'], CategoryModel.fromJson),
      );

  Map<String, dynamic> toJson() => {
        'income': [for (final category in income) category.toJson()],
        'expense': [for (final category in expense) category.toJson()],
      };
}

_$CategoriesModelImpl _$$CategoriesModelImplFromJson(
  Map<String, dynamic> json,
) =>
    CategoriesModel.fromJson(json) as _$CategoriesModelImpl;
