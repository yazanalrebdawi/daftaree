// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'expense_category_total_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ExpenseCategoryTotalModel _$ExpenseCategoryTotalModelFromJson(
    Map<String, dynamic> json) {
  return _ExpenseCategoryTotalModel.fromJson(json);
}

/// @nodoc
mixin _$ExpenseCategoryTotalModel {
  String get category => throw _privateConstructorUsedError;
  String get label => throw _privateConstructorUsedError;
  Decimal get amountUsd => throw _privateConstructorUsedError;

  /// Create a copy of ExpenseCategoryTotalModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ExpenseCategoryTotalModelCopyWith<ExpenseCategoryTotalModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExpenseCategoryTotalModelCopyWith<$Res> {
  factory $ExpenseCategoryTotalModelCopyWith(ExpenseCategoryTotalModel value,
          $Res Function(ExpenseCategoryTotalModel) then) =
      _$ExpenseCategoryTotalModelCopyWithImpl<$Res, ExpenseCategoryTotalModel>;
  @useResult
  $Res call({String category, String label, Decimal amountUsd});
}

/// @nodoc
class _$ExpenseCategoryTotalModelCopyWithImpl<$Res,
        $Val extends ExpenseCategoryTotalModel>
    implements $ExpenseCategoryTotalModelCopyWith<$Res> {
  _$ExpenseCategoryTotalModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ExpenseCategoryTotalModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? category = null,
    Object? label = null,
    Object? amountUsd = null,
  }) {
    return _then(_value.copyWith(
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      label: null == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String,
      amountUsd: null == amountUsd
          ? _value.amountUsd
          : amountUsd // ignore: cast_nullable_to_non_nullable
              as Decimal,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ExpenseCategoryTotalModelImplCopyWith<$Res>
    implements $ExpenseCategoryTotalModelCopyWith<$Res> {
  factory _$$ExpenseCategoryTotalModelImplCopyWith(
          _$ExpenseCategoryTotalModelImpl value,
          $Res Function(_$ExpenseCategoryTotalModelImpl) then) =
      __$$ExpenseCategoryTotalModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String category, String label, Decimal amountUsd});
}

/// @nodoc
class __$$ExpenseCategoryTotalModelImplCopyWithImpl<$Res>
    extends _$ExpenseCategoryTotalModelCopyWithImpl<$Res,
        _$ExpenseCategoryTotalModelImpl>
    implements _$$ExpenseCategoryTotalModelImplCopyWith<$Res> {
  __$$ExpenseCategoryTotalModelImplCopyWithImpl(
      _$ExpenseCategoryTotalModelImpl _value,
      $Res Function(_$ExpenseCategoryTotalModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of ExpenseCategoryTotalModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? category = null,
    Object? label = null,
    Object? amountUsd = null,
  }) {
    return _then(_$ExpenseCategoryTotalModelImpl(
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      label: null == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String,
      amountUsd: null == amountUsd
          ? _value.amountUsd
          : amountUsd // ignore: cast_nullable_to_non_nullable
              as Decimal,
    ));
  }
}

/// @nodoc
@JsonSerializable(createToJson: false)
class _$ExpenseCategoryTotalModelImpl extends _ExpenseCategoryTotalModel {
  const _$ExpenseCategoryTotalModelImpl(
      {required this.category, required this.label, required this.amountUsd})
      : super._();

  factory _$ExpenseCategoryTotalModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ExpenseCategoryTotalModelImplFromJson(json);

  @override
  final String category;
  @override
  final String label;
  @override
  final Decimal amountUsd;

  @override
  String toString() {
    return 'ExpenseCategoryTotalModel(category: $category, label: $label, amountUsd: $amountUsd)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExpenseCategoryTotalModelImpl &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.amountUsd, amountUsd) ||
                other.amountUsd == amountUsd));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, category, label, amountUsd);

  /// Create a copy of ExpenseCategoryTotalModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ExpenseCategoryTotalModelImplCopyWith<_$ExpenseCategoryTotalModelImpl>
      get copyWith => __$$ExpenseCategoryTotalModelImplCopyWithImpl<
          _$ExpenseCategoryTotalModelImpl>(this, _$identity);
}

abstract class _ExpenseCategoryTotalModel extends ExpenseCategoryTotalModel {
  const factory _ExpenseCategoryTotalModel(
      {required final String category,
      required final String label,
      required final Decimal amountUsd}) = _$ExpenseCategoryTotalModelImpl;
  const _ExpenseCategoryTotalModel._() : super._();

  factory _ExpenseCategoryTotalModel.fromJson(Map<String, dynamic> json) =
      _$ExpenseCategoryTotalModelImpl.fromJson;

  @override
  String get category;
  @override
  String get label;
  @override
  Decimal get amountUsd;

  /// Create a copy of ExpenseCategoryTotalModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ExpenseCategoryTotalModelImplCopyWith<_$ExpenseCategoryTotalModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
