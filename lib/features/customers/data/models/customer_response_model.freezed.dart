// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'customer_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CustomerResponseModel _$CustomerResponseModelFromJson(
    Map<String, dynamic> json) {
  return _CustomerResponseModel.fromJson(json);
}

/// @nodoc
mixin _$CustomerResponseModel {
  CustomerModel get customer => throw _privateConstructorUsedError;

  /// Create a copy of CustomerResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CustomerResponseModelCopyWith<CustomerResponseModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CustomerResponseModelCopyWith<$Res> {
  factory $CustomerResponseModelCopyWith(CustomerResponseModel value,
          $Res Function(CustomerResponseModel) then) =
      _$CustomerResponseModelCopyWithImpl<$Res, CustomerResponseModel>;
  @useResult
  $Res call({CustomerModel customer});

  $CustomerModelCopyWith<$Res> get customer;
}

/// @nodoc
class _$CustomerResponseModelCopyWithImpl<$Res,
        $Val extends CustomerResponseModel>
    implements $CustomerResponseModelCopyWith<$Res> {
  _$CustomerResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CustomerResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? customer = null,
  }) {
    return _then(_value.copyWith(
      customer: null == customer
          ? _value.customer
          : customer // ignore: cast_nullable_to_non_nullable
              as CustomerModel,
    ) as $Val);
  }

  /// Create a copy of CustomerResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CustomerModelCopyWith<$Res> get customer {
    return $CustomerModelCopyWith<$Res>(_value.customer, (value) {
      return _then(_value.copyWith(customer: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CustomerResponseModelImplCopyWith<$Res>
    implements $CustomerResponseModelCopyWith<$Res> {
  factory _$$CustomerResponseModelImplCopyWith(
          _$CustomerResponseModelImpl value,
          $Res Function(_$CustomerResponseModelImpl) then) =
      __$$CustomerResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({CustomerModel customer});

  @override
  $CustomerModelCopyWith<$Res> get customer;
}

/// @nodoc
class __$$CustomerResponseModelImplCopyWithImpl<$Res>
    extends _$CustomerResponseModelCopyWithImpl<$Res,
        _$CustomerResponseModelImpl>
    implements _$$CustomerResponseModelImplCopyWith<$Res> {
  __$$CustomerResponseModelImplCopyWithImpl(_$CustomerResponseModelImpl _value,
      $Res Function(_$CustomerResponseModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of CustomerResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? customer = null,
  }) {
    return _then(_$CustomerResponseModelImpl(
      customer: null == customer
          ? _value.customer
          : customer // ignore: cast_nullable_to_non_nullable
              as CustomerModel,
    ));
  }
}

/// @nodoc
@JsonSerializable(createToJson: false)
class _$CustomerResponseModelImpl extends _CustomerResponseModel {
  const _$CustomerResponseModelImpl({required this.customer}) : super._();

  factory _$CustomerResponseModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CustomerResponseModelImplFromJson(json);

  @override
  final CustomerModel customer;

  @override
  String toString() {
    return 'CustomerResponseModel(customer: $customer)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CustomerResponseModelImpl &&
            (identical(other.customer, customer) ||
                other.customer == customer));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, customer);

  /// Create a copy of CustomerResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CustomerResponseModelImplCopyWith<_$CustomerResponseModelImpl>
      get copyWith => __$$CustomerResponseModelImplCopyWithImpl<
          _$CustomerResponseModelImpl>(this, _$identity);
}

abstract class _CustomerResponseModel extends CustomerResponseModel {
  const factory _CustomerResponseModel(
      {required final CustomerModel customer}) = _$CustomerResponseModelImpl;
  const _CustomerResponseModel._() : super._();

  factory _CustomerResponseModel.fromJson(Map<String, dynamic> json) =
      _$CustomerResponseModelImpl.fromJson;

  @override
  CustomerModel get customer;

  /// Create a copy of CustomerResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CustomerResponseModelImplCopyWith<_$CustomerResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
