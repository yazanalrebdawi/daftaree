// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'report_chart_point_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ReportChartPointModel _$ReportChartPointModelFromJson(
    Map<String, dynamic> json) {
  return _ReportChartPointModel.fromJson(json);
}

/// @nodoc
mixin _$ReportChartPointModel {
  String get label => throw _privateConstructorUsedError;
  String get from => throw _privateConstructorUsedError;
  String get to => throw _privateConstructorUsedError;
  Decimal get incomeUsd => throw _privateConstructorUsedError;
  Decimal get expenseUsd => throw _privateConstructorUsedError;
  Decimal get netProfitUsd => throw _privateConstructorUsedError;

  /// Create a copy of ReportChartPointModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ReportChartPointModelCopyWith<ReportChartPointModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReportChartPointModelCopyWith<$Res> {
  factory $ReportChartPointModelCopyWith(ReportChartPointModel value,
          $Res Function(ReportChartPointModel) then) =
      _$ReportChartPointModelCopyWithImpl<$Res, ReportChartPointModel>;
  @useResult
  $Res call(
      {String label,
      String from,
      String to,
      Decimal incomeUsd,
      Decimal expenseUsd,
      Decimal netProfitUsd});
}

/// @nodoc
class _$ReportChartPointModelCopyWithImpl<$Res,
        $Val extends ReportChartPointModel>
    implements $ReportChartPointModelCopyWith<$Res> {
  _$ReportChartPointModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ReportChartPointModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? label = null,
    Object? from = null,
    Object? to = null,
    Object? incomeUsd = null,
    Object? expenseUsd = null,
    Object? netProfitUsd = null,
  }) {
    return _then(_value.copyWith(
      label: null == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String,
      from: null == from
          ? _value.from
          : from // ignore: cast_nullable_to_non_nullable
              as String,
      to: null == to
          ? _value.to
          : to // ignore: cast_nullable_to_non_nullable
              as String,
      incomeUsd: null == incomeUsd
          ? _value.incomeUsd
          : incomeUsd // ignore: cast_nullable_to_non_nullable
              as Decimal,
      expenseUsd: null == expenseUsd
          ? _value.expenseUsd
          : expenseUsd // ignore: cast_nullable_to_non_nullable
              as Decimal,
      netProfitUsd: null == netProfitUsd
          ? _value.netProfitUsd
          : netProfitUsd // ignore: cast_nullable_to_non_nullable
              as Decimal,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ReportChartPointModelImplCopyWith<$Res>
    implements $ReportChartPointModelCopyWith<$Res> {
  factory _$$ReportChartPointModelImplCopyWith(
          _$ReportChartPointModelImpl value,
          $Res Function(_$ReportChartPointModelImpl) then) =
      __$$ReportChartPointModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String label,
      String from,
      String to,
      Decimal incomeUsd,
      Decimal expenseUsd,
      Decimal netProfitUsd});
}

/// @nodoc
class __$$ReportChartPointModelImplCopyWithImpl<$Res>
    extends _$ReportChartPointModelCopyWithImpl<$Res,
        _$ReportChartPointModelImpl>
    implements _$$ReportChartPointModelImplCopyWith<$Res> {
  __$$ReportChartPointModelImplCopyWithImpl(_$ReportChartPointModelImpl _value,
      $Res Function(_$ReportChartPointModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of ReportChartPointModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? label = null,
    Object? from = null,
    Object? to = null,
    Object? incomeUsd = null,
    Object? expenseUsd = null,
    Object? netProfitUsd = null,
  }) {
    return _then(_$ReportChartPointModelImpl(
      label: null == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String,
      from: null == from
          ? _value.from
          : from // ignore: cast_nullable_to_non_nullable
              as String,
      to: null == to
          ? _value.to
          : to // ignore: cast_nullable_to_non_nullable
              as String,
      incomeUsd: null == incomeUsd
          ? _value.incomeUsd
          : incomeUsd // ignore: cast_nullable_to_non_nullable
              as Decimal,
      expenseUsd: null == expenseUsd
          ? _value.expenseUsd
          : expenseUsd // ignore: cast_nullable_to_non_nullable
              as Decimal,
      netProfitUsd: null == netProfitUsd
          ? _value.netProfitUsd
          : netProfitUsd // ignore: cast_nullable_to_non_nullable
              as Decimal,
    ));
  }
}

/// @nodoc
@JsonSerializable(createToJson: false)
class _$ReportChartPointModelImpl extends _ReportChartPointModel {
  const _$ReportChartPointModelImpl(
      {required this.label,
      required this.from,
      required this.to,
      required this.incomeUsd,
      required this.expenseUsd,
      required this.netProfitUsd})
      : super._();

  factory _$ReportChartPointModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReportChartPointModelImplFromJson(json);

  @override
  final String label;
  @override
  final String from;
  @override
  final String to;
  @override
  final Decimal incomeUsd;
  @override
  final Decimal expenseUsd;
  @override
  final Decimal netProfitUsd;

  @override
  String toString() {
    return 'ReportChartPointModel(label: $label, from: $from, to: $to, incomeUsd: $incomeUsd, expenseUsd: $expenseUsd, netProfitUsd: $netProfitUsd)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReportChartPointModelImpl &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to) &&
            (identical(other.incomeUsd, incomeUsd) ||
                other.incomeUsd == incomeUsd) &&
            (identical(other.expenseUsd, expenseUsd) ||
                other.expenseUsd == expenseUsd) &&
            (identical(other.netProfitUsd, netProfitUsd) ||
                other.netProfitUsd == netProfitUsd));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, label, from, to, incomeUsd, expenseUsd, netProfitUsd);

  /// Create a copy of ReportChartPointModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReportChartPointModelImplCopyWith<_$ReportChartPointModelImpl>
      get copyWith => __$$ReportChartPointModelImplCopyWithImpl<
          _$ReportChartPointModelImpl>(this, _$identity);
}

abstract class _ReportChartPointModel extends ReportChartPointModel {
  const factory _ReportChartPointModel(
      {required final String label,
      required final String from,
      required final String to,
      required final Decimal incomeUsd,
      required final Decimal expenseUsd,
      required final Decimal netProfitUsd}) = _$ReportChartPointModelImpl;
  const _ReportChartPointModel._() : super._();

  factory _ReportChartPointModel.fromJson(Map<String, dynamic> json) =
      _$ReportChartPointModelImpl.fromJson;

  @override
  String get label;
  @override
  String get from;
  @override
  String get to;
  @override
  Decimal get incomeUsd;
  @override
  Decimal get expenseUsd;
  @override
  Decimal get netProfitUsd;

  /// Create a copy of ReportChartPointModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReportChartPointModelImplCopyWith<_$ReportChartPointModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
