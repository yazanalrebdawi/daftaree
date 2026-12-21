// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'report_summary_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ReportSummaryModel _$ReportSummaryModelFromJson(Map<String, dynamic> json) {
  return _ReportSummaryModel.fromJson(json);
}

/// @nodoc
mixin _$ReportSummaryModel {
  String get period => throw _privateConstructorUsedError;
  String get from => throw _privateConstructorUsedError;
  String get to => throw _privateConstructorUsedError;
  Decimal get incomeUsd => throw _privateConstructorUsedError;
  Decimal get expenseUsd => throw _privateConstructorUsedError;
  Decimal get netProfitUsd => throw _privateConstructorUsedError;
  Decimal get totalReceivablesUsd => throw _privateConstructorUsedError;
  List<ReportChartPointModel> get chart => throw _privateConstructorUsedError;
  List<ExpenseCategoryTotalModel> get expensesByCategory =>
      throw _privateConstructorUsedError;

  /// Create a copy of ReportSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ReportSummaryModelCopyWith<ReportSummaryModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReportSummaryModelCopyWith<$Res> {
  factory $ReportSummaryModelCopyWith(
          ReportSummaryModel value, $Res Function(ReportSummaryModel) then) =
      _$ReportSummaryModelCopyWithImpl<$Res, ReportSummaryModel>;
  @useResult
  $Res call(
      {String period,
      String from,
      String to,
      Decimal incomeUsd,
      Decimal expenseUsd,
      Decimal netProfitUsd,
      Decimal totalReceivablesUsd,
      List<ReportChartPointModel> chart,
      List<ExpenseCategoryTotalModel> expensesByCategory});
}

/// @nodoc
class _$ReportSummaryModelCopyWithImpl<$Res, $Val extends ReportSummaryModel>
    implements $ReportSummaryModelCopyWith<$Res> {
  _$ReportSummaryModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ReportSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? period = null,
    Object? from = null,
    Object? to = null,
    Object? incomeUsd = null,
    Object? expenseUsd = null,
    Object? netProfitUsd = null,
    Object? totalReceivablesUsd = null,
    Object? chart = null,
    Object? expensesByCategory = null,
  }) {
    return _then(_value.copyWith(
      period: null == period
          ? _value.period
          : period // ignore: cast_nullable_to_non_nullable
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
      totalReceivablesUsd: null == totalReceivablesUsd
          ? _value.totalReceivablesUsd
          : totalReceivablesUsd // ignore: cast_nullable_to_non_nullable
              as Decimal,
      chart: null == chart
          ? _value.chart
          : chart // ignore: cast_nullable_to_non_nullable
              as List<ReportChartPointModel>,
      expensesByCategory: null == expensesByCategory
          ? _value.expensesByCategory
          : expensesByCategory // ignore: cast_nullable_to_non_nullable
              as List<ExpenseCategoryTotalModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ReportSummaryModelImplCopyWith<$Res>
    implements $ReportSummaryModelCopyWith<$Res> {
  factory _$$ReportSummaryModelImplCopyWith(_$ReportSummaryModelImpl value,
          $Res Function(_$ReportSummaryModelImpl) then) =
      __$$ReportSummaryModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String period,
      String from,
      String to,
      Decimal incomeUsd,
      Decimal expenseUsd,
      Decimal netProfitUsd,
      Decimal totalReceivablesUsd,
      List<ReportChartPointModel> chart,
      List<ExpenseCategoryTotalModel> expensesByCategory});
}

/// @nodoc
class __$$ReportSummaryModelImplCopyWithImpl<$Res>
    extends _$ReportSummaryModelCopyWithImpl<$Res, _$ReportSummaryModelImpl>
    implements _$$ReportSummaryModelImplCopyWith<$Res> {
  __$$ReportSummaryModelImplCopyWithImpl(_$ReportSummaryModelImpl _value,
      $Res Function(_$ReportSummaryModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of ReportSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? period = null,
    Object? from = null,
    Object? to = null,
    Object? incomeUsd = null,
    Object? expenseUsd = null,
    Object? netProfitUsd = null,
    Object? totalReceivablesUsd = null,
    Object? chart = null,
    Object? expensesByCategory = null,
  }) {
    return _then(_$ReportSummaryModelImpl(
      period: null == period
          ? _value.period
          : period // ignore: cast_nullable_to_non_nullable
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
      totalReceivablesUsd: null == totalReceivablesUsd
          ? _value.totalReceivablesUsd
          : totalReceivablesUsd // ignore: cast_nullable_to_non_nullable
              as Decimal,
      chart: null == chart
          ? _value._chart
          : chart // ignore: cast_nullable_to_non_nullable
              as List<ReportChartPointModel>,
      expensesByCategory: null == expensesByCategory
          ? _value._expensesByCategory
          : expensesByCategory // ignore: cast_nullable_to_non_nullable
              as List<ExpenseCategoryTotalModel>,
    ));
  }
}

/// @nodoc
@JsonSerializable(createToJson: false)
class _$ReportSummaryModelImpl extends _ReportSummaryModel {
  const _$ReportSummaryModelImpl(
      {required this.period,
      required this.from,
      required this.to,
      required this.incomeUsd,
      required this.expenseUsd,
      required this.netProfitUsd,
      required this.totalReceivablesUsd,
      required final List<ReportChartPointModel> chart,
      required final List<ExpenseCategoryTotalModel> expensesByCategory})
      : _chart = chart,
        _expensesByCategory = expensesByCategory,
        super._();

  factory _$ReportSummaryModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReportSummaryModelImplFromJson(json);

  @override
  final String period;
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
  final Decimal totalReceivablesUsd;
  final List<ReportChartPointModel> _chart;
  @override
  List<ReportChartPointModel> get chart {
    if (_chart is EqualUnmodifiableListView) return _chart;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_chart);
  }

  final List<ExpenseCategoryTotalModel> _expensesByCategory;
  @override
  List<ExpenseCategoryTotalModel> get expensesByCategory {
    if (_expensesByCategory is EqualUnmodifiableListView)
      return _expensesByCategory;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_expensesByCategory);
  }

  @override
  String toString() {
    return 'ReportSummaryModel(period: $period, from: $from, to: $to, incomeUsd: $incomeUsd, expenseUsd: $expenseUsd, netProfitUsd: $netProfitUsd, totalReceivablesUsd: $totalReceivablesUsd, chart: $chart, expensesByCategory: $expensesByCategory)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReportSummaryModelImpl &&
            (identical(other.period, period) || other.period == period) &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to) &&
            (identical(other.incomeUsd, incomeUsd) ||
                other.incomeUsd == incomeUsd) &&
            (identical(other.expenseUsd, expenseUsd) ||
                other.expenseUsd == expenseUsd) &&
            (identical(other.netProfitUsd, netProfitUsd) ||
                other.netProfitUsd == netProfitUsd) &&
            (identical(other.totalReceivablesUsd, totalReceivablesUsd) ||
                other.totalReceivablesUsd == totalReceivablesUsd) &&
            const DeepCollectionEquality().equals(other._chart, _chart) &&
            const DeepCollectionEquality()
                .equals(other._expensesByCategory, _expensesByCategory));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      period,
      from,
      to,
      incomeUsd,
      expenseUsd,
      netProfitUsd,
      totalReceivablesUsd,
      const DeepCollectionEquality().hash(_chart),
      const DeepCollectionEquality().hash(_expensesByCategory));

  /// Create a copy of ReportSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReportSummaryModelImplCopyWith<_$ReportSummaryModelImpl> get copyWith =>
      __$$ReportSummaryModelImplCopyWithImpl<_$ReportSummaryModelImpl>(
          this, _$identity);
}

abstract class _ReportSummaryModel extends ReportSummaryModel {
  const factory _ReportSummaryModel(
          {required final String period,
          required final String from,
          required final String to,
          required final Decimal incomeUsd,
          required final Decimal expenseUsd,
          required final Decimal netProfitUsd,
          required final Decimal totalReceivablesUsd,
          required final List<ReportChartPointModel> chart,
          required final List<ExpenseCategoryTotalModel> expensesByCategory}) =
      _$ReportSummaryModelImpl;
  const _ReportSummaryModel._() : super._();

  factory _ReportSummaryModel.fromJson(Map<String, dynamic> json) =
      _$ReportSummaryModelImpl.fromJson;

  @override
  String get period;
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
  @override
  Decimal get totalReceivablesUsd;
  @override
  List<ReportChartPointModel> get chart;
  @override
  List<ExpenseCategoryTotalModel> get expensesByCategory;

  /// Create a copy of ReportSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReportSummaryModelImplCopyWith<_$ReportSummaryModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
