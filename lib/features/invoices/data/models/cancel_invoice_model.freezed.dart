// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cancel_invoice_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CancelInvoiceModel _$CancelInvoiceModelFromJson(Map<String, dynamic> json) {
  return _CancelInvoiceModel.fromJson(json);
}

/// @nodoc
mixin _$CancelInvoiceModel {
  String get message => throw _privateConstructorUsedError;
  InvoiceModel get invoice => throw _privateConstructorUsedError;
  ShopModel get shop => throw _privateConstructorUsedError;

  /// Create a copy of CancelInvoiceModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CancelInvoiceModelCopyWith<CancelInvoiceModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CancelInvoiceModelCopyWith<$Res> {
  factory $CancelInvoiceModelCopyWith(
          CancelInvoiceModel value, $Res Function(CancelInvoiceModel) then) =
      _$CancelInvoiceModelCopyWithImpl<$Res, CancelInvoiceModel>;
  @useResult
  $Res call({String message, InvoiceModel invoice, ShopModel shop});

  $InvoiceModelCopyWith<$Res> get invoice;
  $ShopModelCopyWith<$Res> get shop;
}

/// @nodoc
class _$CancelInvoiceModelCopyWithImpl<$Res, $Val extends CancelInvoiceModel>
    implements $CancelInvoiceModelCopyWith<$Res> {
  _$CancelInvoiceModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CancelInvoiceModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? invoice = null,
    Object? shop = null,
  }) {
    return _then(_value.copyWith(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      invoice: null == invoice
          ? _value.invoice
          : invoice // ignore: cast_nullable_to_non_nullable
              as InvoiceModel,
      shop: null == shop
          ? _value.shop
          : shop // ignore: cast_nullable_to_non_nullable
              as ShopModel,
    ) as $Val);
  }

  /// Create a copy of CancelInvoiceModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $InvoiceModelCopyWith<$Res> get invoice {
    return $InvoiceModelCopyWith<$Res>(_value.invoice, (value) {
      return _then(_value.copyWith(invoice: value) as $Val);
    });
  }

  /// Create a copy of CancelInvoiceModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ShopModelCopyWith<$Res> get shop {
    return $ShopModelCopyWith<$Res>(_value.shop, (value) {
      return _then(_value.copyWith(shop: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CancelInvoiceModelImplCopyWith<$Res>
    implements $CancelInvoiceModelCopyWith<$Res> {
  factory _$$CancelInvoiceModelImplCopyWith(_$CancelInvoiceModelImpl value,
          $Res Function(_$CancelInvoiceModelImpl) then) =
      __$$CancelInvoiceModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String message, InvoiceModel invoice, ShopModel shop});

  @override
  $InvoiceModelCopyWith<$Res> get invoice;
  @override
  $ShopModelCopyWith<$Res> get shop;
}

/// @nodoc
class __$$CancelInvoiceModelImplCopyWithImpl<$Res>
    extends _$CancelInvoiceModelCopyWithImpl<$Res, _$CancelInvoiceModelImpl>
    implements _$$CancelInvoiceModelImplCopyWith<$Res> {
  __$$CancelInvoiceModelImplCopyWithImpl(_$CancelInvoiceModelImpl _value,
      $Res Function(_$CancelInvoiceModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of CancelInvoiceModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? invoice = null,
    Object? shop = null,
  }) {
    return _then(_$CancelInvoiceModelImpl(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      invoice: null == invoice
          ? _value.invoice
          : invoice // ignore: cast_nullable_to_non_nullable
              as InvoiceModel,
      shop: null == shop
          ? _value.shop
          : shop // ignore: cast_nullable_to_non_nullable
              as ShopModel,
    ));
  }
}

/// @nodoc
@JsonSerializable(createToJson: false)
class _$CancelInvoiceModelImpl extends _CancelInvoiceModel {
  const _$CancelInvoiceModelImpl(
      {required this.message, required this.invoice, required this.shop})
      : super._();

  factory _$CancelInvoiceModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CancelInvoiceModelImplFromJson(json);

  @override
  final String message;
  @override
  final InvoiceModel invoice;
  @override
  final ShopModel shop;

  @override
  String toString() {
    return 'CancelInvoiceModel(message: $message, invoice: $invoice, shop: $shop)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CancelInvoiceModelImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.invoice, invoice) || other.invoice == invoice) &&
            (identical(other.shop, shop) || other.shop == shop));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, message, invoice, shop);

  /// Create a copy of CancelInvoiceModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CancelInvoiceModelImplCopyWith<_$CancelInvoiceModelImpl> get copyWith =>
      __$$CancelInvoiceModelImplCopyWithImpl<_$CancelInvoiceModelImpl>(
          this, _$identity);
}

abstract class _CancelInvoiceModel extends CancelInvoiceModel {
  const factory _CancelInvoiceModel(
      {required final String message,
      required final InvoiceModel invoice,
      required final ShopModel shop}) = _$CancelInvoiceModelImpl;
  const _CancelInvoiceModel._() : super._();

  factory _CancelInvoiceModel.fromJson(Map<String, dynamic> json) =
      _$CancelInvoiceModelImpl.fromJson;

  @override
  String get message;
  @override
  InvoiceModel get invoice;
  @override
  ShopModel get shop;

  /// Create a copy of CancelInvoiceModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CancelInvoiceModelImplCopyWith<_$CancelInvoiceModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
