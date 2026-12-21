// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'invoices_page_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

InvoicesPageModel _$InvoicesPageModelFromJson(Map<String, dynamic> json) {
  return _InvoicesPageModel.fromJson(json);
}

/// @nodoc
mixin _$InvoicesPageModel {
  List<InvoiceModel> get data => throw _privateConstructorUsedError;
  InvoicesSummaryModel get summary => throw _privateConstructorUsedError;
  int get total => throw _privateConstructorUsedError;
  int get currentPage => throw _privateConstructorUsedError;
  int get lastPage => throw _privateConstructorUsedError;

  /// Create a copy of InvoicesPageModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InvoicesPageModelCopyWith<InvoicesPageModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InvoicesPageModelCopyWith<$Res> {
  factory $InvoicesPageModelCopyWith(
          InvoicesPageModel value, $Res Function(InvoicesPageModel) then) =
      _$InvoicesPageModelCopyWithImpl<$Res, InvoicesPageModel>;
  @useResult
  $Res call(
      {List<InvoiceModel> data,
      InvoicesSummaryModel summary,
      int total,
      int currentPage,
      int lastPage});

  $InvoicesSummaryModelCopyWith<$Res> get summary;
}

/// @nodoc
class _$InvoicesPageModelCopyWithImpl<$Res, $Val extends InvoicesPageModel>
    implements $InvoicesPageModelCopyWith<$Res> {
  _$InvoicesPageModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InvoicesPageModel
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
              as List<InvoiceModel>,
      summary: null == summary
          ? _value.summary
          : summary // ignore: cast_nullable_to_non_nullable
              as InvoicesSummaryModel,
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

  /// Create a copy of InvoicesPageModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $InvoicesSummaryModelCopyWith<$Res> get summary {
    return $InvoicesSummaryModelCopyWith<$Res>(_value.summary, (value) {
      return _then(_value.copyWith(summary: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$InvoicesPageModelImplCopyWith<$Res>
    implements $InvoicesPageModelCopyWith<$Res> {
  factory _$$InvoicesPageModelImplCopyWith(_$InvoicesPageModelImpl value,
          $Res Function(_$InvoicesPageModelImpl) then) =
      __$$InvoicesPageModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<InvoiceModel> data,
      InvoicesSummaryModel summary,
      int total,
      int currentPage,
      int lastPage});

  @override
  $InvoicesSummaryModelCopyWith<$Res> get summary;
}

/// @nodoc
class __$$InvoicesPageModelImplCopyWithImpl<$Res>
    extends _$InvoicesPageModelCopyWithImpl<$Res, _$InvoicesPageModelImpl>
    implements _$$InvoicesPageModelImplCopyWith<$Res> {
  __$$InvoicesPageModelImplCopyWithImpl(_$InvoicesPageModelImpl _value,
      $Res Function(_$InvoicesPageModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of InvoicesPageModel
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
    return _then(_$InvoicesPageModelImpl(
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<InvoiceModel>,
      summary: null == summary
          ? _value.summary
          : summary // ignore: cast_nullable_to_non_nullable
              as InvoicesSummaryModel,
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
class _$InvoicesPageModelImpl extends _InvoicesPageModel {
  const _$InvoicesPageModelImpl(
      {required final List<InvoiceModel> data,
      required this.summary,
      this.total = 0,
      this.currentPage = 1,
      this.lastPage = 1})
      : _data = data,
        super._();

  factory _$InvoicesPageModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$InvoicesPageModelImplFromJson(json);

  final List<InvoiceModel> _data;
  @override
  List<InvoiceModel> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  final InvoicesSummaryModel summary;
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
    return 'InvoicesPageModel(data: $data, summary: $summary, total: $total, currentPage: $currentPage, lastPage: $lastPage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InvoicesPageModelImpl &&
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

  /// Create a copy of InvoicesPageModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InvoicesPageModelImplCopyWith<_$InvoicesPageModelImpl> get copyWith =>
      __$$InvoicesPageModelImplCopyWithImpl<_$InvoicesPageModelImpl>(
          this, _$identity);
}

abstract class _InvoicesPageModel extends InvoicesPageModel {
  const factory _InvoicesPageModel(
      {required final List<InvoiceModel> data,
      required final InvoicesSummaryModel summary,
      final int total,
      final int currentPage,
      final int lastPage}) = _$InvoicesPageModelImpl;
  const _InvoicesPageModel._() : super._();

  factory _InvoicesPageModel.fromJson(Map<String, dynamic> json) =
      _$InvoicesPageModelImpl.fromJson;

  @override
  List<InvoiceModel> get data;
  @override
  InvoicesSummaryModel get summary;
  @override
  int get total;
  @override
  int get currentPage;
  @override
  int get lastPage;

  /// Create a copy of InvoicesPageModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InvoicesPageModelImplCopyWith<_$InvoicesPageModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
