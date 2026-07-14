// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'exam_config_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ExamConfigState {
  bool get loading => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;
  ExamConfigBundleModel? get data => throw _privateConstructorUsedError;
  ExamRuleModel? get selectedRule => throw _privateConstructorUsedError;
  String get selectedTab => throw _privateConstructorUsedError;
  String get searchQuery => throw _privateConstructorUsedError;
  String get filter => throw _privateConstructorUsedError;
  int get page => throw _privateConstructorUsedError;
  int get pageSize => throw _privateConstructorUsedError;
  String get sortBy => throw _privateConstructorUsedError;
  bool get sortDescending => throw _privateConstructorUsedError;
  List<String> get selectedItems => throw _privateConstructorUsedError;
  String get version => throw _privateConstructorUsedError;
  bool get dependencyWarnings => throw _privateConstructorUsedError;

  /// Create a copy of ExamConfigState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ExamConfigStateCopyWith<ExamConfigState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExamConfigStateCopyWith<$Res> {
  factory $ExamConfigStateCopyWith(
          ExamConfigState value, $Res Function(ExamConfigState) then) =
      _$ExamConfigStateCopyWithImpl<$Res, ExamConfigState>;
  @useResult
  $Res call(
      {bool loading,
      String? error,
      ExamConfigBundleModel? data,
      ExamRuleModel? selectedRule,
      String selectedTab,
      String searchQuery,
      String filter,
      int page,
      int pageSize,
      String sortBy,
      bool sortDescending,
      List<String> selectedItems,
      String version,
      bool dependencyWarnings});

  $ExamConfigBundleModelCopyWith<$Res>? get data;
  $ExamRuleModelCopyWith<$Res>? get selectedRule;
}

/// @nodoc
class _$ExamConfigStateCopyWithImpl<$Res, $Val extends ExamConfigState>
    implements $ExamConfigStateCopyWith<$Res> {
  _$ExamConfigStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ExamConfigState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? loading = null,
    Object? error = freezed,
    Object? data = freezed,
    Object? selectedRule = freezed,
    Object? selectedTab = null,
    Object? searchQuery = null,
    Object? filter = null,
    Object? page = null,
    Object? pageSize = null,
    Object? sortBy = null,
    Object? sortDescending = null,
    Object? selectedItems = null,
    Object? version = null,
    Object? dependencyWarnings = null,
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
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as ExamConfigBundleModel?,
      selectedRule: freezed == selectedRule
          ? _value.selectedRule
          : selectedRule // ignore: cast_nullable_to_non_nullable
              as ExamRuleModel?,
      selectedTab: null == selectedTab
          ? _value.selectedTab
          : selectedTab // ignore: cast_nullable_to_non_nullable
              as String,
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
      version: null == version
          ? _value.version
          : version // ignore: cast_nullable_to_non_nullable
              as String,
      dependencyWarnings: null == dependencyWarnings
          ? _value.dependencyWarnings
          : dependencyWarnings // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }

  /// Create a copy of ExamConfigState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ExamConfigBundleModelCopyWith<$Res>? get data {
    if (_value.data == null) {
      return null;
    }

    return $ExamConfigBundleModelCopyWith<$Res>(_value.data!, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }

  /// Create a copy of ExamConfigState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ExamRuleModelCopyWith<$Res>? get selectedRule {
    if (_value.selectedRule == null) {
      return null;
    }

    return $ExamRuleModelCopyWith<$Res>(_value.selectedRule!, (value) {
      return _then(_value.copyWith(selectedRule: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ExamConfigStateImplCopyWith<$Res>
    implements $ExamConfigStateCopyWith<$Res> {
  factory _$$ExamConfigStateImplCopyWith(_$ExamConfigStateImpl value,
          $Res Function(_$ExamConfigStateImpl) then) =
      __$$ExamConfigStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool loading,
      String? error,
      ExamConfigBundleModel? data,
      ExamRuleModel? selectedRule,
      String selectedTab,
      String searchQuery,
      String filter,
      int page,
      int pageSize,
      String sortBy,
      bool sortDescending,
      List<String> selectedItems,
      String version,
      bool dependencyWarnings});

  @override
  $ExamConfigBundleModelCopyWith<$Res>? get data;
  @override
  $ExamRuleModelCopyWith<$Res>? get selectedRule;
}

/// @nodoc
class __$$ExamConfigStateImplCopyWithImpl<$Res>
    extends _$ExamConfigStateCopyWithImpl<$Res, _$ExamConfigStateImpl>
    implements _$$ExamConfigStateImplCopyWith<$Res> {
  __$$ExamConfigStateImplCopyWithImpl(
      _$ExamConfigStateImpl _value, $Res Function(_$ExamConfigStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of ExamConfigState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? loading = null,
    Object? error = freezed,
    Object? data = freezed,
    Object? selectedRule = freezed,
    Object? selectedTab = null,
    Object? searchQuery = null,
    Object? filter = null,
    Object? page = null,
    Object? pageSize = null,
    Object? sortBy = null,
    Object? sortDescending = null,
    Object? selectedItems = null,
    Object? version = null,
    Object? dependencyWarnings = null,
  }) {
    return _then(_$ExamConfigStateImpl(
      loading: null == loading
          ? _value.loading
          : loading // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as ExamConfigBundleModel?,
      selectedRule: freezed == selectedRule
          ? _value.selectedRule
          : selectedRule // ignore: cast_nullable_to_non_nullable
              as ExamRuleModel?,
      selectedTab: null == selectedTab
          ? _value.selectedTab
          : selectedTab // ignore: cast_nullable_to_non_nullable
              as String,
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
      version: null == version
          ? _value.version
          : version // ignore: cast_nullable_to_non_nullable
              as String,
      dependencyWarnings: null == dependencyWarnings
          ? _value.dependencyWarnings
          : dependencyWarnings // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$ExamConfigStateImpl implements _ExamConfigState {
  const _$ExamConfigStateImpl(
      {this.loading = false,
      this.error,
      this.data,
      this.selectedRule,
      this.selectedTab = 'Question Rules',
      this.searchQuery = '',
      this.filter = 'All',
      this.page = 1,
      this.pageSize = 10,
      this.sortBy = 'name',
      this.sortDescending = false,
      final List<String> selectedItems = const <String>[],
      this.version = 'v12.0-draft',
      this.dependencyWarnings = false})
      : _selectedItems = selectedItems;

  @override
  @JsonKey()
  final bool loading;
  @override
  final String? error;
  @override
  final ExamConfigBundleModel? data;
  @override
  final ExamRuleModel? selectedRule;
  @override
  @JsonKey()
  final String selectedTab;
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
  @JsonKey()
  final String version;
  @override
  @JsonKey()
  final bool dependencyWarnings;

  @override
  String toString() {
    return 'ExamConfigState(loading: $loading, error: $error, data: $data, selectedRule: $selectedRule, selectedTab: $selectedTab, searchQuery: $searchQuery, filter: $filter, page: $page, pageSize: $pageSize, sortBy: $sortBy, sortDescending: $sortDescending, selectedItems: $selectedItems, version: $version, dependencyWarnings: $dependencyWarnings)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExamConfigStateImpl &&
            (identical(other.loading, loading) || other.loading == loading) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.data, data) || other.data == data) &&
            (identical(other.selectedRule, selectedRule) ||
                other.selectedRule == selectedRule) &&
            (identical(other.selectedTab, selectedTab) ||
                other.selectedTab == selectedTab) &&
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
                .equals(other._selectedItems, _selectedItems) &&
            (identical(other.version, version) || other.version == version) &&
            (identical(other.dependencyWarnings, dependencyWarnings) ||
                other.dependencyWarnings == dependencyWarnings));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      loading,
      error,
      data,
      selectedRule,
      selectedTab,
      searchQuery,
      filter,
      page,
      pageSize,
      sortBy,
      sortDescending,
      const DeepCollectionEquality().hash(_selectedItems),
      version,
      dependencyWarnings);

  /// Create a copy of ExamConfigState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ExamConfigStateImplCopyWith<_$ExamConfigStateImpl> get copyWith =>
      __$$ExamConfigStateImplCopyWithImpl<_$ExamConfigStateImpl>(
          this, _$identity);
}

abstract class _ExamConfigState implements ExamConfigState {
  const factory _ExamConfigState(
      {final bool loading,
      final String? error,
      final ExamConfigBundleModel? data,
      final ExamRuleModel? selectedRule,
      final String selectedTab,
      final String searchQuery,
      final String filter,
      final int page,
      final int pageSize,
      final String sortBy,
      final bool sortDescending,
      final List<String> selectedItems,
      final String version,
      final bool dependencyWarnings}) = _$ExamConfigStateImpl;

  @override
  bool get loading;
  @override
  String? get error;
  @override
  ExamConfigBundleModel? get data;
  @override
  ExamRuleModel? get selectedRule;
  @override
  String get selectedTab;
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
  @override
  String get version;
  @override
  bool get dependencyWarnings;

  /// Create a copy of ExamConfigState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ExamConfigStateImplCopyWith<_$ExamConfigStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
