// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'current_exchange_rate_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CurrentExchangeRateModel _$CurrentExchangeRateModelFromJson(
    Map<String, dynamic> json) {
  return _CurrentExchangeRateModel.fromJson(json);
}

/// @nodoc
mixin _$CurrentExchangeRateModel {
  ExchangeRateModel? get exchangeRate => throw _privateConstructorUsedError;

  /// Create a copy of CurrentExchangeRateModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CurrentExchangeRateModelCopyWith<CurrentExchangeRateModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CurrentExchangeRateModelCopyWith<$Res> {
  factory $CurrentExchangeRateModelCopyWith(CurrentExchangeRateModel value,
          $Res Function(CurrentExchangeRateModel) then) =
      _$CurrentExchangeRateModelCopyWithImpl<$Res, CurrentExchangeRateModel>;
  @useResult
  $Res call({ExchangeRateModel? exchangeRate});

  $ExchangeRateModelCopyWith<$Res>? get exchangeRate;
}

/// @nodoc
class _$CurrentExchangeRateModelCopyWithImpl<$Res,
        $Val extends CurrentExchangeRateModel>
    implements $CurrentExchangeRateModelCopyWith<$Res> {
  _$CurrentExchangeRateModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CurrentExchangeRateModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? exchangeRate = freezed,
  }) {
    return _then(_value.copyWith(
      exchangeRate: freezed == exchangeRate
          ? _value.exchangeRate
          : exchangeRate // ignore: cast_nullable_to_non_nullable
              as ExchangeRateModel?,
    ) as $Val);
  }

  /// Create a copy of CurrentExchangeRateModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ExchangeRateModelCopyWith<$Res>? get exchangeRate {
    if (_value.exchangeRate == null) {
      return null;
    }

    return $ExchangeRateModelCopyWith<$Res>(_value.exchangeRate!, (value) {
      return _then(_value.copyWith(exchangeRate: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CurrentExchangeRateModelImplCopyWith<$Res>
    implements $CurrentExchangeRateModelCopyWith<$Res> {
  factory _$$CurrentExchangeRateModelImplCopyWith(
          _$CurrentExchangeRateModelImpl value,
          $Res Function(_$CurrentExchangeRateModelImpl) then) =
      __$$CurrentExchangeRateModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({ExchangeRateModel? exchangeRate});

  @override
  $ExchangeRateModelCopyWith<$Res>? get exchangeRate;
}

/// @nodoc
class __$$CurrentExchangeRateModelImplCopyWithImpl<$Res>
    extends _$CurrentExchangeRateModelCopyWithImpl<$Res,
        _$CurrentExchangeRateModelImpl>
    implements _$$CurrentExchangeRateModelImplCopyWith<$Res> {
  __$$CurrentExchangeRateModelImplCopyWithImpl(
      _$CurrentExchangeRateModelImpl _value,
      $Res Function(_$CurrentExchangeRateModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of CurrentExchangeRateModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? exchangeRate = freezed,
  }) {
    return _then(_$CurrentExchangeRateModelImpl(
      exchangeRate: freezed == exchangeRate
          ? _value.exchangeRate
          : exchangeRate // ignore: cast_nullable_to_non_nullable
              as ExchangeRateModel?,
    ));
  }
}

/// @nodoc
@JsonSerializable(createToJson: false)
class _$CurrentExchangeRateModelImpl extends _CurrentExchangeRateModel {
  const _$CurrentExchangeRateModelImpl({this.exchangeRate}) : super._();

  factory _$CurrentExchangeRateModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CurrentExchangeRateModelImplFromJson(json);

  @override
  final ExchangeRateModel? exchangeRate;

  @override
  String toString() {
    return 'CurrentExchangeRateModel(exchangeRate: $exchangeRate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CurrentExchangeRateModelImpl &&
            (identical(other.exchangeRate, exchangeRate) ||
                other.exchangeRate == exchangeRate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, exchangeRate);

  /// Create a copy of CurrentExchangeRateModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CurrentExchangeRateModelImplCopyWith<_$CurrentExchangeRateModelImpl>
      get copyWith => __$$CurrentExchangeRateModelImplCopyWithImpl<
          _$CurrentExchangeRateModelImpl>(this, _$identity);
}

abstract class _CurrentExchangeRateModel extends CurrentExchangeRateModel {
  const factory _CurrentExchangeRateModel(
      {final ExchangeRateModel? exchangeRate}) = _$CurrentExchangeRateModelImpl;
  const _CurrentExchangeRateModel._() : super._();

  factory _CurrentExchangeRateModel.fromJson(Map<String, dynamic> json) =
      _$CurrentExchangeRateModelImpl.fromJson;

  @override
  ExchangeRateModel? get exchangeRate;

  /// Create a copy of CurrentExchangeRateModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CurrentExchangeRateModelImplCopyWith<_$CurrentExchangeRateModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
