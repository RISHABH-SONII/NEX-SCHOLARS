// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notifications_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$NotificationsState {
  bool get loading => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;
  List<NotificationModel> get data => throw _privateConstructorUsedError;
  NotificationModel? get selectedNotification =>
      throw _privateConstructorUsedError;
  String get searchQuery => throw _privateConstructorUsedError;
  String get filter => throw _privateConstructorUsedError;
  int get page => throw _privateConstructorUsedError;
  int get pageSize => throw _privateConstructorUsedError;
  String get sortBy => throw _privateConstructorUsedError;
  bool get sortDescending => throw _privateConstructorUsedError;
  List<String> get selectedItems => throw _privateConstructorUsedError;

  /// Create a copy of NotificationsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NotificationsStateCopyWith<NotificationsState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NotificationsStateCopyWith<$Res> {
  factory $NotificationsStateCopyWith(
          NotificationsState value, $Res Function(NotificationsState) then) =
      _$NotificationsStateCopyWithImpl<$Res, NotificationsState>;
  @useResult
  $Res call(
      {bool loading,
      String? error,
      List<NotificationModel> data,
      NotificationModel? selectedNotification,
      String searchQuery,
      String filter,
      int page,
      int pageSize,
      String sortBy,
      bool sortDescending,
      List<String> selectedItems});

  $NotificationModelCopyWith<$Res>? get selectedNotification;
}

/// @nodoc
class _$NotificationsStateCopyWithImpl<$Res, $Val extends NotificationsState>
    implements $NotificationsStateCopyWith<$Res> {
  _$NotificationsStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NotificationsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? loading = null,
    Object? error = freezed,
    Object? data = null,
    Object? selectedNotification = freezed,
    Object? searchQuery = null,
    Object? filter = null,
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
              as List<NotificationModel>,
      selectedNotification: freezed == selectedNotification
          ? _value.selectedNotification
          : selectedNotification // ignore: cast_nullable_to_non_nullable
              as NotificationModel?,
      searchQuery: null == searchQuery
          ? _value.searchQuery
          : searchQuery // ignore: cast_nullable_to_non_nullable
              as String,
      filter: null == filter
          ? _value.filter
          : filter // ignore: cast_nullable_to_non_nullable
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

  /// Create a copy of NotificationsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NotificationModelCopyWith<$Res>? get selectedNotification {
    if (_value.selectedNotification == null) {
      return null;
    }

    return $NotificationModelCopyWith<$Res>(_value.selectedNotification!,
        (value) {
      return _then(_value.copyWith(selectedNotification: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$NotificationsStateImplCopyWith<$Res>
    implements $NotificationsStateCopyWith<$Res> {
  factory _$$NotificationsStateImplCopyWith(_$NotificationsStateImpl value,
          $Res Function(_$NotificationsStateImpl) then) =
      __$$NotificationsStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool loading,
      String? error,
      List<NotificationModel> data,
      NotificationModel? selectedNotification,
      String searchQuery,
      String filter,
      int page,
      int pageSize,
      String sortBy,
      bool sortDescending,
      List<String> selectedItems});

  @override
  $NotificationModelCopyWith<$Res>? get selectedNotification;
}

/// @nodoc
class __$$NotificationsStateImplCopyWithImpl<$Res>
    extends _$NotificationsStateCopyWithImpl<$Res, _$NotificationsStateImpl>
    implements _$$NotificationsStateImplCopyWith<$Res> {
  __$$NotificationsStateImplCopyWithImpl(_$NotificationsStateImpl _value,
      $Res Function(_$NotificationsStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of NotificationsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? loading = null,
    Object? error = freezed,
    Object? data = null,
    Object? selectedNotification = freezed,
    Object? searchQuery = null,
    Object? filter = null,
    Object? page = null,
    Object? pageSize = null,
    Object? sortBy = null,
    Object? sortDescending = null,
    Object? selectedItems = null,
  }) {
    return _then(_$NotificationsStateImpl(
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
              as List<NotificationModel>,
      selectedNotification: freezed == selectedNotification
          ? _value.selectedNotification
          : selectedNotification // ignore: cast_nullable_to_non_nullable
              as NotificationModel?,
      searchQuery: null == searchQuery
          ? _value.searchQuery
          : searchQuery // ignore: cast_nullable_to_non_nullable
              as String,
      filter: null == filter
          ? _value.filter
          : filter // ignore: cast_nullable_to_non_nullable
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

class _$NotificationsStateImpl implements _NotificationsState {
  const _$NotificationsStateImpl(
      {this.loading = false,
      this.error,
      final List<NotificationModel> data = const <NotificationModel>[],
      this.selectedNotification,
      this.searchQuery = '',
      this.filter = 'All',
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
  final List<NotificationModel> _data;
  @override
  @JsonKey()
  List<NotificationModel> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  final NotificationModel? selectedNotification;
  @override
  @JsonKey()
  final String searchQuery;
  @override
  @JsonKey()
  final String filter;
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
    return 'NotificationsState(loading: $loading, error: $error, data: $data, selectedNotification: $selectedNotification, searchQuery: $searchQuery, filter: $filter, page: $page, pageSize: $pageSize, sortBy: $sortBy, sortDescending: $sortDescending, selectedItems: $selectedItems)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NotificationsStateImpl &&
            (identical(other.loading, loading) || other.loading == loading) &&
            (identical(other.error, error) || other.error == error) &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.selectedNotification, selectedNotification) ||
                other.selectedNotification == selectedNotification) &&
            (identical(other.searchQuery, searchQuery) ||
                other.searchQuery == searchQuery) &&
            (identical(other.filter, filter) || other.filter == filter) &&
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
      selectedNotification,
      searchQuery,
      filter,
      page,
      pageSize,
      sortBy,
      sortDescending,
      const DeepCollectionEquality().hash(_selectedItems));

  /// Create a copy of NotificationsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NotificationsStateImplCopyWith<_$NotificationsStateImpl> get copyWith =>
      __$$NotificationsStateImplCopyWithImpl<_$NotificationsStateImpl>(
          this, _$identity);
}

abstract class _NotificationsState implements NotificationsState {
  const factory _NotificationsState(
      {final bool loading,
      final String? error,
      final List<NotificationModel> data,
      final NotificationModel? selectedNotification,
      final String searchQuery,
      final String filter,
      final int page,
      final int pageSize,
      final String sortBy,
      final bool sortDescending,
      final List<String> selectedItems}) = _$NotificationsStateImpl;

  @override
  bool get loading;
  @override
  String? get error;
  @override
  List<NotificationModel> get data;
  @override
  NotificationModel? get selectedNotification;
  @override
  String get searchQuery;
  @override
  String get filter;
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

  /// Create a copy of NotificationsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NotificationsStateImplCopyWith<_$NotificationsStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
