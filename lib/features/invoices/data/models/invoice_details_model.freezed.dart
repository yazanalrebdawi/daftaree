// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'invoice_details_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

InvoiceDetailsModel _$InvoiceDetailsModelFromJson(Map<String, dynamic> json) {
  return _InvoiceDetailsModel.fromJson(json);
}

/// @nodoc
mixin _$InvoiceDetailsModel {
  InvoiceModel get invoice => throw _privateConstructorUsedError;
  ShopModel get shop => throw _privateConstructorUsedError;

  /// Create a copy of InvoiceDetailsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InvoiceDetailsModelCopyWith<InvoiceDetailsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InvoiceDetailsModelCopyWith<$Res> {
  factory $InvoiceDetailsModelCopyWith(
          InvoiceDetailsModel value, $Res Function(InvoiceDetailsModel) then) =
      _$InvoiceDetailsModelCopyWithImpl<$Res, InvoiceDetailsModel>;
  @useResult
  $Res call({InvoiceModel invoice, ShopModel shop});

  $InvoiceModelCopyWith<$Res> get invoice;
  $ShopModelCopyWith<$Res> get shop;
}

/// @nodoc
class _$InvoiceDetailsModelCopyWithImpl<$Res, $Val extends InvoiceDetailsModel>
    implements $InvoiceDetailsModelCopyWith<$Res> {
  _$InvoiceDetailsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InvoiceDetailsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? invoice = null,
    Object? shop = null,
  }) {
    return _then(_value.copyWith(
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

  /// Create a copy of InvoiceDetailsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $InvoiceModelCopyWith<$Res> get invoice {
    return $InvoiceModelCopyWith<$Res>(_value.invoice, (value) {
      return _then(_value.copyWith(invoice: value) as $Val);
    });
  }

  /// Create a copy of InvoiceDetailsModel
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
abstract class _$$InvoiceDetailsModelImplCopyWith<$Res>
    implements $InvoiceDetailsModelCopyWith<$Res> {
  factory _$$InvoiceDetailsModelImplCopyWith(_$InvoiceDetailsModelImpl value,
          $Res Function(_$InvoiceDetailsModelImpl) then) =
      __$$InvoiceDetailsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({InvoiceModel invoice, ShopModel shop});

  @override
  $InvoiceModelCopyWith<$Res> get invoice;
  @override
  $ShopModelCopyWith<$Res> get shop;
}

/// @nodoc
class __$$InvoiceDetailsModelImplCopyWithImpl<$Res>
    extends _$InvoiceDetailsModelCopyWithImpl<$Res, _$InvoiceDetailsModelImpl>
    implements _$$InvoiceDetailsModelImplCopyWith<$Res> {
  __$$InvoiceDetailsModelImplCopyWithImpl(_$InvoiceDetailsModelImpl _value,
      $Res Function(_$InvoiceDetailsModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of InvoiceDetailsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? invoice = null,
    Object? shop = null,
  }) {
    return _then(_$InvoiceDetailsModelImpl(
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
class _$InvoiceDetailsModelImpl extends _InvoiceDetailsModel {
  const _$InvoiceDetailsModelImpl({required this.invoice, required this.shop})
      : super._();

  factory _$InvoiceDetailsModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$InvoiceDetailsModelImplFromJson(json);

  @override
  final InvoiceModel invoice;
  @override
  final ShopModel shop;

  @override
  String toString() {
    return 'InvoiceDetailsModel(invoice: $invoice, shop: $shop)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InvoiceDetailsModelImpl &&
            (identical(other.invoice, invoice) || other.invoice == invoice) &&
            (identical(other.shop, shop) || other.shop == shop));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, invoice, shop);

  /// Create a copy of InvoiceDetailsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InvoiceDetailsModelImplCopyWith<_$InvoiceDetailsModelImpl> get copyWith =>
      __$$InvoiceDetailsModelImplCopyWithImpl<_$InvoiceDetailsModelImpl>(
          this, _$identity);
}

abstract class _InvoiceDetailsModel extends InvoiceDetailsModel {
  const factory _InvoiceDetailsModel(
      {required final InvoiceModel invoice,
      required final ShopModel shop}) = _$InvoiceDetailsModelImpl;
  const _InvoiceDetailsModel._() : super._();

  factory _InvoiceDetailsModel.fromJson(Map<String, dynamic> json) =
      _$InvoiceDetailsModelImpl.fromJson;

  @override
  InvoiceModel get invoice;
  @override
  ShopModel get shop;

  /// Create a copy of InvoiceDetailsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InvoiceDetailsModelImplCopyWith<_$InvoiceDetailsModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
