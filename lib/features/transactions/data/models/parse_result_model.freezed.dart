// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'parse_result_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ParseResultModel _$ParseResultModelFromJson(Map<String, dynamic> json) {
  return _ParseResultModel.fromJson(json);
}

/// @nodoc
mixin _$ParseResultModel {
  String? get type => throw _privateConstructorUsedError;
  Decimal? get amount => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  String get paymentMethod => throw _privateConstructorUsedError;
  String? get category => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get customerName => throw _privateConstructorUsedError;
  int? get customerId => throw _privateConstructorUsedError;
  DateTime? get occurredAt => throw _privateConstructorUsedError;
  String get confidence => throw _privateConstructorUsedError;
  List<String> get missingFields => throw _privateConstructorUsedError;

  /// Create a copy of ParseResultModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ParseResultModelCopyWith<ParseResultModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ParseResultModelCopyWith<$Res> {
  factory $ParseResultModelCopyWith(
          ParseResultModel value, $Res Function(ParseResultModel) then) =
      _$ParseResultModelCopyWithImpl<$Res, ParseResultModel>;
  @useResult
  $Res call(
      {String? type,
      Decimal? amount,
      String currency,
      String paymentMethod,
      String? category,
      String? description,
      String? customerName,
      int? customerId,
      DateTime? occurredAt,
      String confidence,
      List<String> missingFields});
}

/// @nodoc
class _$ParseResultModelCopyWithImpl<$Res, $Val extends ParseResultModel>
    implements $ParseResultModelCopyWith<$Res> {
  _$ParseResultModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ParseResultModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = freezed,
    Object? amount = freezed,
    Object? currency = null,
    Object? paymentMethod = null,
    Object? category = freezed,
    Object? description = freezed,
    Object? customerName = freezed,
    Object? customerId = freezed,
    Object? occurredAt = freezed,
    Object? confidence = null,
    Object? missingFields = null,
  }) {
    return _then(_value.copyWith(
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String?,
      amount: freezed == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as Decimal?,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      paymentMethod: null == paymentMethod
          ? _value.paymentMethod
          : paymentMethod // ignore: cast_nullable_to_non_nullable
              as String,
      category: freezed == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      customerName: freezed == customerName
          ? _value.customerName
          : customerName // ignore: cast_nullable_to_non_nullable
              as String?,
      customerId: freezed == customerId
          ? _value.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as int?,
      occurredAt: freezed == occurredAt
          ? _value.occurredAt
          : occurredAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      confidence: null == confidence
          ? _value.confidence
          : confidence // ignore: cast_nullable_to_non_nullable
              as String,
      missingFields: null == missingFields
          ? _value.missingFields
          : missingFields // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ParseResultModelImplCopyWith<$Res>
    implements $ParseResultModelCopyWith<$Res> {
  factory _$$ParseResultModelImplCopyWith(_$ParseResultModelImpl value,
          $Res Function(_$ParseResultModelImpl) then) =
      __$$ParseResultModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? type,
      Decimal? amount,
      String currency,
      String paymentMethod,
      String? category,
      String? description,
      String? customerName,
      int? customerId,
      DateTime? occurredAt,
      String confidence,
      List<String> missingFields});
}

/// @nodoc
class __$$ParseResultModelImplCopyWithImpl<$Res>
    extends _$ParseResultModelCopyWithImpl<$Res, _$ParseResultModelImpl>
    implements _$$ParseResultModelImplCopyWith<$Res> {
  __$$ParseResultModelImplCopyWithImpl(_$ParseResultModelImpl _value,
      $Res Function(_$ParseResultModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of ParseResultModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = freezed,
    Object? amount = freezed,
    Object? currency = null,
    Object? paymentMethod = null,
    Object? category = freezed,
    Object? description = freezed,
    Object? customerName = freezed,
    Object? customerId = freezed,
    Object? occurredAt = freezed,
    Object? confidence = null,
    Object? missingFields = null,
  }) {
    return _then(_$ParseResultModelImpl(
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String?,
      amount: freezed == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as Decimal?,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      paymentMethod: null == paymentMethod
          ? _value.paymentMethod
          : paymentMethod // ignore: cast_nullable_to_non_nullable
              as String,
      category: freezed == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      customerName: freezed == customerName
          ? _value.customerName
          : customerName // ignore: cast_nullable_to_non_nullable
              as String?,
      customerId: freezed == customerId
          ? _value.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as int?,
      occurredAt: freezed == occurredAt
          ? _value.occurredAt
          : occurredAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      confidence: null == confidence
          ? _value.confidence
          : confidence // ignore: cast_nullable_to_non_nullable
              as String,
      missingFields: null == missingFields
          ? _value._missingFields
          : missingFields // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc
@JsonSerializable(createToJson: false)
class _$ParseResultModelImpl extends _ParseResultModel {
  const _$ParseResultModelImpl(
      {this.type,
      this.amount,
      required this.currency,
      required this.paymentMethod,
      this.category,
      this.description,
      this.customerName,
      this.customerId,
      this.occurredAt,
      required this.confidence,
      required final List<String> missingFields})
      : _missingFields = missingFields,
        super._();

  factory _$ParseResultModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ParseResultModelImplFromJson(json);

  @override
  final String? type;
  @override
  final Decimal? amount;
  @override
  final String currency;
  @override
  final String paymentMethod;
  @override
  final String? category;
  @override
  final String? description;
  @override
  final String? customerName;
  @override
  final int? customerId;
  @override
  final DateTime? occurredAt;
  @override
  final String confidence;
  final List<String> _missingFields;
  @override
  List<String> get missingFields {
    if (_missingFields is EqualUnmodifiableListView) return _missingFields;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_missingFields);
  }

  @override
  String toString() {
    return 'ParseResultModel(type: $type, amount: $amount, currency: $currency, paymentMethod: $paymentMethod, category: $category, description: $description, customerName: $customerName, customerId: $customerId, occurredAt: $occurredAt, confidence: $confidence, missingFields: $missingFields)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ParseResultModelImpl &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.paymentMethod, paymentMethod) ||
                other.paymentMethod == paymentMethod) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.customerName, customerName) ||
                other.customerName == customerName) &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId) &&
            (identical(other.occurredAt, occurredAt) ||
                other.occurredAt == occurredAt) &&
            (identical(other.confidence, confidence) ||
                other.confidence == confidence) &&
            const DeepCollectionEquality()
                .equals(other._missingFields, _missingFields));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      type,
      amount,
      currency,
      paymentMethod,
      category,
      description,
      customerName,
      customerId,
      occurredAt,
      confidence,
      const DeepCollectionEquality().hash(_missingFields));

  /// Create a copy of ParseResultModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ParseResultModelImplCopyWith<_$ParseResultModelImpl> get copyWith =>
      __$$ParseResultModelImplCopyWithImpl<_$ParseResultModelImpl>(
          this, _$identity);
}

abstract class _ParseResultModel extends ParseResultModel {
  const factory _ParseResultModel(
      {final String? type,
      final Decimal? amount,
      required final String currency,
      required final String paymentMethod,
      final String? category,
      final String? description,
      final String? customerName,
      final int? customerId,
      final DateTime? occurredAt,
      required final String confidence,
      required final List<String> missingFields}) = _$ParseResultModelImpl;
  const _ParseResultModel._() : super._();

  factory _ParseResultModel.fromJson(Map<String, dynamic> json) =
      _$ParseResultModelImpl.fromJson;

  @override
  String? get type;
  @override
  Decimal? get amount;
  @override
  String get currency;
  @override
  String get paymentMethod;
  @override
  String? get category;
  @override
  String? get description;
  @override
  String? get customerName;
  @override
  int? get customerId;
  @override
  DateTime? get occurredAt;
  @override
  String get confidence;
  @override
  List<String> get missingFields;

  /// Create a copy of ParseResultModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ParseResultModelImplCopyWith<_$ParseResultModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
