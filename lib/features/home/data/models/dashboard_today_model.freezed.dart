// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_today_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DashboardTodayModel _$DashboardTodayModelFromJson(Map<String, dynamic> json) {
  return _DashboardTodayModel.fromJson(json);
}

/// @nodoc
mixin _$DashboardTodayModel {
  Decimal get incomeUsd => throw _privateConstructorUsedError;
  Decimal get expenseUsd => throw _privateConstructorUsedError;
  Decimal get netProfitUsd => throw _privateConstructorUsedError;

  /// Create a copy of DashboardTodayModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DashboardTodayModelCopyWith<DashboardTodayModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DashboardTodayModelCopyWith<$Res> {
  factory $DashboardTodayModelCopyWith(
          DashboardTodayModel value, $Res Function(DashboardTodayModel) then) =
      _$DashboardTodayModelCopyWithImpl<$Res, DashboardTodayModel>;
  @useResult
  $Res call({Decimal incomeUsd, Decimal expenseUsd, Decimal netProfitUsd});
}

/// @nodoc
class _$DashboardTodayModelCopyWithImpl<$Res, $Val extends DashboardTodayModel>
    implements $DashboardTodayModelCopyWith<$Res> {
  _$DashboardTodayModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DashboardTodayModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? incomeUsd = null,
    Object? expenseUsd = null,
    Object? netProfitUsd = null,
  }) {
    return _then(_value.copyWith(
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
abstract class _$$DashboardTodayModelImplCopyWith<$Res>
    implements $DashboardTodayModelCopyWith<$Res> {
  factory _$$DashboardTodayModelImplCopyWith(_$DashboardTodayModelImpl value,
          $Res Function(_$DashboardTodayModelImpl) then) =
      __$$DashboardTodayModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({Decimal incomeUsd, Decimal expenseUsd, Decimal netProfitUsd});
}

/// @nodoc
class __$$DashboardTodayModelImplCopyWithImpl<$Res>
    extends _$DashboardTodayModelCopyWithImpl<$Res, _$DashboardTodayModelImpl>
    implements _$$DashboardTodayModelImplCopyWith<$Res> {
  __$$DashboardTodayModelImplCopyWithImpl(_$DashboardTodayModelImpl _value,
      $Res Function(_$DashboardTodayModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of DashboardTodayModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? incomeUsd = null,
    Object? expenseUsd = null,
    Object? netProfitUsd = null,
  }) {
    return _then(_$DashboardTodayModelImpl(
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
class _$DashboardTodayModelImpl extends _DashboardTodayModel {
  const _$DashboardTodayModelImpl(
      {required this.incomeUsd,
      required this.expenseUsd,
      required this.netProfitUsd})
      : super._();

  factory _$DashboardTodayModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$DashboardTodayModelImplFromJson(json);

  @override
  final Decimal incomeUsd;
  @override
  final Decimal expenseUsd;
  @override
  final Decimal netProfitUsd;

  @override
  String toString() {
    return 'DashboardTodayModel(incomeUsd: $incomeUsd, expenseUsd: $expenseUsd, netProfitUsd: $netProfitUsd)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DashboardTodayModelImpl &&
            (identical(other.incomeUsd, incomeUsd) ||
                other.incomeUsd == incomeUsd) &&
            (identical(other.expenseUsd, expenseUsd) ||
                other.expenseUsd == expenseUsd) &&
            (identical(other.netProfitUsd, netProfitUsd) ||
                other.netProfitUsd == netProfitUsd));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, incomeUsd, expenseUsd, netProfitUsd);

  /// Create a copy of DashboardTodayModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DashboardTodayModelImplCopyWith<_$DashboardTodayModelImpl> get copyWith =>
      __$$DashboardTodayModelImplCopyWithImpl<_$DashboardTodayModelImpl>(
          this, _$identity);
}

abstract class _DashboardTodayModel extends DashboardTodayModel {
  const factory _DashboardTodayModel(
      {required final Decimal incomeUsd,
      required final Decimal expenseUsd,
      required final Decimal netProfitUsd}) = _$DashboardTodayModelImpl;
  const _DashboardTodayModel._() : super._();

  factory _DashboardTodayModel.fromJson(Map<String, dynamic> json) =
      _$DashboardTodayModelImpl.fromJson;

  @override
  Decimal get incomeUsd;
  @override
  Decimal get expenseUsd;
  @override
  Decimal get netProfitUsd;

  /// Create a copy of DashboardTodayModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DashboardTodayModelImplCopyWith<_$DashboardTodayModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
