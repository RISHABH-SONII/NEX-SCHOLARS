// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'exam_config_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ExamRuleModel _$ExamRuleModelFromJson(Map<String, dynamic> json) {
  return _ExamRuleModel.fromJson(json);
}

/// @nodoc
mixin _$ExamRuleModel {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get category => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  int get maxQuestions => throw _privateConstructorUsedError;
  int get durationMinutes => throw _privateConstructorUsedError;
  bool get negativeMarking => throw _privateConstructorUsedError;
  List<String> get dependencies => throw _privateConstructorUsedError;

  /// Serializes this ExamRuleModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ExamRuleModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ExamRuleModelCopyWith<ExamRuleModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExamRuleModelCopyWith<$Res> {
  factory $ExamRuleModelCopyWith(
          ExamRuleModel value, $Res Function(ExamRuleModel) then) =
      _$ExamRuleModelCopyWithImpl<$Res, ExamRuleModel>;
  @useResult
  $Res call(
      {String id,
      String name,
      String category,
      String status,
      int maxQuestions,
      int durationMinutes,
      bool negativeMarking,
      List<String> dependencies});
}

/// @nodoc
class _$ExamRuleModelCopyWithImpl<$Res, $Val extends ExamRuleModel>
    implements $ExamRuleModelCopyWith<$Res> {
  _$ExamRuleModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ExamRuleModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? category = null,
    Object? status = null,
    Object? maxQuestions = null,
    Object? durationMinutes = null,
    Object? negativeMarking = null,
    Object? dependencies = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      maxQuestions: null == maxQuestions
          ? _value.maxQuestions
          : maxQuestions // ignore: cast_nullable_to_non_nullable
              as int,
      durationMinutes: null == durationMinutes
          ? _value.durationMinutes
          : durationMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      negativeMarking: null == negativeMarking
          ? _value.negativeMarking
          : negativeMarking // ignore: cast_nullable_to_non_nullable
              as bool,
      dependencies: null == dependencies
          ? _value.dependencies
          : dependencies // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ExamRuleModelImplCopyWith<$Res>
    implements $ExamRuleModelCopyWith<$Res> {
  factory _$$ExamRuleModelImplCopyWith(
          _$ExamRuleModelImpl value, $Res Function(_$ExamRuleModelImpl) then) =
      __$$ExamRuleModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      String category,
      String status,
      int maxQuestions,
      int durationMinutes,
      bool negativeMarking,
      List<String> dependencies});
}

/// @nodoc
class __$$ExamRuleModelImplCopyWithImpl<$Res>
    extends _$ExamRuleModelCopyWithImpl<$Res, _$ExamRuleModelImpl>
    implements _$$ExamRuleModelImplCopyWith<$Res> {
  __$$ExamRuleModelImplCopyWithImpl(
      _$ExamRuleModelImpl _value, $Res Function(_$ExamRuleModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of ExamRuleModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? category = null,
    Object? status = null,
    Object? maxQuestions = null,
    Object? durationMinutes = null,
    Object? negativeMarking = null,
    Object? dependencies = null,
  }) {
    return _then(_$ExamRuleModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      maxQuestions: null == maxQuestions
          ? _value.maxQuestions
          : maxQuestions // ignore: cast_nullable_to_non_nullable
              as int,
      durationMinutes: null == durationMinutes
          ? _value.durationMinutes
          : durationMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      negativeMarking: null == negativeMarking
          ? _value.negativeMarking
          : negativeMarking // ignore: cast_nullable_to_non_nullable
              as bool,
      dependencies: null == dependencies
          ? _value._dependencies
          : dependencies // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ExamRuleModelImpl implements _ExamRuleModel {
  const _$ExamRuleModelImpl(
      {required this.id,
      required this.name,
      required this.category,
      required this.status,
      required this.maxQuestions,
      required this.durationMinutes,
      required this.negativeMarking,
      required final List<String> dependencies})
      : _dependencies = dependencies;

  factory _$ExamRuleModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ExamRuleModelImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String category;
  @override
  final String status;
  @override
  final int maxQuestions;
  @override
  final int durationMinutes;
  @override
  final bool negativeMarking;
  final List<String> _dependencies;
  @override
  List<String> get dependencies {
    if (_dependencies is EqualUnmodifiableListView) return _dependencies;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_dependencies);
  }

  @override
  String toString() {
    return 'ExamRuleModel(id: $id, name: $name, category: $category, status: $status, maxQuestions: $maxQuestions, durationMinutes: $durationMinutes, negativeMarking: $negativeMarking, dependencies: $dependencies)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExamRuleModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.maxQuestions, maxQuestions) ||
                other.maxQuestions == maxQuestions) &&
            (identical(other.durationMinutes, durationMinutes) ||
                other.durationMinutes == durationMinutes) &&
            (identical(other.negativeMarking, negativeMarking) ||
                other.negativeMarking == negativeMarking) &&
            const DeepCollectionEquality()
                .equals(other._dependencies, _dependencies));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      category,
      status,
      maxQuestions,
      durationMinutes,
      negativeMarking,
      const DeepCollectionEquality().hash(_dependencies));

  /// Create a copy of ExamRuleModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ExamRuleModelImplCopyWith<_$ExamRuleModelImpl> get copyWith =>
      __$$ExamRuleModelImplCopyWithImpl<_$ExamRuleModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ExamRuleModelImplToJson(
      this,
    );
  }
}

abstract class _ExamRuleModel implements ExamRuleModel {
  const factory _ExamRuleModel(
      {required final String id,
      required final String name,
      required final String category,
      required final String status,
      required final int maxQuestions,
      required final int durationMinutes,
      required final bool negativeMarking,
      required final List<String> dependencies}) = _$ExamRuleModelImpl;

  factory _ExamRuleModel.fromJson(Map<String, dynamic> json) =
      _$ExamRuleModelImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get category;
  @override
  String get status;
  @override
  int get maxQuestions;
  @override
  int get durationMinutes;
  @override
  bool get negativeMarking;
  @override
  List<String> get dependencies;

  /// Create a copy of ExamRuleModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ExamRuleModelImplCopyWith<_$ExamRuleModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UiConfigModel _$UiConfigModelFromJson(Map<String, dynamic> json) {
  return _UiConfigModel.fromJson(json);
}

/// @nodoc
mixin _$UiConfigModel {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get theme => throw _privateConstructorUsedError;
  bool get calculator => throw _privateConstructorUsedError;
  bool get sectionTimer => throw _privateConstructorUsedError;
  bool get questionPalette => throw _privateConstructorUsedError;

  /// Serializes this UiConfigModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UiConfigModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UiConfigModelCopyWith<UiConfigModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UiConfigModelCopyWith<$Res> {
  factory $UiConfigModelCopyWith(
          UiConfigModel value, $Res Function(UiConfigModel) then) =
      _$UiConfigModelCopyWithImpl<$Res, UiConfigModel>;
  @useResult
  $Res call(
      {String id,
      String name,
      String theme,
      bool calculator,
      bool sectionTimer,
      bool questionPalette});
}

/// @nodoc
class _$UiConfigModelCopyWithImpl<$Res, $Val extends UiConfigModel>
    implements $UiConfigModelCopyWith<$Res> {
  _$UiConfigModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UiConfigModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? theme = null,
    Object? calculator = null,
    Object? sectionTimer = null,
    Object? questionPalette = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      theme: null == theme
          ? _value.theme
          : theme // ignore: cast_nullable_to_non_nullable
              as String,
      calculator: null == calculator
          ? _value.calculator
          : calculator // ignore: cast_nullable_to_non_nullable
              as bool,
      sectionTimer: null == sectionTimer
          ? _value.sectionTimer
          : sectionTimer // ignore: cast_nullable_to_non_nullable
              as bool,
      questionPalette: null == questionPalette
          ? _value.questionPalette
          : questionPalette // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UiConfigModelImplCopyWith<$Res>
    implements $UiConfigModelCopyWith<$Res> {
  factory _$$UiConfigModelImplCopyWith(
          _$UiConfigModelImpl value, $Res Function(_$UiConfigModelImpl) then) =
      __$$UiConfigModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      String theme,
      bool calculator,
      bool sectionTimer,
      bool questionPalette});
}

/// @nodoc
class __$$UiConfigModelImplCopyWithImpl<$Res>
    extends _$UiConfigModelCopyWithImpl<$Res, _$UiConfigModelImpl>
    implements _$$UiConfigModelImplCopyWith<$Res> {
  __$$UiConfigModelImplCopyWithImpl(
      _$UiConfigModelImpl _value, $Res Function(_$UiConfigModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of UiConfigModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? theme = null,
    Object? calculator = null,
    Object? sectionTimer = null,
    Object? questionPalette = null,
  }) {
    return _then(_$UiConfigModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      theme: null == theme
          ? _value.theme
          : theme // ignore: cast_nullable_to_non_nullable
              as String,
      calculator: null == calculator
          ? _value.calculator
          : calculator // ignore: cast_nullable_to_non_nullable
              as bool,
      sectionTimer: null == sectionTimer
          ? _value.sectionTimer
          : sectionTimer // ignore: cast_nullable_to_non_nullable
              as bool,
      questionPalette: null == questionPalette
          ? _value.questionPalette
          : questionPalette // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UiConfigModelImpl implements _UiConfigModel {
  const _$UiConfigModelImpl(
      {required this.id,
      required this.name,
      required this.theme,
      required this.calculator,
      required this.sectionTimer,
      required this.questionPalette});

  factory _$UiConfigModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$UiConfigModelImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String theme;
  @override
  final bool calculator;
  @override
  final bool sectionTimer;
  @override
  final bool questionPalette;

  @override
  String toString() {
    return 'UiConfigModel(id: $id, name: $name, theme: $theme, calculator: $calculator, sectionTimer: $sectionTimer, questionPalette: $questionPalette)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UiConfigModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.theme, theme) || other.theme == theme) &&
            (identical(other.calculator, calculator) ||
                other.calculator == calculator) &&
            (identical(other.sectionTimer, sectionTimer) ||
                other.sectionTimer == sectionTimer) &&
            (identical(other.questionPalette, questionPalette) ||
                other.questionPalette == questionPalette));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, name, theme, calculator, sectionTimer, questionPalette);

  /// Create a copy of UiConfigModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UiConfigModelImplCopyWith<_$UiConfigModelImpl> get copyWith =>
      __$$UiConfigModelImplCopyWithImpl<_$UiConfigModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UiConfigModelImplToJson(
      this,
    );
  }
}

abstract class _UiConfigModel implements UiConfigModel {
  const factory _UiConfigModel(
      {required final String id,
      required final String name,
      required final String theme,
      required final bool calculator,
      required final bool sectionTimer,
      required final bool questionPalette}) = _$UiConfigModelImpl;

  factory _UiConfigModel.fromJson(Map<String, dynamic> json) =
      _$UiConfigModelImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get theme;
  @override
  bool get calculator;
  @override
  bool get sectionTimer;
  @override
  bool get questionPalette;

  /// Create a copy of UiConfigModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UiConfigModelImplCopyWith<_$UiConfigModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BehaviorConfigModel _$BehaviorConfigModelFromJson(Map<String, dynamic> json) {
  return _BehaviorConfigModel.fromJson(json);
}

/// @nodoc
mixin _$BehaviorConfigModel {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  bool get shuffleQuestions => throw _privateConstructorUsedError;
  bool get allowReview => throw _privateConstructorUsedError;
  bool get autoSubmit => throw _privateConstructorUsedError;
  int get warningThresholdMinutes => throw _privateConstructorUsedError;

  /// Serializes this BehaviorConfigModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BehaviorConfigModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BehaviorConfigModelCopyWith<BehaviorConfigModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BehaviorConfigModelCopyWith<$Res> {
  factory $BehaviorConfigModelCopyWith(
          BehaviorConfigModel value, $Res Function(BehaviorConfigModel) then) =
      _$BehaviorConfigModelCopyWithImpl<$Res, BehaviorConfigModel>;
  @useResult
  $Res call(
      {String id,
      String name,
      bool shuffleQuestions,
      bool allowReview,
      bool autoSubmit,
      int warningThresholdMinutes});
}

/// @nodoc
class _$BehaviorConfigModelCopyWithImpl<$Res, $Val extends BehaviorConfigModel>
    implements $BehaviorConfigModelCopyWith<$Res> {
  _$BehaviorConfigModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BehaviorConfigModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? shuffleQuestions = null,
    Object? allowReview = null,
    Object? autoSubmit = null,
    Object? warningThresholdMinutes = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      shuffleQuestions: null == shuffleQuestions
          ? _value.shuffleQuestions
          : shuffleQuestions // ignore: cast_nullable_to_non_nullable
              as bool,
      allowReview: null == allowReview
          ? _value.allowReview
          : allowReview // ignore: cast_nullable_to_non_nullable
              as bool,
      autoSubmit: null == autoSubmit
          ? _value.autoSubmit
          : autoSubmit // ignore: cast_nullable_to_non_nullable
              as bool,
      warningThresholdMinutes: null == warningThresholdMinutes
          ? _value.warningThresholdMinutes
          : warningThresholdMinutes // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$BehaviorConfigModelImplCopyWith<$Res>
    implements $BehaviorConfigModelCopyWith<$Res> {
  factory _$$BehaviorConfigModelImplCopyWith(_$BehaviorConfigModelImpl value,
          $Res Function(_$BehaviorConfigModelImpl) then) =
      __$$BehaviorConfigModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      bool shuffleQuestions,
      bool allowReview,
      bool autoSubmit,
      int warningThresholdMinutes});
}

/// @nodoc
class __$$BehaviorConfigModelImplCopyWithImpl<$Res>
    extends _$BehaviorConfigModelCopyWithImpl<$Res, _$BehaviorConfigModelImpl>
    implements _$$BehaviorConfigModelImplCopyWith<$Res> {
  __$$BehaviorConfigModelImplCopyWithImpl(_$BehaviorConfigModelImpl _value,
      $Res Function(_$BehaviorConfigModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of BehaviorConfigModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? shuffleQuestions = null,
    Object? allowReview = null,
    Object? autoSubmit = null,
    Object? warningThresholdMinutes = null,
  }) {
    return _then(_$BehaviorConfigModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      shuffleQuestions: null == shuffleQuestions
          ? _value.shuffleQuestions
          : shuffleQuestions // ignore: cast_nullable_to_non_nullable
              as bool,
      allowReview: null == allowReview
          ? _value.allowReview
          : allowReview // ignore: cast_nullable_to_non_nullable
              as bool,
      autoSubmit: null == autoSubmit
          ? _value.autoSubmit
          : autoSubmit // ignore: cast_nullable_to_non_nullable
              as bool,
      warningThresholdMinutes: null == warningThresholdMinutes
          ? _value.warningThresholdMinutes
          : warningThresholdMinutes // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$BehaviorConfigModelImpl implements _BehaviorConfigModel {
  const _$BehaviorConfigModelImpl(
      {required this.id,
      required this.name,
      required this.shuffleQuestions,
      required this.allowReview,
      required this.autoSubmit,
      required this.warningThresholdMinutes});

  factory _$BehaviorConfigModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$BehaviorConfigModelImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final bool shuffleQuestions;
  @override
  final bool allowReview;
  @override
  final bool autoSubmit;
  @override
  final int warningThresholdMinutes;

  @override
  String toString() {
    return 'BehaviorConfigModel(id: $id, name: $name, shuffleQuestions: $shuffleQuestions, allowReview: $allowReview, autoSubmit: $autoSubmit, warningThresholdMinutes: $warningThresholdMinutes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BehaviorConfigModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.shuffleQuestions, shuffleQuestions) ||
                other.shuffleQuestions == shuffleQuestions) &&
            (identical(other.allowReview, allowReview) ||
                other.allowReview == allowReview) &&
            (identical(other.autoSubmit, autoSubmit) ||
                other.autoSubmit == autoSubmit) &&
            (identical(
                    other.warningThresholdMinutes, warningThresholdMinutes) ||
                other.warningThresholdMinutes == warningThresholdMinutes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, shuffleQuestions,
      allowReview, autoSubmit, warningThresholdMinutes);

  /// Create a copy of BehaviorConfigModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BehaviorConfigModelImplCopyWith<_$BehaviorConfigModelImpl> get copyWith =>
      __$$BehaviorConfigModelImplCopyWithImpl<_$BehaviorConfigModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BehaviorConfigModelImplToJson(
      this,
    );
  }
}

abstract class _BehaviorConfigModel implements BehaviorConfigModel {
  const factory _BehaviorConfigModel(
      {required final String id,
      required final String name,
      required final bool shuffleQuestions,
      required final bool allowReview,
      required final bool autoSubmit,
      required final int warningThresholdMinutes}) = _$BehaviorConfigModelImpl;

  factory _BehaviorConfigModel.fromJson(Map<String, dynamic> json) =
      _$BehaviorConfigModelImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  bool get shuffleQuestions;
  @override
  bool get allowReview;
  @override
  bool get autoSubmit;
  @override
  int get warningThresholdMinutes;

  /// Create a copy of BehaviorConfigModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BehaviorConfigModelImplCopyWith<_$BehaviorConfigModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ExamConfigBundleModel _$ExamConfigBundleModelFromJson(
    Map<String, dynamic> json) {
  return _ExamConfigBundleModel.fromJson(json);
}

/// @nodoc
mixin _$ExamConfigBundleModel {
  List<ExamRuleModel> get rules => throw _privateConstructorUsedError;
  List<UiConfigModel> get uiConfigs => throw _privateConstructorUsedError;
  List<BehaviorConfigModel> get behaviorConfigs =>
      throw _privateConstructorUsedError;

  /// Serializes this ExamConfigBundleModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ExamConfigBundleModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ExamConfigBundleModelCopyWith<ExamConfigBundleModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExamConfigBundleModelCopyWith<$Res> {
  factory $ExamConfigBundleModelCopyWith(ExamConfigBundleModel value,
          $Res Function(ExamConfigBundleModel) then) =
      _$ExamConfigBundleModelCopyWithImpl<$Res, ExamConfigBundleModel>;
  @useResult
  $Res call(
      {List<ExamRuleModel> rules,
      List<UiConfigModel> uiConfigs,
      List<BehaviorConfigModel> behaviorConfigs});
}

/// @nodoc
class _$ExamConfigBundleModelCopyWithImpl<$Res,
        $Val extends ExamConfigBundleModel>
    implements $ExamConfigBundleModelCopyWith<$Res> {
  _$ExamConfigBundleModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ExamConfigBundleModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rules = null,
    Object? uiConfigs = null,
    Object? behaviorConfigs = null,
  }) {
    return _then(_value.copyWith(
      rules: null == rules
          ? _value.rules
          : rules // ignore: cast_nullable_to_non_nullable
              as List<ExamRuleModel>,
      uiConfigs: null == uiConfigs
          ? _value.uiConfigs
          : uiConfigs // ignore: cast_nullable_to_non_nullable
              as List<UiConfigModel>,
      behaviorConfigs: null == behaviorConfigs
          ? _value.behaviorConfigs
          : behaviorConfigs // ignore: cast_nullable_to_non_nullable
              as List<BehaviorConfigModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ExamConfigBundleModelImplCopyWith<$Res>
    implements $ExamConfigBundleModelCopyWith<$Res> {
  factory _$$ExamConfigBundleModelImplCopyWith(
          _$ExamConfigBundleModelImpl value,
          $Res Function(_$ExamConfigBundleModelImpl) then) =
      __$$ExamConfigBundleModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<ExamRuleModel> rules,
      List<UiConfigModel> uiConfigs,
      List<BehaviorConfigModel> behaviorConfigs});
}

/// @nodoc
class __$$ExamConfigBundleModelImplCopyWithImpl<$Res>
    extends _$ExamConfigBundleModelCopyWithImpl<$Res,
        _$ExamConfigBundleModelImpl>
    implements _$$ExamConfigBundleModelImplCopyWith<$Res> {
  __$$ExamConfigBundleModelImplCopyWithImpl(_$ExamConfigBundleModelImpl _value,
      $Res Function(_$ExamConfigBundleModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of ExamConfigBundleModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rules = null,
    Object? uiConfigs = null,
    Object? behaviorConfigs = null,
  }) {
    return _then(_$ExamConfigBundleModelImpl(
      rules: null == rules
          ? _value._rules
          : rules // ignore: cast_nullable_to_non_nullable
              as List<ExamRuleModel>,
      uiConfigs: null == uiConfigs
          ? _value._uiConfigs
          : uiConfigs // ignore: cast_nullable_to_non_nullable
              as List<UiConfigModel>,
      behaviorConfigs: null == behaviorConfigs
          ? _value._behaviorConfigs
          : behaviorConfigs // ignore: cast_nullable_to_non_nullable
              as List<BehaviorConfigModel>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ExamConfigBundleModelImpl implements _ExamConfigBundleModel {
  const _$ExamConfigBundleModelImpl(
      {required final List<ExamRuleModel> rules,
      required final List<UiConfigModel> uiConfigs,
      required final List<BehaviorConfigModel> behaviorConfigs})
      : _rules = rules,
        _uiConfigs = uiConfigs,
        _behaviorConfigs = behaviorConfigs;

  factory _$ExamConfigBundleModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ExamConfigBundleModelImplFromJson(json);

  final List<ExamRuleModel> _rules;
  @override
  List<ExamRuleModel> get rules {
    if (_rules is EqualUnmodifiableListView) return _rules;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_rules);
  }

  final List<UiConfigModel> _uiConfigs;
  @override
  List<UiConfigModel> get uiConfigs {
    if (_uiConfigs is EqualUnmodifiableListView) return _uiConfigs;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_uiConfigs);
  }

  final List<BehaviorConfigModel> _behaviorConfigs;
  @override
  List<BehaviorConfigModel> get behaviorConfigs {
    if (_behaviorConfigs is EqualUnmodifiableListView) return _behaviorConfigs;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_behaviorConfigs);
  }

  @override
  String toString() {
    return 'ExamConfigBundleModel(rules: $rules, uiConfigs: $uiConfigs, behaviorConfigs: $behaviorConfigs)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExamConfigBundleModelImpl &&
            const DeepCollectionEquality().equals(other._rules, _rules) &&
            const DeepCollectionEquality()
                .equals(other._uiConfigs, _uiConfigs) &&
            const DeepCollectionEquality()
                .equals(other._behaviorConfigs, _behaviorConfigs));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_rules),
      const DeepCollectionEquality().hash(_uiConfigs),
      const DeepCollectionEquality().hash(_behaviorConfigs));

  /// Create a copy of ExamConfigBundleModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ExamConfigBundleModelImplCopyWith<_$ExamConfigBundleModelImpl>
      get copyWith => __$$ExamConfigBundleModelImplCopyWithImpl<
          _$ExamConfigBundleModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ExamConfigBundleModelImplToJson(
      this,
    );
  }
}

abstract class _ExamConfigBundleModel implements ExamConfigBundleModel {
  const factory _ExamConfigBundleModel(
          {required final List<ExamRuleModel> rules,
          required final List<UiConfigModel> uiConfigs,
          required final List<BehaviorConfigModel> behaviorConfigs}) =
      _$ExamConfigBundleModelImpl;

  factory _ExamConfigBundleModel.fromJson(Map<String, dynamic> json) =
      _$ExamConfigBundleModelImpl.fromJson;

  @override
  List<ExamRuleModel> get rules;
  @override
  List<UiConfigModel> get uiConfigs;
  @override
  List<BehaviorConfigModel> get behaviorConfigs;

  /// Create a copy of ExamConfigBundleModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ExamConfigBundleModelImplCopyWith<_$ExamConfigBundleModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
