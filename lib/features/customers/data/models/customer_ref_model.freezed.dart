// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'customer_ref_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CustomerRefModel _$CustomerRefModelFromJson(Map<String, dynamic> json) {
  return _CustomerRefModel.fromJson(json);
}

/// @nodoc
mixin _$CustomerRefModel {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;

  /// Create a copy of CustomerRefModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CustomerRefModelCopyWith<CustomerRefModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CustomerRefModelCopyWith<$Res> {
  factory $CustomerRefModelCopyWith(
          CustomerRefModel value, $Res Function(CustomerRefModel) then) =
      _$CustomerRefModelCopyWithImpl<$Res, CustomerRefModel>;
  @useResult
  $Res call({int id, String name});
}

/// @nodoc
class _$CustomerRefModelCopyWithImpl<$Res, $Val extends CustomerRefModel>
    implements $CustomerRefModelCopyWith<$Res> {
  _$CustomerRefModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CustomerRefModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CustomerRefModelImplCopyWith<$Res>
    implements $CustomerRefModelCopyWith<$Res> {
  factory _$$CustomerRefModelImplCopyWith(_$CustomerRefModelImpl value,
          $Res Function(_$CustomerRefModelImpl) then) =
      __$$CustomerRefModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String name});
}

/// @nodoc
class __$$CustomerRefModelImplCopyWithImpl<$Res>
    extends _$CustomerRefModelCopyWithImpl<$Res, _$CustomerRefModelImpl>
    implements _$$CustomerRefModelImplCopyWith<$Res> {
  __$$CustomerRefModelImplCopyWithImpl(_$CustomerRefModelImpl _value,
      $Res Function(_$CustomerRefModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of CustomerRefModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
  }) {
    return _then(_$CustomerRefModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable(createToJson: false)
class _$CustomerRefModelImpl extends _CustomerRefModel {
  const _$CustomerRefModelImpl({required this.id, required this.name})
      : super._();

  factory _$CustomerRefModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CustomerRefModelImplFromJson(json);

  @override
  final int id;
  @override
  final String name;

  @override
  String toString() {
    return 'CustomerRefModel(id: $id, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CustomerRefModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name);

  /// Create a copy of CustomerRefModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CustomerRefModelImplCopyWith<_$CustomerRefModelImpl> get copyWith =>
      __$$CustomerRefModelImplCopyWithImpl<_$CustomerRefModelImpl>(
          this, _$identity);
}

abstract class _CustomerRefModel extends CustomerRefModel {
  const factory _CustomerRefModel(
      {required final int id,
      required final String name}) = _$CustomerRefModelImpl;
  const _CustomerRefModel._() : super._();

  factory _CustomerRefModel.fromJson(Map<String, dynamic> json) =
      _$CustomerRefModelImpl.fromJson;

  @override
  int get id;
  @override
  String get name;

  /// Create a copy of CustomerRefModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CustomerRefModelImplCopyWith<_$CustomerRefModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
