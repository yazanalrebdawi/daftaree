// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'customers_summary_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CustomersSummaryModel _$CustomersSummaryModelFromJson(
    Map<String, dynamic> json) {
  return _CustomersSummaryModel.fromJson(json);
}

/// @nodoc
mixin _$CustomersSummaryModel {
  Decimal get totalReceivablesUsd => throw _privateConstructorUsedError;
  int get customersCount => throw _privateConstructorUsedError;
  int get owingCount => throw _privateConstructorUsedError;

  /// Create a copy of CustomersSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CustomersSummaryModelCopyWith<CustomersSummaryModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CustomersSummaryModelCopyWith<$Res> {
  factory $CustomersSummaryModelCopyWith(CustomersSummaryModel value,
          $Res Function(CustomersSummaryModel) then) =
      _$CustomersSummaryModelCopyWithImpl<$Res, CustomersSummaryModel>;
  @useResult
  $Res call({Decimal totalReceivablesUsd, int customersCount, int owingCount});
}

/// @nodoc
class _$CustomersSummaryModelCopyWithImpl<$Res,
        $Val extends CustomersSummaryModel>
    implements $CustomersSummaryModelCopyWith<$Res> {
  _$CustomersSummaryModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CustomersSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalReceivablesUsd = null,
    Object? customersCount = null,
    Object? owingCount = null,
  }) {
    return _then(_value.copyWith(
      totalReceivablesUsd: null == totalReceivablesUsd
          ? _value.totalReceivablesUsd
          : totalReceivablesUsd // ignore: cast_nullable_to_non_nullable
              as Decimal,
      customersCount: null == customersCount
          ? _value.customersCount
          : customersCount // ignore: cast_nullable_to_non_nullable
              as int,
      owingCount: null == owingCount
          ? _value.owingCount
          : owingCount // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CustomersSummaryModelImplCopyWith<$Res>
    implements $CustomersSummaryModelCopyWith<$Res> {
  factory _$$CustomersSummaryModelImplCopyWith(
          _$CustomersSummaryModelImpl value,
          $Res Function(_$CustomersSummaryModelImpl) then) =
      __$$CustomersSummaryModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({Decimal totalReceivablesUsd, int customersCount, int owingCount});
}

/// @nodoc
class __$$CustomersSummaryModelImplCopyWithImpl<$Res>
    extends _$CustomersSummaryModelCopyWithImpl<$Res,
        _$CustomersSummaryModelImpl>
    implements _$$CustomersSummaryModelImplCopyWith<$Res> {
  __$$CustomersSummaryModelImplCopyWithImpl(_$CustomersSummaryModelImpl _value,
      $Res Function(_$CustomersSummaryModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of CustomersSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalReceivablesUsd = null,
    Object? customersCount = null,
    Object? owingCount = null,
  }) {
    return _then(_$CustomersSummaryModelImpl(
      totalReceivablesUsd: null == totalReceivablesUsd
          ? _value.totalReceivablesUsd
          : totalReceivablesUsd // ignore: cast_nullable_to_non_nullable
              as Decimal,
      customersCount: null == customersCount
          ? _value.customersCount
          : customersCount // ignore: cast_nullable_to_non_nullable
              as int,
      owingCount: null == owingCount
          ? _value.owingCount
          : owingCount // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable(createToJson: false)
class _$CustomersSummaryModelImpl extends _CustomersSummaryModel {
  const _$CustomersSummaryModelImpl(
      {required this.totalReceivablesUsd,
      required this.customersCount,
      required this.owingCount})
      : super._();

  factory _$CustomersSummaryModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CustomersSummaryModelImplFromJson(json);

  @override
  final Decimal totalReceivablesUsd;
  @override
  final int customersCount;
  @override
  final int owingCount;

  @override
  String toString() {
    return 'CustomersSummaryModel(totalReceivablesUsd: $totalReceivablesUsd, customersCount: $customersCount, owingCount: $owingCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CustomersSummaryModelImpl &&
            (identical(other.totalReceivablesUsd, totalReceivablesUsd) ||
                other.totalReceivablesUsd == totalReceivablesUsd) &&
            (identical(other.customersCount, customersCount) ||
                other.customersCount == customersCount) &&
            (identical(other.owingCount, owingCount) ||
                other.owingCount == owingCount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, totalReceivablesUsd, customersCount, owingCount);

  /// Create a copy of CustomersSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CustomersSummaryModelImplCopyWith<_$CustomersSummaryModelImpl>
      get copyWith => __$$CustomersSummaryModelImplCopyWithImpl<
          _$CustomersSummaryModelImpl>(this, _$identity);
}

abstract class _CustomersSummaryModel extends CustomersSummaryModel {
  const factory _CustomersSummaryModel(
      {required final Decimal totalReceivablesUsd,
      required final int customersCount,
      required final int owingCount}) = _$CustomersSummaryModelImpl;
  const _CustomersSummaryModel._() : super._();

  factory _CustomersSummaryModel.fromJson(Map<String, dynamic> json) =
      _$CustomersSummaryModelImpl.fromJson;

  @override
  Decimal get totalReceivablesUsd;
  @override
  int get customersCount;
  @override
  int get owingCount;

  /// Create a copy of CustomersSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CustomersSummaryModelImplCopyWith<_$CustomersSummaryModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
