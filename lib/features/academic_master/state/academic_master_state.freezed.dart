// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'academic_master_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$AcademicMasterState {
  bool get loading => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;
  AcademicMasterBundleModel? get data => throw _privateConstructorUsedError;
  SubjectModel? get selectedSubject => throw _privateConstructorUsedError;
  TopicModel? get selectedTopic => throw _privateConstructorUsedError;
  List<String> get expandedSubjects => throw _privateConstructorUsedError;
  String get searchQuery => throw _privateConstructorUsedError;
  String get filter => throw _privateConstructorUsedError;
  int get page => throw _privateConstructorUsedError;
  int get pageSize => throw _privateConstructorUsedError;
  String get sortBy => throw _privateConstructorUsedError;
  bool get sortDescending => throw _privateConstructorUsedError;
  List<String> get selectedItems => throw _privateConstructorUsedError;
  bool get bulkMode => throw _privateConstructorUsedError;

  /// Create a copy of AcademicMasterState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AcademicMasterStateCopyWith<AcademicMasterState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AcademicMasterStateCopyWith<$Res> {
  factory $AcademicMasterStateCopyWith(
          AcademicMasterState value, $Res Function(AcademicMasterState) then) =
      _$AcademicMasterStateCopyWithImpl<$Res, AcademicMasterState>;
  @useResult
  $Res call(
      {bool loading,
      String? error,
      AcademicMasterBundleModel? data,
      SubjectModel? selectedSubject,
      TopicModel? selectedTopic,
      List<String> expandedSubjects,
      String searchQuery,
      String filter,
      int page,
      int pageSize,
      String sortBy,
      bool sortDescending,
      List<String> selectedItems,
      bool bulkMode});

  $AcademicMasterBundleModelCopyWith<$Res>? get data;
  $SubjectModelCopyWith<$Res>? get selectedSubject;
  $TopicModelCopyWith<$Res>? get selectedTopic;
}

/// @nodoc
class _$AcademicMasterStateCopyWithImpl<$Res, $Val extends AcademicMasterState>
    implements $AcademicMasterStateCopyWith<$Res> {
  _$AcademicMasterStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AcademicMasterState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? loading = null,
    Object? error = freezed,
    Object? data = freezed,
    Object? selectedSubject = freezed,
    Object? selectedTopic = freezed,
    Object? expandedSubjects = null,
    Object? searchQuery = null,
    Object? filter = null,
    Object? page = null,
    Object? pageSize = null,
    Object? sortBy = null,
    Object? sortDescending = null,
    Object? selectedItems = null,
    Object? bulkMode = null,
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
              as AcademicMasterBundleModel?,
      selectedSubject: freezed == selectedSubject
          ? _value.selectedSubject
          : selectedSubject // ignore: cast_nullable_to_non_nullable
              as SubjectModel?,
      selectedTopic: freezed == selectedTopic
          ? _value.selectedTopic
          : selectedTopic // ignore: cast_nullable_to_non_nullable
              as TopicModel?,
      expandedSubjects: null == expandedSubjects
          ? _value.expandedSubjects
          : expandedSubjects // ignore: cast_nullable_to_non_nullable
              as List<String>,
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
      bulkMode: null == bulkMode
          ? _value.bulkMode
          : bulkMode // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }

  /// Create a copy of AcademicMasterState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AcademicMasterBundleModelCopyWith<$Res>? get data {
    if (_value.data == null) {
      return null;
    }

    return $AcademicMasterBundleModelCopyWith<$Res>(_value.data!, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }

  /// Create a copy of AcademicMasterState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SubjectModelCopyWith<$Res>? get selectedSubject {
    if (_value.selectedSubject == null) {
      return null;
    }

    return $SubjectModelCopyWith<$Res>(_value.selectedSubject!, (value) {
      return _then(_value.copyWith(selectedSubject: value) as $Val);
    });
  }

  /// Create a copy of AcademicMasterState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TopicModelCopyWith<$Res>? get selectedTopic {
    if (_value.selectedTopic == null) {
      return null;
    }

    return $TopicModelCopyWith<$Res>(_value.selectedTopic!, (value) {
      return _then(_value.copyWith(selectedTopic: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AcademicMasterStateImplCopyWith<$Res>
    implements $AcademicMasterStateCopyWith<$Res> {
  factory _$$AcademicMasterStateImplCopyWith(_$AcademicMasterStateImpl value,
          $Res Function(_$AcademicMasterStateImpl) then) =
      __$$AcademicMasterStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool loading,
      String? error,
      AcademicMasterBundleModel? data,
      SubjectModel? selectedSubject,
      TopicModel? selectedTopic,
      List<String> expandedSubjects,
      String searchQuery,
      String filter,
      int page,
      int pageSize,
      String sortBy,
      bool sortDescending,
      List<String> selectedItems,
      bool bulkMode});

  @override
  $AcademicMasterBundleModelCopyWith<$Res>? get data;
  @override
  $SubjectModelCopyWith<$Res>? get selectedSubject;
  @override
  $TopicModelCopyWith<$Res>? get selectedTopic;
}

/// @nodoc
class __$$AcademicMasterStateImplCopyWithImpl<$Res>
    extends _$AcademicMasterStateCopyWithImpl<$Res, _$AcademicMasterStateImpl>
    implements _$$AcademicMasterStateImplCopyWith<$Res> {
  __$$AcademicMasterStateImplCopyWithImpl(_$AcademicMasterStateImpl _value,
      $Res Function(_$AcademicMasterStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of AcademicMasterState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? loading = null,
    Object? error = freezed,
    Object? data = freezed,
    Object? selectedSubject = freezed,
    Object? selectedTopic = freezed,
    Object? expandedSubjects = null,
    Object? searchQuery = null,
    Object? filter = null,
    Object? page = null,
    Object? pageSize = null,
    Object? sortBy = null,
    Object? sortDescending = null,
    Object? selectedItems = null,
    Object? bulkMode = null,
  }) {
    return _then(_$AcademicMasterStateImpl(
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
              as AcademicMasterBundleModel?,
      selectedSubject: freezed == selectedSubject
          ? _value.selectedSubject
          : selectedSubject // ignore: cast_nullable_to_non_nullable
              as SubjectModel?,
      selectedTopic: freezed == selectedTopic
          ? _value.selectedTopic
          : selectedTopic // ignore: cast_nullable_to_non_nullable
              as TopicModel?,
      expandedSubjects: null == expandedSubjects
          ? _value._expandedSubjects
          : expandedSubjects // ignore: cast_nullable_to_non_nullable
              as List<String>,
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
      bulkMode: null == bulkMode
          ? _value.bulkMode
          : bulkMode // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$AcademicMasterStateImpl implements _AcademicMasterState {
  const _$AcademicMasterStateImpl(
      {this.loading = false,
      this.error,
      this.data,
      this.selectedSubject,
      this.selectedTopic,
      final List<String> expandedSubjects = const <String>[],
      this.searchQuery = '',
      this.filter = 'All',
      this.page = 1,
      this.pageSize = 10,
      this.sortBy = 'name',
      this.sortDescending = false,
      final List<String> selectedItems = const <String>[],
      this.bulkMode = false})
      : _expandedSubjects = expandedSubjects,
        _selectedItems = selectedItems;

  @override
  @JsonKey()
  final bool loading;
  @override
  final String? error;
  @override
  final AcademicMasterBundleModel? data;
  @override
  final SubjectModel? selectedSubject;
  @override
  final TopicModel? selectedTopic;
  final List<String> _expandedSubjects;
  @override
  @JsonKey()
  List<String> get expandedSubjects {
    if (_expandedSubjects is EqualUnmodifiableListView)
      return _expandedSubjects;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_expandedSubjects);
  }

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
  final bool bulkMode;

  @override
  String toString() {
    return 'AcademicMasterState(loading: $loading, error: $error, data: $data, selectedSubject: $selectedSubject, selectedTopic: $selectedTopic, expandedSubjects: $expandedSubjects, searchQuery: $searchQuery, filter: $filter, page: $page, pageSize: $pageSize, sortBy: $sortBy, sortDescending: $sortDescending, selectedItems: $selectedItems, bulkMode: $bulkMode)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AcademicMasterStateImpl &&
            (identical(other.loading, loading) || other.loading == loading) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.data, data) || other.data == data) &&
            (identical(other.selectedSubject, selectedSubject) ||
                other.selectedSubject == selectedSubject) &&
            (identical(other.selectedTopic, selectedTopic) ||
                other.selectedTopic == selectedTopic) &&
            const DeepCollectionEquality()
                .equals(other._expandedSubjects, _expandedSubjects) &&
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
            (identical(other.bulkMode, bulkMode) ||
                other.bulkMode == bulkMode));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      loading,
      error,
      data,
      selectedSubject,
      selectedTopic,
      const DeepCollectionEquality().hash(_expandedSubjects),
      searchQuery,
      filter,
      page,
      pageSize,
      sortBy,
      sortDescending,
      const DeepCollectionEquality().hash(_selectedItems),
      bulkMode);

  /// Create a copy of AcademicMasterState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AcademicMasterStateImplCopyWith<_$AcademicMasterStateImpl> get copyWith =>
      __$$AcademicMasterStateImplCopyWithImpl<_$AcademicMasterStateImpl>(
          this, _$identity);
}

abstract class _AcademicMasterState implements AcademicMasterState {
  const factory _AcademicMasterState(
      {final bool loading,
      final String? error,
      final AcademicMasterBundleModel? data,
      final SubjectModel? selectedSubject,
      final TopicModel? selectedTopic,
      final List<String> expandedSubjects,
      final String searchQuery,
      final String filter,
      final int page,
      final int pageSize,
      final String sortBy,
      final bool sortDescending,
      final List<String> selectedItems,
      final bool bulkMode}) = _$AcademicMasterStateImpl;

  @override
  bool get loading;
  @override
  String? get error;
  @override
  AcademicMasterBundleModel? get data;
  @override
  SubjectModel? get selectedSubject;
  @override
  TopicModel? get selectedTopic;
  @override
  List<String> get expandedSubjects;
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
  bool get bulkMode;

  /// Create a copy of AcademicMasterState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AcademicMasterStateImplCopyWith<_$AcademicMasterStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
