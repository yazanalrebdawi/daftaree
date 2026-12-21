// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transaction_invoice_ref_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TransactionInvoiceRefModel _$TransactionInvoiceRefModelFromJson(
    Map<String, dynamic> json) {
  return _TransactionInvoiceRefModel.fromJson(json);
}

/// @nodoc
mixin _$TransactionInvoiceRefModel {
  int get id => throw _privateConstructorUsedError;
  String get number => throw _privateConstructorUsedError;

  /// Create a copy of TransactionInvoiceRefModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TransactionInvoiceRefModelCopyWith<TransactionInvoiceRefModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransactionInvoiceRefModelCopyWith<$Res> {
  factory $TransactionInvoiceRefModelCopyWith(TransactionInvoiceRefModel value,
          $Res Function(TransactionInvoiceRefModel) then) =
      _$TransactionInvoiceRefModelCopyWithImpl<$Res,
          TransactionInvoiceRefModel>;
  @useResult
  $Res call({int id, String number});
}

/// @nodoc
class _$TransactionInvoiceRefModelCopyWithImpl<$Res,
        $Val extends TransactionInvoiceRefModel>
    implements $TransactionInvoiceRefModelCopyWith<$Res> {
  _$TransactionInvoiceRefModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TransactionInvoiceRefModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? number = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      number: null == number
          ? _value.number
          : number // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TransactionInvoiceRefModelImplCopyWith<$Res>
    implements $TransactionInvoiceRefModelCopyWith<$Res> {
  factory _$$TransactionInvoiceRefModelImplCopyWith(
          _$TransactionInvoiceRefModelImpl value,
          $Res Function(_$TransactionInvoiceRefModelImpl) then) =
      __$$TransactionInvoiceRefModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String number});
}

/// @nodoc
class __$$TransactionInvoiceRefModelImplCopyWithImpl<$Res>
    extends _$TransactionInvoiceRefModelCopyWithImpl<$Res,
        _$TransactionInvoiceRefModelImpl>
    implements _$$TransactionInvoiceRefModelImplCopyWith<$Res> {
  __$$TransactionInvoiceRefModelImplCopyWithImpl(
      _$TransactionInvoiceRefModelImpl _value,
      $Res Function(_$TransactionInvoiceRefModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of TransactionInvoiceRefModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? number = null,
  }) {
    return _then(_$TransactionInvoiceRefModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      number: null == number
          ? _value.number
          : number // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable(createToJson: false)
class _$TransactionInvoiceRefModelImpl extends _TransactionInvoiceRefModel {
  const _$TransactionInvoiceRefModelImpl(
      {required this.id, required this.number})
      : super._();

  factory _$TransactionInvoiceRefModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$TransactionInvoiceRefModelImplFromJson(json);

  @override
  final int id;
  @override
  final String number;

  @override
  String toString() {
    return 'TransactionInvoiceRefModel(id: $id, number: $number)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransactionInvoiceRefModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.number, number) || other.number == number));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, number);

  /// Create a copy of TransactionInvoiceRefModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TransactionInvoiceRefModelImplCopyWith<_$TransactionInvoiceRefModelImpl>
      get copyWith => __$$TransactionInvoiceRefModelImplCopyWithImpl<
          _$TransactionInvoiceRefModelImpl>(this, _$identity);
}

abstract class _TransactionInvoiceRefModel extends TransactionInvoiceRefModel {
  const factory _TransactionInvoiceRefModel(
      {required final int id,
      required final String number}) = _$TransactionInvoiceRefModelImpl;
  const _TransactionInvoiceRefModel._() : super._();

  factory _TransactionInvoiceRefModel.fromJson(Map<String, dynamic> json) =
      _$TransactionInvoiceRefModelImpl.fromJson;

  @override
  int get id;
  @override
  String get number;

  /// Create a copy of TransactionInvoiceRefModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TransactionInvoiceRefModelImplCopyWith<_$TransactionInvoiceRefModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
