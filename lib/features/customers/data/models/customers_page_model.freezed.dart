// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'customers_page_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CustomersPageModel _$CustomersPageModelFromJson(Map<String, dynamic> json) {
  return _CustomersPageModel.fromJson(json);
}

/// @nodoc
mixin _$CustomersPageModel {
  List<CustomerModel> get data => throw _privateConstructorUsedError;
  CustomersSummaryModel get summary => throw _privateConstructorUsedError;
  int get total => throw _privateConstructorUsedError;
  int get currentPage => throw _privateConstructorUsedError;
  int get lastPage => throw _privateConstructorUsedError;

  /// Create a copy of CustomersPageModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CustomersPageModelCopyWith<CustomersPageModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CustomersPageModelCopyWith<$Res> {
  factory $CustomersPageModelCopyWith(
          CustomersPageModel value, $Res Function(CustomersPageModel) then) =
      _$CustomersPageModelCopyWithImpl<$Res, CustomersPageModel>;
  @useResult
  $Res call(
      {List<CustomerModel> data,
      CustomersSummaryModel summary,
      int total,
      int currentPage,
      int lastPage});

  $CustomersSummaryModelCopyWith<$Res> get summary;
}

/// @nodoc
class _$CustomersPageModelCopyWithImpl<$Res, $Val extends CustomersPageModel>
    implements $CustomersPageModelCopyWith<$Res> {
  _$CustomersPageModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CustomersPageModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? summary = null,
    Object? total = null,
    Object? currentPage = null,
    Object? lastPage = null,
  }) {
    return _then(_value.copyWith(
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as List<CustomerModel>,
      summary: null == summary
          ? _value.summary
          : summary // ignore: cast_nullable_to_non_nullable
              as CustomersSummaryModel,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
      currentPage: null == currentPage
          ? _value.currentPage
          : currentPage // ignore: cast_nullable_to_non_nullable
              as int,
      lastPage: null == lastPage
          ? _value.lastPage
          : lastPage // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }

  /// Create a copy of CustomersPageModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CustomersSummaryModelCopyWith<$Res> get summary {
    return $CustomersSummaryModelCopyWith<$Res>(_value.summary, (value) {
      return _then(_value.copyWith(summary: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CustomersPageModelImplCopyWith<$Res>
    implements $CustomersPageModelCopyWith<$Res> {
  factory _$$CustomersPageModelImplCopyWith(_$CustomersPageModelImpl value,
          $Res Function(_$CustomersPageModelImpl) then) =
      __$$CustomersPageModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<CustomerModel> data,
      CustomersSummaryModel summary,
      int total,
      int currentPage,
      int lastPage});

  @override
  $CustomersSummaryModelCopyWith<$Res> get summary;
}

/// @nodoc
class __$$CustomersPageModelImplCopyWithImpl<$Res>
    extends _$CustomersPageModelCopyWithImpl<$Res, _$CustomersPageModelImpl>
    implements _$$CustomersPageModelImplCopyWith<$Res> {
  __$$CustomersPageModelImplCopyWithImpl(_$CustomersPageModelImpl _value,
      $Res Function(_$CustomersPageModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of CustomersPageModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? summary = null,
    Object? total = null,
    Object? currentPage = null,
    Object? lastPage = null,
  }) {
    return _then(_$CustomersPageModelImpl(
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<CustomerModel>,
      summary: null == summary
          ? _value.summary
          : summary // ignore: cast_nullable_to_non_nullable
              as CustomersSummaryModel,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
      currentPage: null == currentPage
          ? _value.currentPage
          : currentPage // ignore: cast_nullable_to_non_nullable
              as int,
      lastPage: null == lastPage
          ? _value.lastPage
          : lastPage // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable(createToJson: false)
class _$CustomersPageModelImpl extends _CustomersPageModel {
  const _$CustomersPageModelImpl(
      {required final List<CustomerModel> data,
      required this.summary,
      this.total = 0,
      this.currentPage = 1,
      this.lastPage = 1})
      : _data = data,
        super._();

  factory _$CustomersPageModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CustomersPageModelImplFromJson(json);

  final List<CustomerModel> _data;
  @override
  List<CustomerModel> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  final CustomersSummaryModel summary;
  @override
  @JsonKey()
  final int total;
  @override
  @JsonKey()
  final int currentPage;
  @override
  @JsonKey()
  final int lastPage;

  @override
  String toString() {
    return 'CustomersPageModel(data: $data, summary: $summary, total: $total, currentPage: $currentPage, lastPage: $lastPage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CustomersPageModelImpl &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.summary, summary) || other.summary == summary) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.currentPage, currentPage) ||
                other.currentPage == currentPage) &&
            (identical(other.lastPage, lastPage) ||
                other.lastPage == lastPage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_data),
      summary,
      total,
      currentPage,
      lastPage);

  /// Create a copy of CustomersPageModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CustomersPageModelImplCopyWith<_$CustomersPageModelImpl> get copyWith =>
      __$$CustomersPageModelImplCopyWithImpl<_$CustomersPageModelImpl>(
          this, _$identity);
}

abstract class _CustomersPageModel extends CustomersPageModel {
  const factory _CustomersPageModel(
      {required final List<CustomerModel> data,
      required final CustomersSummaryModel summary,
      final int total,
      final int currentPage,
      final int lastPage}) = _$CustomersPageModelImpl;
  const _CustomersPageModel._() : super._();

  factory _CustomersPageModel.fromJson(Map<String, dynamic> json) =
      _$CustomersPageModelImpl.fromJson;

  @override
  List<CustomerModel> get data;
  @override
  CustomersSummaryModel get summary;
  @override
  int get total;
  @override
  int get currentPage;
  @override
  int get lastPage;

  /// Create a copy of CustomersPageModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CustomersPageModelImplCopyWith<_$CustomersPageModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
