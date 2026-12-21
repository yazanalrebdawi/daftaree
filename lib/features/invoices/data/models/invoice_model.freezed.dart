// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'invoice_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

InvoiceModel _$InvoiceModelFromJson(Map<String, dynamic> json) {
  return _InvoiceModel.fromJson(json);
}

/// @nodoc
mixin _$InvoiceModel {
  int get id => throw _privateConstructorUsedError;
  String get number => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String get statusLabel => throw _privateConstructorUsedError;
  InvoiceCustomerModel? get customer => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  String get paymentMethod => throw _privateConstructorUsedError;
  Decimal get total => throw _privateConstructorUsedError;
  Decimal? get totalUsd => throw _privateConstructorUsedError;
  Decimal? get exchangeRate => throw _privateConstructorUsedError;
  Decimal? get remainingUsd => throw _privateConstructorUsedError;
  int? get transactionId => throw _privateConstructorUsedError;
  List<InvoiceItemModel> get items => throw _privateConstructorUsedError;
  DateTime get issuedAt => throw _privateConstructorUsedError;
  DateTime? get cancelledAt => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;

  /// Create a copy of InvoiceModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InvoiceModelCopyWith<InvoiceModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InvoiceModelCopyWith<$Res> {
  factory $InvoiceModelCopyWith(
          InvoiceModel value, $Res Function(InvoiceModel) then) =
      _$InvoiceModelCopyWithImpl<$Res, InvoiceModel>;
  @useResult
  $Res call(
      {int id,
      String number,
      String status,
      String statusLabel,
      InvoiceCustomerModel? customer,
      String currency,
      String paymentMethod,
      Decimal total,
      Decimal? totalUsd,
      Decimal? exchangeRate,
      Decimal? remainingUsd,
      int? transactionId,
      List<InvoiceItemModel> items,
      DateTime issuedAt,
      DateTime? cancelledAt,
      DateTime createdAt});

  $InvoiceCustomerModelCopyWith<$Res>? get customer;
}

/// @nodoc
class _$InvoiceModelCopyWithImpl<$Res, $Val extends InvoiceModel>
    implements $InvoiceModelCopyWith<$Res> {
  _$InvoiceModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InvoiceModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? number = null,
    Object? status = null,
    Object? statusLabel = null,
    Object? customer = freezed,
    Object? currency = null,
    Object? paymentMethod = null,
    Object? total = null,
    Object? totalUsd = freezed,
    Object? exchangeRate = freezed,
    Object? remainingUsd = freezed,
    Object? transactionId = freezed,
    Object? items = null,
    Object? issuedAt = null,
    Object? cancelledAt = freezed,
    Object? createdAt = null,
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
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      statusLabel: null == statusLabel
          ? _value.statusLabel
          : statusLabel // ignore: cast_nullable_to_non_nullable
              as String,
      customer: freezed == customer
          ? _value.customer
          : customer // ignore: cast_nullable_to_non_nullable
              as InvoiceCustomerModel?,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      paymentMethod: null == paymentMethod
          ? _value.paymentMethod
          : paymentMethod // ignore: cast_nullable_to_non_nullable
              as String,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as Decimal,
      totalUsd: freezed == totalUsd
          ? _value.totalUsd
          : totalUsd // ignore: cast_nullable_to_non_nullable
              as Decimal?,
      exchangeRate: freezed == exchangeRate
          ? _value.exchangeRate
          : exchangeRate // ignore: cast_nullable_to_non_nullable
              as Decimal?,
      remainingUsd: freezed == remainingUsd
          ? _value.remainingUsd
          : remainingUsd // ignore: cast_nullable_to_non_nullable
              as Decimal?,
      transactionId: freezed == transactionId
          ? _value.transactionId
          : transactionId // ignore: cast_nullable_to_non_nullable
              as int?,
      items: null == items
          ? _value.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<InvoiceItemModel>,
      issuedAt: null == issuedAt
          ? _value.issuedAt
          : issuedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      cancelledAt: freezed == cancelledAt
          ? _value.cancelledAt
          : cancelledAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }

  /// Create a copy of InvoiceModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $InvoiceCustomerModelCopyWith<$Res>? get customer {
    if (_value.customer == null) {
      return null;
    }

    return $InvoiceCustomerModelCopyWith<$Res>(_value.customer!, (value) {
      return _then(_value.copyWith(customer: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$InvoiceModelImplCopyWith<$Res>
    implements $InvoiceModelCopyWith<$Res> {
  factory _$$InvoiceModelImplCopyWith(
          _$InvoiceModelImpl value, $Res Function(_$InvoiceModelImpl) then) =
      __$$InvoiceModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String number,
      String status,
      String statusLabel,
      InvoiceCustomerModel? customer,
      String currency,
      String paymentMethod,
      Decimal total,
      Decimal? totalUsd,
      Decimal? exchangeRate,
      Decimal? remainingUsd,
      int? transactionId,
      List<InvoiceItemModel> items,
      DateTime issuedAt,
      DateTime? cancelledAt,
      DateTime createdAt});

  @override
  $InvoiceCustomerModelCopyWith<$Res>? get customer;
}

/// @nodoc
class __$$InvoiceModelImplCopyWithImpl<$Res>
    extends _$InvoiceModelCopyWithImpl<$Res, _$InvoiceModelImpl>
    implements _$$InvoiceModelImplCopyWith<$Res> {
  __$$InvoiceModelImplCopyWithImpl(
      _$InvoiceModelImpl _value, $Res Function(_$InvoiceModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of InvoiceModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? number = null,
    Object? status = null,
    Object? statusLabel = null,
    Object? customer = freezed,
    Object? currency = null,
    Object? paymentMethod = null,
    Object? total = null,
    Object? totalUsd = freezed,
    Object? exchangeRate = freezed,
    Object? remainingUsd = freezed,
    Object? transactionId = freezed,
    Object? items = null,
    Object? issuedAt = null,
    Object? cancelledAt = freezed,
    Object? createdAt = null,
  }) {
    return _then(_$InvoiceModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      number: null == number
          ? _value.number
          : number // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      statusLabel: null == statusLabel
          ? _value.statusLabel
          : statusLabel // ignore: cast_nullable_to_non_nullable
              as String,
      customer: freezed == customer
          ? _value.customer
          : customer // ignore: cast_nullable_to_non_nullable
              as InvoiceCustomerModel?,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      paymentMethod: null == paymentMethod
          ? _value.paymentMethod
          : paymentMethod // ignore: cast_nullable_to_non_nullable
              as String,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as Decimal,
      totalUsd: freezed == totalUsd
          ? _value.totalUsd
          : totalUsd // ignore: cast_nullable_to_non_nullable
              as Decimal?,
      exchangeRate: freezed == exchangeRate
          ? _value.exchangeRate
          : exchangeRate // ignore: cast_nullable_to_non_nullable
              as Decimal?,
      remainingUsd: freezed == remainingUsd
          ? _value.remainingUsd
          : remainingUsd // ignore: cast_nullable_to_non_nullable
              as Decimal?,
      transactionId: freezed == transactionId
          ? _value.transactionId
          : transactionId // ignore: cast_nullable_to_non_nullable
              as int?,
      items: null == items
          ? _value._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<InvoiceItemModel>,
      issuedAt: null == issuedAt
          ? _value.issuedAt
          : issuedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      cancelledAt: freezed == cancelledAt
          ? _value.cancelledAt
          : cancelledAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable(createToJson: false)
class _$InvoiceModelImpl extends _InvoiceModel {
  const _$InvoiceModelImpl(
      {required this.id,
      required this.number,
      required this.status,
      required this.statusLabel,
      this.customer,
      required this.currency,
      required this.paymentMethod,
      required this.total,
      this.totalUsd,
      this.exchangeRate,
      this.remainingUsd,
      this.transactionId,
      required final List<InvoiceItemModel> items,
      required this.issuedAt,
      this.cancelledAt,
      required this.createdAt})
      : _items = items,
        super._();

  factory _$InvoiceModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$InvoiceModelImplFromJson(json);

  @override
  final int id;
  @override
  final String number;
  @override
  final String status;
  @override
  final String statusLabel;
  @override
  final InvoiceCustomerModel? customer;
  @override
  final String currency;
  @override
  final String paymentMethod;
  @override
  final Decimal total;
  @override
  final Decimal? totalUsd;
  @override
  final Decimal? exchangeRate;
  @override
  final Decimal? remainingUsd;
  @override
  final int? transactionId;
  final List<InvoiceItemModel> _items;
  @override
  List<InvoiceItemModel> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  final DateTime issuedAt;
  @override
  final DateTime? cancelledAt;
  @override
  final DateTime createdAt;

  @override
  String toString() {
    return 'InvoiceModel(id: $id, number: $number, status: $status, statusLabel: $statusLabel, customer: $customer, currency: $currency, paymentMethod: $paymentMethod, total: $total, totalUsd: $totalUsd, exchangeRate: $exchangeRate, remainingUsd: $remainingUsd, transactionId: $transactionId, items: $items, issuedAt: $issuedAt, cancelledAt: $cancelledAt, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InvoiceModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.number, number) || other.number == number) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.statusLabel, statusLabel) ||
                other.statusLabel == statusLabel) &&
            (identical(other.customer, customer) ||
                other.customer == customer) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.paymentMethod, paymentMethod) ||
                other.paymentMethod == paymentMethod) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.totalUsd, totalUsd) ||
                other.totalUsd == totalUsd) &&
            (identical(other.exchangeRate, exchangeRate) ||
                other.exchangeRate == exchangeRate) &&
            (identical(other.remainingUsd, remainingUsd) ||
                other.remainingUsd == remainingUsd) &&
            (identical(other.transactionId, transactionId) ||
                other.transactionId == transactionId) &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.issuedAt, issuedAt) ||
                other.issuedAt == issuedAt) &&
            (identical(other.cancelledAt, cancelledAt) ||
                other.cancelledAt == cancelledAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      number,
      status,
      statusLabel,
      customer,
      currency,
      paymentMethod,
      total,
      totalUsd,
      exchangeRate,
      remainingUsd,
      transactionId,
      const DeepCollectionEquality().hash(_items),
      issuedAt,
      cancelledAt,
      createdAt);

  /// Create a copy of InvoiceModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InvoiceModelImplCopyWith<_$InvoiceModelImpl> get copyWith =>
      __$$InvoiceModelImplCopyWithImpl<_$InvoiceModelImpl>(this, _$identity);
}

abstract class _InvoiceModel extends InvoiceModel {
  const factory _InvoiceModel(
      {required final int id,
      required final String number,
      required final String status,
      required final String statusLabel,
      final InvoiceCustomerModel? customer,
      required final String currency,
      required final String paymentMethod,
      required final Decimal total,
      final Decimal? totalUsd,
      final Decimal? exchangeRate,
      final Decimal? remainingUsd,
      final int? transactionId,
      required final List<InvoiceItemModel> items,
      required final DateTime issuedAt,
      final DateTime? cancelledAt,
      required final DateTime createdAt}) = _$InvoiceModelImpl;
  const _InvoiceModel._() : super._();

  factory _InvoiceModel.fromJson(Map<String, dynamic> json) =
      _$InvoiceModelImpl.fromJson;

  @override
  int get id;
  @override
  String get number;
  @override
  String get status;
  @override
  String get statusLabel;
  @override
  InvoiceCustomerModel? get customer;
  @override
  String get currency;
  @override
  String get paymentMethod;
  @override
  Decimal get total;
  @override
  Decimal? get totalUsd;
  @override
  Decimal? get exchangeRate;
  @override
  Decimal? get remainingUsd;
  @override
  int? get transactionId;
  @override
  List<InvoiceItemModel> get items;
  @override
  DateTime get issuedAt;
  @override
  DateTime? get cancelledAt;
  @override
  DateTime get createdAt;

  /// Create a copy of InvoiceModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InvoiceModelImplCopyWith<_$InvoiceModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
