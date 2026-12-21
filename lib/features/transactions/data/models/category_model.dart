import 'package:daftare/core/network/json_read.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'category_model.freezed.dart';

@Freezed(fromJson: true, toJson: false)
class CategoryModel with _$CategoryModel {
  const CategoryModel._();

  const factory CategoryModel({
    required String key,
    required String label,
  }) = _CategoryModel;

  factory CategoryModel.fromJson(Map<String, dynamic> json) => CategoryModel(
        key: jsonString(json['key']),
        label: jsonString(json['label']),
      );

  Map<String, dynamic> toJson() => {
        'key': key,
        'label': label,
      };
}

_$CategoryModelImpl _$$CategoryModelImplFromJson(Map<String, dynamic> json) =>
    CategoryModel.fromJson(json) as _$CategoryModelImpl;
