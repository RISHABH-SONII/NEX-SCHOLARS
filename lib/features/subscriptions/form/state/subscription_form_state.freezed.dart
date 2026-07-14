// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'subscription_form_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$SubscriptionFormState {
  bool get loading => throw _privateConstructorUsedError;
  bool get saving => throw _privateConstructorUsedError;
  bool get saved => throw _privateConstructorUsedError;
  bool get editMode => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;
  SubscriptionModel get draft => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionFormState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionFormStateCopyWith<SubscriptionFormState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionFormStateCopyWith<$Res> {
  factory $SubscriptionFormStateCopyWith(SubscriptionFormState value,
          $Res Function(SubscriptionFormState) then) =
      _$SubscriptionFormStateCopyWithImpl<$Res, SubscriptionFormState>;
  @useResult
  $Res call(
      {bool loading,
      bool saving,
      bool saved,
      bool editMode,
      String? error,
      SubscriptionModel draft});

  $SubscriptionModelCopyWith<$Res> get draft;
}

/// @nodoc
class _$SubscriptionFormStateCopyWithImpl<$Res,
        $Val extends SubscriptionFormState>
    implements $SubscriptionFormStateCopyWith<$Res> {
  _$SubscriptionFormStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionFormState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? loading = null,
    Object? saving = null,
    Object? saved = null,
    Object? editMode = null,
    Object? error = freezed,
    Object? draft = null,
  }) {
    return _then(_value.copyWith(
      loading: null == loading
          ? _value.loading
          : loading // ignore: cast_nullable_to_non_nullable
              as bool,
      saving: null == saving
          ? _value.saving
          : saving // ignore: cast_nullable_to_non_nullable
              as bool,
      saved: null == saved
          ? _value.saved
          : saved // ignore: cast_nullable_to_non_nullable
              as bool,
      editMode: null == editMode
          ? _value.editMode
          : editMode // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
      draft: null == draft
          ? _value.draft
          : draft // ignore: cast_nullable_to_non_nullable
              as SubscriptionModel,
    ) as $Val);
  }

  /// Create a copy of SubscriptionFormState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SubscriptionModelCopyWith<$Res> get draft {
    return $SubscriptionModelCopyWith<$Res>(_value.draft, (value) {
      return _then(_value.copyWith(draft: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SubscriptionFormStateImplCopyWith<$Res>
    implements $SubscriptionFormStateCopyWith<$Res> {
  factory _$$SubscriptionFormStateImplCopyWith(
          _$SubscriptionFormStateImpl value,
          $Res Function(_$SubscriptionFormStateImpl) then) =
      __$$SubscriptionFormStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool loading,
      bool saving,
      bool saved,
      bool editMode,
      String? error,
      SubscriptionModel draft});

  @override
  $SubscriptionModelCopyWith<$Res> get draft;
}

/// @nodoc
class __$$SubscriptionFormStateImplCopyWithImpl<$Res>
    extends _$SubscriptionFormStateCopyWithImpl<$Res,
        _$SubscriptionFormStateImpl>
    implements _$$SubscriptionFormStateImplCopyWith<$Res> {
  __$$SubscriptionFormStateImplCopyWithImpl(_$SubscriptionFormStateImpl _value,
      $Res Function(_$SubscriptionFormStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of SubscriptionFormState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? loading = null,
    Object? saving = null,
    Object? saved = null,
    Object? editMode = null,
    Object? error = freezed,
    Object? draft = null,
  }) {
    return _then(_$SubscriptionFormStateImpl(
      loading: null == loading
          ? _value.loading
          : loading // ignore: cast_nullable_to_non_nullable
              as bool,
      saving: null == saving
          ? _value.saving
          : saving // ignore: cast_nullable_to_non_nullable
              as bool,
      saved: null == saved
          ? _value.saved
          : saved // ignore: cast_nullable_to_non_nullable
              as bool,
      editMode: null == editMode
          ? _value.editMode
          : editMode // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
      draft: null == draft
          ? _value.draft
          : draft // ignore: cast_nullable_to_non_nullable
              as SubscriptionModel,
    ));
  }
}

/// @nodoc

class _$SubscriptionFormStateImpl implements _SubscriptionFormState {
  const _$SubscriptionFormStateImpl(
      {this.loading = false,
      this.saving = false,
      this.saved = false,
      this.editMode = false,
      this.error,
      required this.draft});

  @override
  @JsonKey()
  final bool loading;
  @override
  @JsonKey()
  final bool saving;
  @override
  @JsonKey()
  final bool saved;
  @override
  @JsonKey()
  final bool editMode;
  @override
  final String? error;
  @override
  final SubscriptionModel draft;

  @override
  String toString() {
    return 'SubscriptionFormState(loading: $loading, saving: $saving, saved: $saved, editMode: $editMode, error: $error, draft: $draft)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionFormStateImpl &&
            (identical(other.loading, loading) || other.loading == loading) &&
            (identical(other.saving, saving) || other.saving == saving) &&
            (identical(other.saved, saved) || other.saved == saved) &&
            (identical(other.editMode, editMode) ||
                other.editMode == editMode) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.draft, draft) || other.draft == draft));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, loading, saving, saved, editMode, error, draft);

  /// Create a copy of SubscriptionFormState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionFormStateImplCopyWith<_$SubscriptionFormStateImpl>
      get copyWith => __$$SubscriptionFormStateImplCopyWithImpl<
          _$SubscriptionFormStateImpl>(this, _$identity);
}

abstract class _SubscriptionFormState implements SubscriptionFormState {
  const factory _SubscriptionFormState(
      {final bool loading,
      final bool saving,
      final bool saved,
      final bool editMode,
      final String? error,
      required final SubscriptionModel draft}) = _$SubscriptionFormStateImpl;

  @override
  bool get loading;
  @override
  bool get saving;
  @override
  bool get saved;
  @override
  bool get editMode;
  @override
  String? get error;
  @override
  SubscriptionModel get draft;

  /// Create a copy of SubscriptionFormState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionFormStateImplCopyWith<_$SubscriptionFormStateImpl>
      get copyWith => throw _privateConstructorUsedError;
}
