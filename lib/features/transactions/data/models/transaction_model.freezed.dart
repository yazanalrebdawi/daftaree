// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transaction_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TransactionModel _$TransactionModelFromJson(Map<String, dynamic> json) {
  return _TransactionModel.fromJson(json);
}

/// @nodoc
mixin _$TransactionModel {
  int get id => throw _privateConstructorUsedError;
  String? get clientUuid => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  Decimal get amount => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  Decimal get exchangeRate => throw _privateConstructorUsedError;
  Decimal get amountUsd => throw _privateConstructorUsedError;
  String get paymentMethod => throw _privateConstructorUsedError;
  String? get category => throw _privateConstructorUsedError;
  String? get categoryLabel => throw _privateConstructorUsedError;
  CustomerRefModel? get customer => throw _privateConstructorUsedError;
  TransactionInvoiceRefModel? get invoice => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get rawInput => throw _privateConstructorUsedError;
  DateTime get occurredAt => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;

  /// Create a copy of TransactionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TransactionModelCopyWith<TransactionModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransactionModelCopyWith<$Res> {
  factory $TransactionModelCopyWith(
          TransactionModel value, $Res Function(TransactionModel) then) =
      _$TransactionModelCopyWithImpl<$Res, TransactionModel>;
  @useResult
  $Res call(
      {int id,
      String? clientUuid,
      String type,
      Decimal amount,
      String currency,
      Decimal exchangeRate,
      Decimal amountUsd,
      String paymentMethod,
      String? category,
      String? categoryLabel,
      CustomerRefModel? customer,
      TransactionInvoiceRefModel? invoice,
      String? description,
      String? rawInput,
      DateTime occurredAt,
      DateTime createdAt,
      DateTime updatedAt});

  $CustomerRefModelCopyWith<$Res>? get customer;
  $TransactionInvoiceRefModelCopyWith<$Res>? get invoice;
}

/// @nodoc
class _$TransactionModelCopyWithImpl<$Res, $Val extends TransactionModel>
    implements $TransactionModelCopyWith<$Res> {
  _$TransactionModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TransactionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? clientUuid = freezed,
    Object? type = null,
    Object? amount = null,
    Object? currency = null,
    Object? exchangeRate = null,
    Object? amountUsd = null,
    Object? paymentMethod = null,
    Object? category = freezed,
    Object? categoryLabel = freezed,
    Object? customer = freezed,
    Object? invoice = freezed,
    Object? description = freezed,
    Object? rawInput = freezed,
    Object? occurredAt = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      clientUuid: freezed == clientUuid
          ? _value.clientUuid
          : clientUuid // ignore: cast_nullable_to_non_nullable
              as String?,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as Decimal,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      exchangeRate: null == exchangeRate
          ? _value.exchangeRate
          : exchangeRate // ignore: cast_nullable_to_non_nullable
              as Decimal,
      amountUsd: null == amountUsd
          ? _value.amountUsd
          : amountUsd // ignore: cast_nullable_to_non_nullable
              as Decimal,
      paymentMethod: null == paymentMethod
          ? _value.paymentMethod
          : paymentMethod // ignore: cast_nullable_to_non_nullable
              as String,
      category: freezed == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String?,
      categoryLabel: freezed == categoryLabel
          ? _value.categoryLabel
          : categoryLabel // ignore: cast_nullable_to_non_nullable
              as String?,
      customer: freezed == customer
          ? _value.customer
          : customer // ignore: cast_nullable_to_non_nullable
              as CustomerRefModel?,
      invoice: freezed == invoice
          ? _value.invoice
          : invoice // ignore: cast_nullable_to_non_nullable
              as TransactionInvoiceRefModel?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      rawInput: freezed == rawInput
          ? _value.rawInput
          : rawInput // ignore: cast_nullable_to_non_nullable
              as String?,
      occurredAt: null == occurredAt
          ? _value.occurredAt
          : occurredAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }

  /// Create a copy of TransactionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CustomerRefModelCopyWith<$Res>? get customer {
    if (_value.customer == null) {
      return null;
    }

    return $CustomerRefModelCopyWith<$Res>(_value.customer!, (value) {
      return _then(_value.copyWith(customer: value) as $Val);
    });
  }

  /// Create a copy of TransactionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TransactionInvoiceRefModelCopyWith<$Res>? get invoice {
    if (_value.invoice == null) {
      return null;
    }

    return $TransactionInvoiceRefModelCopyWith<$Res>(_value.invoice!, (value) {
      return _then(_value.copyWith(invoice: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$TransactionModelImplCopyWith<$Res>
    implements $TransactionModelCopyWith<$Res> {
  factory _$$TransactionModelImplCopyWith(_$TransactionModelImpl value,
          $Res Function(_$TransactionModelImpl) then) =
      __$$TransactionModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String? clientUuid,
      String type,
      Decimal amount,
      String currency,
      Decimal exchangeRate,
      Decimal amountUsd,
      String paymentMethod,
      String? category,
      String? categoryLabel,
      CustomerRefModel? customer,
      TransactionInvoiceRefModel? invoice,
      String? description,
      String? rawInput,
      DateTime occurredAt,
      DateTime createdAt,
      DateTime updatedAt});

  @override
  $CustomerRefModelCopyWith<$Res>? get customer;
  @override
  $TransactionInvoiceRefModelCopyWith<$Res>? get invoice;
}

/// @nodoc
class __$$TransactionModelImplCopyWithImpl<$Res>
    extends _$TransactionModelCopyWithImpl<$Res, _$TransactionModelImpl>
    implements _$$TransactionModelImplCopyWith<$Res> {
  __$$TransactionModelImplCopyWithImpl(_$TransactionModelImpl _value,
      $Res Function(_$TransactionModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of TransactionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? clientUuid = freezed,
    Object? type = null,
    Object? amount = null,
    Object? currency = null,
    Object? exchangeRate = null,
    Object? amountUsd = null,
    Object? paymentMethod = null,
    Object? category = freezed,
    Object? categoryLabel = freezed,
    Object? customer = freezed,
    Object? invoice = freezed,
    Object? description = freezed,
    Object? rawInput = freezed,
    Object? occurredAt = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_$TransactionModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      clientUuid: freezed == clientUuid
          ? _value.clientUuid
          : clientUuid // ignore: cast_nullable_to_non_nullable
              as String?,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as Decimal,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      exchangeRate: null == exchangeRate
          ? _value.exchangeRate
          : exchangeRate // ignore: cast_nullable_to_non_nullable
              as Decimal,
      amountUsd: null == amountUsd
          ? _value.amountUsd
          : amountUsd // ignore: cast_nullable_to_non_nullable
              as Decimal,
      paymentMethod: null == paymentMethod
          ? _value.paymentMethod
          : paymentMethod // ignore: cast_nullable_to_non_nullable
              as String,
      category: freezed == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String?,
      categoryLabel: freezed == categoryLabel
          ? _value.categoryLabel
          : categoryLabel // ignore: cast_nullable_to_non_nullable
              as String?,
      customer: freezed == customer
          ? _value.customer
          : customer // ignore: cast_nullable_to_non_nullable
              as CustomerRefModel?,
      invoice: freezed == invoice
          ? _value.invoice
          : invoice // ignore: cast_nullable_to_non_nullable
              as TransactionInvoiceRefModel?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      rawInput: freezed == rawInput
          ? _value.rawInput
          : rawInput // ignore: cast_nullable_to_non_nullable
              as String?,
      occurredAt: null == occurredAt
          ? _value.occurredAt
          : occurredAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable(createToJson: false)
class _$TransactionModelImpl extends _TransactionModel {
  const _$TransactionModelImpl(
      {required this.id,
      this.clientUuid,
      required this.type,
      required this.amount,
      required this.currency,
      required this.exchangeRate,
      required this.amountUsd,
      required this.paymentMethod,
      this.category,
      this.categoryLabel,
      this.customer,
      this.invoice,
      this.description,
      this.rawInput,
      required this.occurredAt,
      required this.createdAt,
      required this.updatedAt})
      : super._();

  factory _$TransactionModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$TransactionModelImplFromJson(json);

  @override
  final int id;
  @override
  final String? clientUuid;
  @override
  final String type;
  @override
  final Decimal amount;
  @override
  final String currency;
  @override
  final Decimal exchangeRate;
  @override
  final Decimal amountUsd;
  @override
  final String paymentMethod;
  @override
  final String? category;
  @override
  final String? categoryLabel;
  @override
  final CustomerRefModel? customer;
  @override
  final TransactionInvoiceRefModel? invoice;
  @override
  final String? description;
  @override
  final String? rawInput;
  @override
  final DateTime occurredAt;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;

  @override
  String toString() {
    return 'TransactionModel(id: $id, clientUuid: $clientUuid, type: $type, amount: $amount, currency: $currency, exchangeRate: $exchangeRate, amountUsd: $amountUsd, paymentMethod: $paymentMethod, category: $category, categoryLabel: $categoryLabel, customer: $customer, invoice: $invoice, description: $description, rawInput: $rawInput, occurredAt: $occurredAt, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransactionModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.clientUuid, clientUuid) ||
                other.clientUuid == clientUuid) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.exchangeRate, exchangeRate) ||
                other.exchangeRate == exchangeRate) &&
            (identical(other.amountUsd, amountUsd) ||
                other.amountUsd == amountUsd) &&
            (identical(other.paymentMethod, paymentMethod) ||
                other.paymentMethod == paymentMethod) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.categoryLabel, categoryLabel) ||
                other.categoryLabel == categoryLabel) &&
            (identical(other.customer, customer) ||
                other.customer == customer) &&
            (identical(other.invoice, invoice) || other.invoice == invoice) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.rawInput, rawInput) ||
                other.rawInput == rawInput) &&
            (identical(other.occurredAt, occurredAt) ||
                other.occurredAt == occurredAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      clientUuid,
      type,
      amount,
      currency,
      exchangeRate,
      amountUsd,
      paymentMethod,
      category,
      categoryLabel,
      customer,
      invoice,
      description,
      rawInput,
      occurredAt,
      createdAt,
      updatedAt);

  /// Create a copy of TransactionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TransactionModelImplCopyWith<_$TransactionModelImpl> get copyWith =>
      __$$TransactionModelImplCopyWithImpl<_$TransactionModelImpl>(
          this, _$identity);
}

abstract class _TransactionModel extends TransactionModel {
  const factory _TransactionModel(
      {required final int id,
      final String? clientUuid,
      required final String type,
      required final Decimal amount,
      required final String currency,
      required final Decimal exchangeRate,
      required final Decimal amountUsd,
      required final String paymentMethod,
      final String? category,
      final String? categoryLabel,
      final CustomerRefModel? customer,
      final TransactionInvoiceRefModel? invoice,
      final String? description,
      final String? rawInput,
      required final DateTime occurredAt,
      required final DateTime createdAt,
      required final DateTime updatedAt}) = _$TransactionModelImpl;
  const _TransactionModel._() : super._();

  factory _TransactionModel.fromJson(Map<String, dynamic> json) =
      _$TransactionModelImpl.fromJson;

  @override
  int get id;
  @override
  String? get clientUuid;
  @override
  String get type;
  @override
  Decimal get amount;
  @override
  String get currency;
  @override
  Decimal get exchangeRate;
  @override
  Decimal get amountUsd;
  @override
  String get paymentMethod;
  @override
  String? get category;
  @override
  String? get categoryLabel;
  @override
  CustomerRefModel? get customer;
  @override
  TransactionInvoiceRefModel? get invoice;
  @override
  String? get description;
  @override
  String? get rawInput;
  @override
  DateTime get occurredAt;
  @override
  DateTime get createdAt;
  @override
  DateTime get updatedAt;

  /// Create a copy of TransactionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TransactionModelImplCopyWith<_$TransactionModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
