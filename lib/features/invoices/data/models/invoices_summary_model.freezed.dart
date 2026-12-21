// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'invoices_summary_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

InvoicesSummaryModel _$InvoicesSummaryModelFromJson(Map<String, dynamic> json) {
  return _InvoicesSummaryModel.fromJson(json);
}

/// @nodoc
mixin _$InvoicesSummaryModel {
  int get invoicesCount => throw _privateConstructorUsedError;
  int get paidCount => throw _privateConstructorUsedError;
  int get partialCount => throw _privateConstructorUsedError;
  int get unpaidCount => throw _privateConstructorUsedError;
  int get cancelledCount => throw _privateConstructorUsedError;

  /// Create a copy of InvoicesSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InvoicesSummaryModelCopyWith<InvoicesSummaryModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InvoicesSummaryModelCopyWith<$Res> {
  factory $InvoicesSummaryModelCopyWith(InvoicesSummaryModel value,
          $Res Function(InvoicesSummaryModel) then) =
      _$InvoicesSummaryModelCopyWithImpl<$Res, InvoicesSummaryModel>;
  @useResult
  $Res call(
      {int invoicesCount,
      int paidCount,
      int partialCount,
      int unpaidCount,
      int cancelledCount});
}

/// @nodoc
class _$InvoicesSummaryModelCopyWithImpl<$Res,
        $Val extends InvoicesSummaryModel>
    implements $InvoicesSummaryModelCopyWith<$Res> {
  _$InvoicesSummaryModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InvoicesSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? invoicesCount = null,
    Object? paidCount = null,
    Object? partialCount = null,
    Object? unpaidCount = null,
    Object? cancelledCount = null,
  }) {
    return _then(_value.copyWith(
      invoicesCount: null == invoicesCount
          ? _value.invoicesCount
          : invoicesCount // ignore: cast_nullable_to_non_nullable
              as int,
      paidCount: null == paidCount
          ? _value.paidCount
          : paidCount // ignore: cast_nullable_to_non_nullable
              as int,
      partialCount: null == partialCount
          ? _value.partialCount
          : partialCount // ignore: cast_nullable_to_non_nullable
              as int,
      unpaidCount: null == unpaidCount
          ? _value.unpaidCount
          : unpaidCount // ignore: cast_nullable_to_non_nullable
              as int,
      cancelledCount: null == cancelledCount
          ? _value.cancelledCount
          : cancelledCount // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InvoicesSummaryModelImplCopyWith<$Res>
    implements $InvoicesSummaryModelCopyWith<$Res> {
  factory _$$InvoicesSummaryModelImplCopyWith(_$InvoicesSummaryModelImpl value,
          $Res Function(_$InvoicesSummaryModelImpl) then) =
      __$$InvoicesSummaryModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int invoicesCount,
      int paidCount,
      int partialCount,
      int unpaidCount,
      int cancelledCount});
}

/// @nodoc
class __$$InvoicesSummaryModelImplCopyWithImpl<$Res>
    extends _$InvoicesSummaryModelCopyWithImpl<$Res, _$InvoicesSummaryModelImpl>
    implements _$$InvoicesSummaryModelImplCopyWith<$Res> {
  __$$InvoicesSummaryModelImplCopyWithImpl(_$InvoicesSummaryModelImpl _value,
      $Res Function(_$InvoicesSummaryModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of InvoicesSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? invoicesCount = null,
    Object? paidCount = null,
    Object? partialCount = null,
    Object? unpaidCount = null,
    Object? cancelledCount = null,
  }) {
    return _then(_$InvoicesSummaryModelImpl(
      invoicesCount: null == invoicesCount
          ? _value.invoicesCount
          : invoicesCount // ignore: cast_nullable_to_non_nullable
              as int,
      paidCount: null == paidCount
          ? _value.paidCount
          : paidCount // ignore: cast_nullable_to_non_nullable
              as int,
      partialCount: null == partialCount
          ? _value.partialCount
          : partialCount // ignore: cast_nullable_to_non_nullable
              as int,
      unpaidCount: null == unpaidCount
          ? _value.unpaidCount
          : unpaidCount // ignore: cast_nullable_to_non_nullable
              as int,
      cancelledCount: null == cancelledCount
          ? _value.cancelledCount
          : cancelledCount // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable(createToJson: false)
class _$InvoicesSummaryModelImpl extends _InvoicesSummaryModel {
  const _$InvoicesSummaryModelImpl(
      {required this.invoicesCount,
      required this.paidCount,
      required this.partialCount,
      required this.unpaidCount,
      required this.cancelledCount})
      : super._();

  factory _$InvoicesSummaryModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$InvoicesSummaryModelImplFromJson(json);

  @override
  final int invoicesCount;
  @override
  final int paidCount;
  @override
  final int partialCount;
  @override
  final int unpaidCount;
  @override
  final int cancelledCount;

  @override
  String toString() {
    return 'InvoicesSummaryModel(invoicesCount: $invoicesCount, paidCount: $paidCount, partialCount: $partialCount, unpaidCount: $unpaidCount, cancelledCount: $cancelledCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InvoicesSummaryModelImpl &&
            (identical(other.invoicesCount, invoicesCount) ||
                other.invoicesCount == invoicesCount) &&
            (identical(other.paidCount, paidCount) ||
                other.paidCount == paidCount) &&
            (identical(other.partialCount, partialCount) ||
                other.partialCount == partialCount) &&
            (identical(other.unpaidCount, unpaidCount) ||
                other.unpaidCount == unpaidCount) &&
            (identical(other.cancelledCount, cancelledCount) ||
                other.cancelledCount == cancelledCount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, invoicesCount, paidCount,
      partialCount, unpaidCount, cancelledCount);

  /// Create a copy of InvoicesSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InvoicesSummaryModelImplCopyWith<_$InvoicesSummaryModelImpl>
      get copyWith =>
          __$$InvoicesSummaryModelImplCopyWithImpl<_$InvoicesSummaryModelImpl>(
              this, _$identity);
}

abstract class _InvoicesSummaryModel extends InvoicesSummaryModel {
  const factory _InvoicesSummaryModel(
      {required final int invoicesCount,
      required final int paidCount,
      required final int partialCount,
      required final int unpaidCount,
      required final int cancelledCount}) = _$InvoicesSummaryModelImpl;
  const _InvoicesSummaryModel._() : super._();

  factory _InvoicesSummaryModel.fromJson(Map<String, dynamic> json) =
      _$InvoicesSummaryModelImpl.fromJson;

  @override
  int get invoicesCount;
  @override
  int get paidCount;
  @override
  int get partialCount;
  @override
  int get unpaidCount;
  @override
  int get cancelledCount;

  /// Create a copy of InvoicesSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InvoicesSummaryModelImplCopyWith<_$InvoicesSummaryModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
