// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'invoice_item_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

InvoiceItemModel _$InvoiceItemModelFromJson(Map<String, dynamic> json) {
  return _InvoiceItemModel.fromJson(json);
}

/// @nodoc
mixin _$InvoiceItemModel {
  int get id => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  Decimal get quantity => throw _privateConstructorUsedError;
  Decimal get unitPrice => throw _privateConstructorUsedError;
  Decimal get lineTotal => throw _privateConstructorUsedError;

  /// Create a copy of InvoiceItemModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InvoiceItemModelCopyWith<InvoiceItemModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InvoiceItemModelCopyWith<$Res> {
  factory $InvoiceItemModelCopyWith(
          InvoiceItemModel value, $Res Function(InvoiceItemModel) then) =
      _$InvoiceItemModelCopyWithImpl<$Res, InvoiceItemModel>;
  @useResult
  $Res call(
      {int id,
      String description,
      Decimal quantity,
      Decimal unitPrice,
      Decimal lineTotal});
}

/// @nodoc
class _$InvoiceItemModelCopyWithImpl<$Res, $Val extends InvoiceItemModel>
    implements $InvoiceItemModelCopyWith<$Res> {
  _$InvoiceItemModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InvoiceItemModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? description = null,
    Object? quantity = null,
    Object? unitPrice = null,
    Object? lineTotal = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as Decimal,
      unitPrice: null == unitPrice
          ? _value.unitPrice
          : unitPrice // ignore: cast_nullable_to_non_nullable
              as Decimal,
      lineTotal: null == lineTotal
          ? _value.lineTotal
          : lineTotal // ignore: cast_nullable_to_non_nullable
              as Decimal,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InvoiceItemModelImplCopyWith<$Res>
    implements $InvoiceItemModelCopyWith<$Res> {
  factory _$$InvoiceItemModelImplCopyWith(_$InvoiceItemModelImpl value,
          $Res Function(_$InvoiceItemModelImpl) then) =
      __$$InvoiceItemModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String description,
      Decimal quantity,
      Decimal unitPrice,
      Decimal lineTotal});
}

/// @nodoc
class __$$InvoiceItemModelImplCopyWithImpl<$Res>
    extends _$InvoiceItemModelCopyWithImpl<$Res, _$InvoiceItemModelImpl>
    implements _$$InvoiceItemModelImplCopyWith<$Res> {
  __$$InvoiceItemModelImplCopyWithImpl(_$InvoiceItemModelImpl _value,
      $Res Function(_$InvoiceItemModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of InvoiceItemModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? description = null,
    Object? quantity = null,
    Object? unitPrice = null,
    Object? lineTotal = null,
  }) {
    return _then(_$InvoiceItemModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as Decimal,
      unitPrice: null == unitPrice
          ? _value.unitPrice
          : unitPrice // ignore: cast_nullable_to_non_nullable
              as Decimal,
      lineTotal: null == lineTotal
          ? _value.lineTotal
          : lineTotal // ignore: cast_nullable_to_non_nullable
              as Decimal,
    ));
  }
}

/// @nodoc
@JsonSerializable(createToJson: false)
class _$InvoiceItemModelImpl extends _InvoiceItemModel {
  const _$InvoiceItemModelImpl(
      {required this.id,
      required this.description,
      required this.quantity,
      required this.unitPrice,
      required this.lineTotal})
      : super._();

  factory _$InvoiceItemModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$InvoiceItemModelImplFromJson(json);

  @override
  final int id;
  @override
  final String description;
  @override
  final Decimal quantity;
  @override
  final Decimal unitPrice;
  @override
  final Decimal lineTotal;

  @override
  String toString() {
    return 'InvoiceItemModel(id: $id, description: $description, quantity: $quantity, unitPrice: $unitPrice, lineTotal: $lineTotal)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InvoiceItemModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.unitPrice, unitPrice) ||
                other.unitPrice == unitPrice) &&
            (identical(other.lineTotal, lineTotal) ||
                other.lineTotal == lineTotal));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, description, quantity, unitPrice, lineTotal);

  /// Create a copy of InvoiceItemModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InvoiceItemModelImplCopyWith<_$InvoiceItemModelImpl> get copyWith =>
      __$$InvoiceItemModelImplCopyWithImpl<_$InvoiceItemModelImpl>(
          this, _$identity);
}

abstract class _InvoiceItemModel extends InvoiceItemModel {
  const factory _InvoiceItemModel(
      {required final int id,
      required final String description,
      required final Decimal quantity,
      required final Decimal unitPrice,
      required final Decimal lineTotal}) = _$InvoiceItemModelImpl;
  const _InvoiceItemModel._() : super._();

  factory _InvoiceItemModel.fromJson(Map<String, dynamic> json) =
      _$InvoiceItemModelImpl.fromJson;

  @override
  int get id;
  @override
  String get description;
  @override
  Decimal get quantity;
  @override
  Decimal get unitPrice;
  @override
  Decimal get lineTotal;

  /// Create a copy of InvoiceItemModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InvoiceItemModelImplCopyWith<_$InvoiceItemModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
