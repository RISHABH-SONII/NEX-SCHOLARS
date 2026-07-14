// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'alerts_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$AlertsState {
  bool get loading => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;
  List<AlertModel> get data => throw _privateConstructorUsedError;
  AlertModel? get selectedAlert => throw _privateConstructorUsedError;
  String get searchQuery => throw _privateConstructorUsedError;
  String get severityFilter => throw _privateConstructorUsedError;
  String get statusFilter => throw _privateConstructorUsedError;
  int get page => throw _privateConstructorUsedError;
  int get pageSize => throw _privateConstructorUsedError;
  String get sortBy => throw _privateConstructorUsedError;
  bool get sortDescending => throw _privateConstructorUsedError;
  List<String> get selectedItems => throw _privateConstructorUsedError;

  /// Create a copy of AlertsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AlertsStateCopyWith<AlertsState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AlertsStateCopyWith<$Res> {
  factory $AlertsStateCopyWith(
          AlertsState value, $Res Function(AlertsState) then) =
      _$AlertsStateCopyWithImpl<$Res, AlertsState>;
  @useResult
  $Res call(
      {bool loading,
      String? error,
      List<AlertModel> data,
      AlertModel? selectedAlert,
      String searchQuery,
      String severityFilter,
      String statusFilter,
      int page,
      int pageSize,
      String sortBy,
      bool sortDescending,
      List<String> selectedItems});

  $AlertModelCopyWith<$Res>? get selectedAlert;
}

/// @nodoc
class _$AlertsStateCopyWithImpl<$Res, $Val extends AlertsState>
    implements $AlertsStateCopyWith<$Res> {
  _$AlertsStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AlertsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? loading = null,
    Object? error = freezed,
    Object? data = null,
    Object? selectedAlert = freezed,
    Object? searchQuery = null,
    Object? severityFilter = null,
    Object? statusFilter = null,
    Object? page = null,
    Object? pageSize = null,
    Object? sortBy = null,
    Object? sortDescending = null,
    Object? selectedItems = null,
  }) {
    return _then(_value.copyWith(
      loading: null == loading
          ? _value.loading
          : loading // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as List<AlertModel>,
      selectedAlert: freezed == selectedAlert
          ? _value.selectedAlert
          : selectedAlert // ignore: cast_nullable_to_non_nullable
              as AlertModel?,
      searchQuery: null == searchQuery
          ? _value.searchQuery
          : searchQuery // ignore: cast_nullable_to_non_nullable
              as String,
      severityFilter: null == severityFilter
          ? _value.severityFilter
          : severityFilter // ignore: cast_nullable_to_non_nullable
              as String,
      statusFilter: null == statusFilter
          ? _value.statusFilter
          : statusFilter // ignore: cast_nullable_to_non_nullable
              as String,
      page: null == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as int,
      pageSize: null == pageSize
          ? _value.pageSize
          : pageSize // ignore: cast_nullable_to_non_nullable
              as int,
      sortBy: null == sortBy
          ? _value.sortBy
          : sortBy // ignore: cast_nullable_to_non_nullable
              as String,
      sortDescending: null == sortDescending
          ? _value.sortDescending
          : sortDescending // ignore: cast_nullable_to_non_nullable
              as bool,
      selectedItems: null == selectedItems
          ? _value.selectedItems
          : selectedItems // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ) as $Val);
  }

  /// Create a copy of AlertsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AlertModelCopyWith<$Res>? get selectedAlert {
    if (_value.selectedAlert == null) {
      return null;
    }

    return $AlertModelCopyWith<$Res>(_value.selectedAlert!, (value) {
      return _then(_value.copyWith(selectedAlert: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AlertsStateImplCopyWith<$Res>
    implements $AlertsStateCopyWith<$Res> {
  factory _$$AlertsStateImplCopyWith(
          _$AlertsStateImpl value, $Res Function(_$AlertsStateImpl) then) =
      __$$AlertsStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool loading,
      String? error,
      List<AlertModel> data,
      AlertModel? selectedAlert,
      String searchQuery,
      String severityFilter,
      String statusFilter,
      int page,
      int pageSize,
      String sortBy,
      bool sortDescending,
      List<String> selectedItems});

  @override
  $AlertModelCopyWith<$Res>? get selectedAlert;
}

/// @nodoc
class __$$AlertsStateImplCopyWithImpl<$Res>
    extends _$AlertsStateCopyWithImpl<$Res, _$AlertsStateImpl>
    implements _$$AlertsStateImplCopyWith<$Res> {
  __$$AlertsStateImplCopyWithImpl(
      _$AlertsStateImpl _value, $Res Function(_$AlertsStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of AlertsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? loading = null,
    Object? error = freezed,
    Object? data = null,
    Object? selectedAlert = freezed,
    Object? searchQuery = null,
    Object? severityFilter = null,
    Object? statusFilter = null,
    Object? page = null,
    Object? pageSize = null,
    Object? sortBy = null,
    Object? sortDescending = null,
    Object? selectedItems = null,
  }) {
    return _then(_$AlertsStateImpl(
      loading: null == loading
          ? _value.loading
          : loading // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<AlertModel>,
      selectedAlert: freezed == selectedAlert
          ? _value.selectedAlert
          : selectedAlert // ignore: cast_nullable_to_non_nullable
              as AlertModel?,
      searchQuery: null == searchQuery
          ? _value.searchQuery
          : searchQuery // ignore: cast_nullable_to_non_nullable
              as String,
      severityFilter: null == severityFilter
          ? _value.severityFilter
          : severityFilter // ignore: cast_nullable_to_non_nullable
              as String,
      statusFilter: null == statusFilter
          ? _value.statusFilter
          : statusFilter // ignore: cast_nullable_to_non_nullable
              as String,
      page: null == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as int,
      pageSize: null == pageSize
          ? _value.pageSize
          : pageSize // ignore: cast_nullable_to_non_nullable
              as int,
      sortBy: null == sortBy
          ? _value.sortBy
          : sortBy // ignore: cast_nullable_to_non_nullable
              as String,
      sortDescending: null == sortDescending
          ? _value.sortDescending
          : sortDescending // ignore: cast_nullable_to_non_nullable
              as bool,
      selectedItems: null == selectedItems
          ? _value._selectedItems
          : selectedItems // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc

class _$AlertsStateImpl implements _AlertsState {
  const _$AlertsStateImpl(
      {this.loading = false,
      this.error,
      final List<AlertModel> data = const <AlertModel>[],
      this.selectedAlert,
      this.searchQuery = '',
      this.severityFilter = 'All',
      this.statusFilter = 'All',
      this.page = 1,
      this.pageSize = 10,
      this.sortBy = 'timestamp',
      this.sortDescending = true,
      final List<String> selectedItems = const <String>[]})
      : _data = data,
        _selectedItems = selectedItems;

  @override
  @JsonKey()
  final bool loading;
  @override
  final String? error;
  final List<AlertModel> _data;
  @override
  @JsonKey()
  List<AlertModel> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  final AlertModel? selectedAlert;
  @override
  @JsonKey()
  final String searchQuery;
  @override
  @JsonKey()
  final String severityFilter;
  @override
  @JsonKey()
  final String statusFilter;
  @override
  @JsonKey()
  final int page;
  @override
  @JsonKey()
  final int pageSize;
  @override
  @JsonKey()
  final String sortBy;
  @override
  @JsonKey()
  final bool sortDescending;
  final List<String> _selectedItems;
  @override
  @JsonKey()
  List<String> get selectedItems {
    if (_selectedItems is EqualUnmodifiableListView) return _selectedItems;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_selectedItems);
  }

  @override
  String toString() {
    return 'AlertsState(loading: $loading, error: $error, data: $data, selectedAlert: $selectedAlert, searchQuery: $searchQuery, severityFilter: $severityFilter, statusFilter: $statusFilter, page: $page, pageSize: $pageSize, sortBy: $sortBy, sortDescending: $sortDescending, selectedItems: $selectedItems)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AlertsStateImpl &&
            (identical(other.loading, loading) || other.loading == loading) &&
            (identical(other.error, error) || other.error == error) &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.selectedAlert, selectedAlert) ||
                other.selectedAlert == selectedAlert) &&
            (identical(other.searchQuery, searchQuery) ||
                other.searchQuery == searchQuery) &&
            (identical(other.severityFilter, severityFilter) ||
                other.severityFilter == severityFilter) &&
            (identical(other.statusFilter, statusFilter) ||
                other.statusFilter == statusFilter) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.pageSize, pageSize) ||
                other.pageSize == pageSize) &&
            (identical(other.sortBy, sortBy) || other.sortBy == sortBy) &&
            (identical(other.sortDescending, sortDescending) ||
                other.sortDescending == sortDescending) &&
            const DeepCollectionEquality()
                .equals(other._selectedItems, _selectedItems));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      loading,
      error,
      const DeepCollectionEquality().hash(_data),
      selectedAlert,
      searchQuery,
      severityFilter,
      statusFilter,
      page,
      pageSize,
      sortBy,
      sortDescending,
      const DeepCollectionEquality().hash(_selectedItems));

  /// Create a copy of AlertsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AlertsStateImplCopyWith<_$AlertsStateImpl> get copyWith =>
      __$$AlertsStateImplCopyWithImpl<_$AlertsStateImpl>(this, _$identity);
}

abstract class _AlertsState implements AlertsState {
  const factory _AlertsState(
      {final bool loading,
      final String? error,
      final List<AlertModel> data,
      final AlertModel? selectedAlert,
      final String searchQuery,
      final String severityFilter,
      final String statusFilter,
      final int page,
      final int pageSize,
      final String sortBy,
      final bool sortDescending,
      final List<String> selectedItems}) = _$AlertsStateImpl;

  @override
  bool get loading;
  @override
  String? get error;
  @override
  List<AlertModel> get data;
  @override
  AlertModel? get selectedAlert;
  @override
  String get searchQuery;
  @override
  String get severityFilter;
  @override
  String get statusFilter;
  @override
  int get page;
  @override
  int get pageSize;
  @override
  String get sortBy;
  @override
  bool get sortDescending;
  @override
  List<String> get selectedItems;

  /// Create a copy of AlertsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AlertsStateImplCopyWith<_$AlertsStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
