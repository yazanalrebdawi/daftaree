// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'invoice_customer_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

InvoiceCustomerModel _$InvoiceCustomerModelFromJson(Map<String, dynamic> json) {
  return _InvoiceCustomerModel.fromJson(json);
}

/// @nodoc
mixin _$InvoiceCustomerModel {
  int? get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;

  /// Create a copy of InvoiceCustomerModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InvoiceCustomerModelCopyWith<InvoiceCustomerModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InvoiceCustomerModelCopyWith<$Res> {
  factory $InvoiceCustomerModelCopyWith(InvoiceCustomerModel value,
          $Res Function(InvoiceCustomerModel) then) =
      _$InvoiceCustomerModelCopyWithImpl<$Res, InvoiceCustomerModel>;
  @useResult
  $Res call({int? id, String name});
}

/// @nodoc
class _$InvoiceCustomerModelCopyWithImpl<$Res,
        $Val extends InvoiceCustomerModel>
    implements $InvoiceCustomerModelCopyWith<$Res> {
  _$InvoiceCustomerModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InvoiceCustomerModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = null,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InvoiceCustomerModelImplCopyWith<$Res>
    implements $InvoiceCustomerModelCopyWith<$Res> {
  factory _$$InvoiceCustomerModelImplCopyWith(_$InvoiceCustomerModelImpl value,
          $Res Function(_$InvoiceCustomerModelImpl) then) =
      __$$InvoiceCustomerModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int? id, String name});
}

/// @nodoc
class __$$InvoiceCustomerModelImplCopyWithImpl<$Res>
    extends _$InvoiceCustomerModelCopyWithImpl<$Res, _$InvoiceCustomerModelImpl>
    implements _$$InvoiceCustomerModelImplCopyWith<$Res> {
  __$$InvoiceCustomerModelImplCopyWithImpl(_$InvoiceCustomerModelImpl _value,
      $Res Function(_$InvoiceCustomerModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of InvoiceCustomerModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = null,
  }) {
    return _then(_$InvoiceCustomerModelImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable(createToJson: false)
class _$InvoiceCustomerModelImpl extends _InvoiceCustomerModel {
  const _$InvoiceCustomerModelImpl({this.id, required this.name}) : super._();

  factory _$InvoiceCustomerModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$InvoiceCustomerModelImplFromJson(json);

  @override
  final int? id;
  @override
  final String name;

  @override
  String toString() {
    return 'InvoiceCustomerModel(id: $id, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InvoiceCustomerModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name);

  /// Create a copy of InvoiceCustomerModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InvoiceCustomerModelImplCopyWith<_$InvoiceCustomerModelImpl>
      get copyWith =>
          __$$InvoiceCustomerModelImplCopyWithImpl<_$InvoiceCustomerModelImpl>(
              this, _$identity);
}

abstract class _InvoiceCustomerModel extends InvoiceCustomerModel {
  const factory _InvoiceCustomerModel(
      {final int? id, required final String name}) = _$InvoiceCustomerModelImpl;
  const _InvoiceCustomerModel._() : super._();

  factory _InvoiceCustomerModel.fromJson(Map<String, dynamic> json) =
      _$InvoiceCustomerModelImpl.fromJson;

  @override
  int? get id;
  @override
  String get name;

  /// Create a copy of InvoiceCustomerModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InvoiceCustomerModelImplCopyWith<_$InvoiceCustomerModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
