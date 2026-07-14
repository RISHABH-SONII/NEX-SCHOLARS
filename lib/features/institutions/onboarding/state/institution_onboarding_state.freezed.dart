// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'institution_onboarding_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$InstitutionOnboardingState {
  bool get loading => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;
  OnboardingDraftModel get draft => throw _privateConstructorUsedError;
  int get currentStep => throw _privateConstructorUsedError;
  String get searchQuery => throw _privateConstructorUsedError;
  String get filter => throw _privateConstructorUsedError;
  int get page => throw _privateConstructorUsedError;
  int get pageSize => throw _privateConstructorUsedError;
  String get sortBy => throw _privateConstructorUsedError;
  bool get sortDescending => throw _privateConstructorUsedError;
  List<String> get selectedItems => throw _privateConstructorUsedError;
  bool get draftSaved => throw _privateConstructorUsedError;

  /// Create a copy of InstitutionOnboardingState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InstitutionOnboardingStateCopyWith<InstitutionOnboardingState>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InstitutionOnboardingStateCopyWith<$Res> {
  factory $InstitutionOnboardingStateCopyWith(InstitutionOnboardingState value,
          $Res Function(InstitutionOnboardingState) then) =
      _$InstitutionOnboardingStateCopyWithImpl<$Res,
          InstitutionOnboardingState>;
  @useResult
  $Res call(
      {bool loading,
      String? error,
      OnboardingDraftModel draft,
      int currentStep,
      String searchQuery,
      String filter,
      int page,
      int pageSize,
      String sortBy,
      bool sortDescending,
      List<String> selectedItems,
      bool draftSaved});

  $OnboardingDraftModelCopyWith<$Res> get draft;
}

/// @nodoc
class _$InstitutionOnboardingStateCopyWithImpl<$Res,
        $Val extends InstitutionOnboardingState>
    implements $InstitutionOnboardingStateCopyWith<$Res> {
  _$InstitutionOnboardingStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InstitutionOnboardingState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? loading = null,
    Object? error = freezed,
    Object? draft = null,
    Object? currentStep = null,
    Object? searchQuery = null,
    Object? filter = null,
    Object? page = null,
    Object? pageSize = null,
    Object? sortBy = null,
    Object? sortDescending = null,
    Object? selectedItems = null,
    Object? draftSaved = null,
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
      draft: null == draft
          ? _value.draft
          : draft // ignore: cast_nullable_to_non_nullable
              as OnboardingDraftModel,
      currentStep: null == currentStep
          ? _value.currentStep
          : currentStep // ignore: cast_nullable_to_non_nullable
              as int,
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
      draftSaved: null == draftSaved
          ? _value.draftSaved
          : draftSaved // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }

  /// Create a copy of InstitutionOnboardingState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $OnboardingDraftModelCopyWith<$Res> get draft {
    return $OnboardingDraftModelCopyWith<$Res>(_value.draft, (value) {
      return _then(_value.copyWith(draft: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$InstitutionOnboardingStateImplCopyWith<$Res>
    implements $InstitutionOnboardingStateCopyWith<$Res> {
  factory _$$InstitutionOnboardingStateImplCopyWith(
          _$InstitutionOnboardingStateImpl value,
          $Res Function(_$InstitutionOnboardingStateImpl) then) =
      __$$InstitutionOnboardingStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool loading,
      String? error,
      OnboardingDraftModel draft,
      int currentStep,
      String searchQuery,
      String filter,
      int page,
      int pageSize,
      String sortBy,
      bool sortDescending,
      List<String> selectedItems,
      bool draftSaved});

  @override
  $OnboardingDraftModelCopyWith<$Res> get draft;
}

/// @nodoc
class __$$InstitutionOnboardingStateImplCopyWithImpl<$Res>
    extends _$InstitutionOnboardingStateCopyWithImpl<$Res,
        _$InstitutionOnboardingStateImpl>
    implements _$$InstitutionOnboardingStateImplCopyWith<$Res> {
  __$$InstitutionOnboardingStateImplCopyWithImpl(
      _$InstitutionOnboardingStateImpl _value,
      $Res Function(_$InstitutionOnboardingStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of InstitutionOnboardingState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? loading = null,
    Object? error = freezed,
    Object? draft = null,
    Object? currentStep = null,
    Object? searchQuery = null,
    Object? filter = null,
    Object? page = null,
    Object? pageSize = null,
    Object? sortBy = null,
    Object? sortDescending = null,
    Object? selectedItems = null,
    Object? draftSaved = null,
  }) {
    return _then(_$InstitutionOnboardingStateImpl(
      loading: null == loading
          ? _value.loading
          : loading // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
      draft: null == draft
          ? _value.draft
          : draft // ignore: cast_nullable_to_non_nullable
              as OnboardingDraftModel,
      currentStep: null == currentStep
          ? _value.currentStep
          : currentStep // ignore: cast_nullable_to_non_nullable
              as int,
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
      draftSaved: null == draftSaved
          ? _value.draftSaved
          : draftSaved // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$InstitutionOnboardingStateImpl implements _InstitutionOnboardingState {
  const _$InstitutionOnboardingStateImpl(
      {this.loading = false,
      this.error,
      this.draft = const OnboardingDraftModel(),
      this.currentStep = 0,
      this.searchQuery = '',
      this.filter = 'All',
      this.page = 1,
      this.pageSize = 10,
      this.sortBy = 'step',
      this.sortDescending = false,
      final List<String> selectedItems = const <String>[],
      this.draftSaved = false})
      : _selectedItems = selectedItems;

  @override
  @JsonKey()
  final bool loading;
  @override
  final String? error;
  @override
  @JsonKey()
  final OnboardingDraftModel draft;
  @override
  @JsonKey()
  final int currentStep;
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
  final bool draftSaved;

  @override
  String toString() {
    return 'InstitutionOnboardingState(loading: $loading, error: $error, draft: $draft, currentStep: $currentStep, searchQuery: $searchQuery, filter: $filter, page: $page, pageSize: $pageSize, sortBy: $sortBy, sortDescending: $sortDescending, selectedItems: $selectedItems, draftSaved: $draftSaved)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InstitutionOnboardingStateImpl &&
            (identical(other.loading, loading) || other.loading == loading) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.draft, draft) || other.draft == draft) &&
            (identical(other.currentStep, currentStep) ||
                other.currentStep == currentStep) &&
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
            (identical(other.draftSaved, draftSaved) ||
                other.draftSaved == draftSaved));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      loading,
      error,
      draft,
      currentStep,
      searchQuery,
      filter,
      page,
      pageSize,
      sortBy,
      sortDescending,
      const DeepCollectionEquality().hash(_selectedItems),
      draftSaved);

  /// Create a copy of InstitutionOnboardingState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InstitutionOnboardingStateImplCopyWith<_$InstitutionOnboardingStateImpl>
      get copyWith => __$$InstitutionOnboardingStateImplCopyWithImpl<
          _$InstitutionOnboardingStateImpl>(this, _$identity);
}

abstract class _InstitutionOnboardingState
    implements InstitutionOnboardingState {
  const factory _InstitutionOnboardingState(
      {final bool loading,
      final String? error,
      final OnboardingDraftModel draft,
      final int currentStep,
      final String searchQuery,
      final String filter,
      final int page,
      final int pageSize,
      final String sortBy,
      final bool sortDescending,
      final List<String> selectedItems,
      final bool draftSaved}) = _$InstitutionOnboardingStateImpl;

  @override
  bool get loading;
  @override
  String? get error;
  @override
  OnboardingDraftModel get draft;
  @override
  int get currentStep;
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
  bool get draftSaved;

  /// Create a copy of InstitutionOnboardingState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InstitutionOnboardingStateImplCopyWith<_$InstitutionOnboardingStateImpl>
      get copyWith => throw _privateConstructorUsedError;
}
