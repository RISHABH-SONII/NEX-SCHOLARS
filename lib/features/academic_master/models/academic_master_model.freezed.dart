// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'academic_master_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SubjectModel _$SubjectModelFromJson(Map<String, dynamic> json) {
  return _SubjectModel.fromJson(json);
}

/// @nodoc
mixin _$SubjectModel {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get code => throw _privateConstructorUsedError;
  String get domain => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;

  /// Serializes this SubjectModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubjectModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubjectModelCopyWith<SubjectModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubjectModelCopyWith<$Res> {
  factory $SubjectModelCopyWith(
          SubjectModel value, $Res Function(SubjectModel) then) =
      _$SubjectModelCopyWithImpl<$Res, SubjectModel>;
  @useResult
  $Res call(
      {String id, String name, String code, String domain, String status});
}

/// @nodoc
class _$SubjectModelCopyWithImpl<$Res, $Val extends SubjectModel>
    implements $SubjectModelCopyWith<$Res> {
  _$SubjectModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubjectModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? code = null,
    Object? domain = null,
    Object? status = null,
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
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      domain: null == domain
          ? _value.domain
          : domain // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SubjectModelImplCopyWith<$Res>
    implements $SubjectModelCopyWith<$Res> {
  factory _$$SubjectModelImplCopyWith(
          _$SubjectModelImpl value, $Res Function(_$SubjectModelImpl) then) =
      __$$SubjectModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id, String name, String code, String domain, String status});
}

/// @nodoc
class __$$SubjectModelImplCopyWithImpl<$Res>
    extends _$SubjectModelCopyWithImpl<$Res, _$SubjectModelImpl>
    implements _$$SubjectModelImplCopyWith<$Res> {
  __$$SubjectModelImplCopyWithImpl(
      _$SubjectModelImpl _value, $Res Function(_$SubjectModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of SubjectModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? code = null,
    Object? domain = null,
    Object? status = null,
  }) {
    return _then(_$SubjectModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      domain: null == domain
          ? _value.domain
          : domain // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SubjectModelImpl implements _SubjectModel {
  const _$SubjectModelImpl(
      {required this.id,
      required this.name,
      required this.code,
      required this.domain,
      required this.status});

  factory _$SubjectModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubjectModelImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String code;
  @override
  final String domain;
  @override
  final String status;

  @override
  String toString() {
    return 'SubjectModel(id: $id, name: $name, code: $code, domain: $domain, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubjectModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.domain, domain) || other.domain == domain) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, code, domain, status);

  /// Create a copy of SubjectModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubjectModelImplCopyWith<_$SubjectModelImpl> get copyWith =>
      __$$SubjectModelImplCopyWithImpl<_$SubjectModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubjectModelImplToJson(
      this,
    );
  }
}

abstract class _SubjectModel implements SubjectModel {
  const factory _SubjectModel(
      {required final String id,
      required final String name,
      required final String code,
      required final String domain,
      required final String status}) = _$SubjectModelImpl;

  factory _SubjectModel.fromJson(Map<String, dynamic> json) =
      _$SubjectModelImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get code;
  @override
  String get domain;
  @override
  String get status;

  /// Create a copy of SubjectModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubjectModelImplCopyWith<_$SubjectModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TopicModel _$TopicModelFromJson(Map<String, dynamic> json) {
  return _TopicModel.fromJson(json);
}

/// @nodoc
mixin _$TopicModel {
  String get id => throw _privateConstructorUsedError;
  String get subjectId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  int get weightage => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;

  /// Serializes this TopicModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TopicModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TopicModelCopyWith<TopicModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TopicModelCopyWith<$Res> {
  factory $TopicModelCopyWith(
          TopicModel value, $Res Function(TopicModel) then) =
      _$TopicModelCopyWithImpl<$Res, TopicModel>;
  @useResult
  $Res call(
      {String id, String subjectId, String name, int weightage, String status});
}

/// @nodoc
class _$TopicModelCopyWithImpl<$Res, $Val extends TopicModel>
    implements $TopicModelCopyWith<$Res> {
  _$TopicModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TopicModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? subjectId = null,
    Object? name = null,
    Object? weightage = null,
    Object? status = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      subjectId: null == subjectId
          ? _value.subjectId
          : subjectId // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      weightage: null == weightage
          ? _value.weightage
          : weightage // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TopicModelImplCopyWith<$Res>
    implements $TopicModelCopyWith<$Res> {
  factory _$$TopicModelImplCopyWith(
          _$TopicModelImpl value, $Res Function(_$TopicModelImpl) then) =
      __$$TopicModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id, String subjectId, String name, int weightage, String status});
}

/// @nodoc
class __$$TopicModelImplCopyWithImpl<$Res>
    extends _$TopicModelCopyWithImpl<$Res, _$TopicModelImpl>
    implements _$$TopicModelImplCopyWith<$Res> {
  __$$TopicModelImplCopyWithImpl(
      _$TopicModelImpl _value, $Res Function(_$TopicModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of TopicModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? subjectId = null,
    Object? name = null,
    Object? weightage = null,
    Object? status = null,
  }) {
    return _then(_$TopicModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      subjectId: null == subjectId
          ? _value.subjectId
          : subjectId // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      weightage: null == weightage
          ? _value.weightage
          : weightage // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TopicModelImpl implements _TopicModel {
  const _$TopicModelImpl(
      {required this.id,
      required this.subjectId,
      required this.name,
      required this.weightage,
      required this.status});

  factory _$TopicModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$TopicModelImplFromJson(json);

  @override
  final String id;
  @override
  final String subjectId;
  @override
  final String name;
  @override
  final int weightage;
  @override
  final String status;

  @override
  String toString() {
    return 'TopicModel(id: $id, subjectId: $subjectId, name: $name, weightage: $weightage, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TopicModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.subjectId, subjectId) ||
                other.subjectId == subjectId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.weightage, weightage) ||
                other.weightage == weightage) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, subjectId, name, weightage, status);

  /// Create a copy of TopicModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TopicModelImplCopyWith<_$TopicModelImpl> get copyWith =>
      __$$TopicModelImplCopyWithImpl<_$TopicModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TopicModelImplToJson(
      this,
    );
  }
}

abstract class _TopicModel implements TopicModel {
  const factory _TopicModel(
      {required final String id,
      required final String subjectId,
      required final String name,
      required final int weightage,
      required final String status}) = _$TopicModelImpl;

  factory _TopicModel.fromJson(Map<String, dynamic> json) =
      _$TopicModelImpl.fromJson;

  @override
  String get id;
  @override
  String get subjectId;
  @override
  String get name;
  @override
  int get weightage;
  @override
  String get status;

  /// Create a copy of TopicModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TopicModelImplCopyWith<_$TopicModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ConceptModel _$ConceptModelFromJson(Map<String, dynamic> json) {
  return _ConceptModel.fromJson(json);
}

/// @nodoc
mixin _$ConceptModel {
  String get id => throw _privateConstructorUsedError;
  String get topicId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get difficulty => throw _privateConstructorUsedError;
  int get questionCount => throw _privateConstructorUsedError;

  /// Serializes this ConceptModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ConceptModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ConceptModelCopyWith<ConceptModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ConceptModelCopyWith<$Res> {
  factory $ConceptModelCopyWith(
          ConceptModel value, $Res Function(ConceptModel) then) =
      _$ConceptModelCopyWithImpl<$Res, ConceptModel>;
  @useResult
  $Res call(
      {String id,
      String topicId,
      String name,
      String difficulty,
      int questionCount});
}

/// @nodoc
class _$ConceptModelCopyWithImpl<$Res, $Val extends ConceptModel>
    implements $ConceptModelCopyWith<$Res> {
  _$ConceptModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ConceptModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? topicId = null,
    Object? name = null,
    Object? difficulty = null,
    Object? questionCount = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      topicId: null == topicId
          ? _value.topicId
          : topicId // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      difficulty: null == difficulty
          ? _value.difficulty
          : difficulty // ignore: cast_nullable_to_non_nullable
              as String,
      questionCount: null == questionCount
          ? _value.questionCount
          : questionCount // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ConceptModelImplCopyWith<$Res>
    implements $ConceptModelCopyWith<$Res> {
  factory _$$ConceptModelImplCopyWith(
          _$ConceptModelImpl value, $Res Function(_$ConceptModelImpl) then) =
      __$$ConceptModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String topicId,
      String name,
      String difficulty,
      int questionCount});
}

/// @nodoc
class __$$ConceptModelImplCopyWithImpl<$Res>
    extends _$ConceptModelCopyWithImpl<$Res, _$ConceptModelImpl>
    implements _$$ConceptModelImplCopyWith<$Res> {
  __$$ConceptModelImplCopyWithImpl(
      _$ConceptModelImpl _value, $Res Function(_$ConceptModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of ConceptModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? topicId = null,
    Object? name = null,
    Object? difficulty = null,
    Object? questionCount = null,
  }) {
    return _then(_$ConceptModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      topicId: null == topicId
          ? _value.topicId
          : topicId // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      difficulty: null == difficulty
          ? _value.difficulty
          : difficulty // ignore: cast_nullable_to_non_nullable
              as String,
      questionCount: null == questionCount
          ? _value.questionCount
          : questionCount // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ConceptModelImpl implements _ConceptModel {
  const _$ConceptModelImpl(
      {required this.id,
      required this.topicId,
      required this.name,
      required this.difficulty,
      required this.questionCount});

  factory _$ConceptModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ConceptModelImplFromJson(json);

  @override
  final String id;
  @override
  final String topicId;
  @override
  final String name;
  @override
  final String difficulty;
  @override
  final int questionCount;

  @override
  String toString() {
    return 'ConceptModel(id: $id, topicId: $topicId, name: $name, difficulty: $difficulty, questionCount: $questionCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ConceptModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.topicId, topicId) || other.topicId == topicId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.difficulty, difficulty) ||
                other.difficulty == difficulty) &&
            (identical(other.questionCount, questionCount) ||
                other.questionCount == questionCount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, topicId, name, difficulty, questionCount);

  /// Create a copy of ConceptModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ConceptModelImplCopyWith<_$ConceptModelImpl> get copyWith =>
      __$$ConceptModelImplCopyWithImpl<_$ConceptModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ConceptModelImplToJson(
      this,
    );
  }
}

abstract class _ConceptModel implements ConceptModel {
  const factory _ConceptModel(
      {required final String id,
      required final String topicId,
      required final String name,
      required final String difficulty,
      required final int questionCount}) = _$ConceptModelImpl;

  factory _ConceptModel.fromJson(Map<String, dynamic> json) =
      _$ConceptModelImpl.fromJson;

  @override
  String get id;
  @override
  String get topicId;
  @override
  String get name;
  @override
  String get difficulty;
  @override
  int get questionCount;

  /// Create a copy of ConceptModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ConceptModelImplCopyWith<_$ConceptModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AcademicMasterBundleModel _$AcademicMasterBundleModelFromJson(
    Map<String, dynamic> json) {
  return _AcademicMasterBundleModel.fromJson(json);
}

/// @nodoc
mixin _$AcademicMasterBundleModel {
  List<SubjectModel> get subjects => throw _privateConstructorUsedError;
  List<TopicModel> get topics => throw _privateConstructorUsedError;
  List<ConceptModel> get concepts => throw _privateConstructorUsedError;

  /// Serializes this AcademicMasterBundleModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AcademicMasterBundleModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AcademicMasterBundleModelCopyWith<AcademicMasterBundleModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AcademicMasterBundleModelCopyWith<$Res> {
  factory $AcademicMasterBundleModelCopyWith(AcademicMasterBundleModel value,
          $Res Function(AcademicMasterBundleModel) then) =
      _$AcademicMasterBundleModelCopyWithImpl<$Res, AcademicMasterBundleModel>;
  @useResult
  $Res call(
      {List<SubjectModel> subjects,
      List<TopicModel> topics,
      List<ConceptModel> concepts});
}

/// @nodoc
class _$AcademicMasterBundleModelCopyWithImpl<$Res,
        $Val extends AcademicMasterBundleModel>
    implements $AcademicMasterBundleModelCopyWith<$Res> {
  _$AcademicMasterBundleModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AcademicMasterBundleModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? subjects = null,
    Object? topics = null,
    Object? concepts = null,
  }) {
    return _then(_value.copyWith(
      subjects: null == subjects
          ? _value.subjects
          : subjects // ignore: cast_nullable_to_non_nullable
              as List<SubjectModel>,
      topics: null == topics
          ? _value.topics
          : topics // ignore: cast_nullable_to_non_nullable
              as List<TopicModel>,
      concepts: null == concepts
          ? _value.concepts
          : concepts // ignore: cast_nullable_to_non_nullable
              as List<ConceptModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AcademicMasterBundleModelImplCopyWith<$Res>
    implements $AcademicMasterBundleModelCopyWith<$Res> {
  factory _$$AcademicMasterBundleModelImplCopyWith(
          _$AcademicMasterBundleModelImpl value,
          $Res Function(_$AcademicMasterBundleModelImpl) then) =
      __$$AcademicMasterBundleModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<SubjectModel> subjects,
      List<TopicModel> topics,
      List<ConceptModel> concepts});
}

/// @nodoc
class __$$AcademicMasterBundleModelImplCopyWithImpl<$Res>
    extends _$AcademicMasterBundleModelCopyWithImpl<$Res,
        _$AcademicMasterBundleModelImpl>
    implements _$$AcademicMasterBundleModelImplCopyWith<$Res> {
  __$$AcademicMasterBundleModelImplCopyWithImpl(
      _$AcademicMasterBundleModelImpl _value,
      $Res Function(_$AcademicMasterBundleModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of AcademicMasterBundleModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? subjects = null,
    Object? topics = null,
    Object? concepts = null,
  }) {
    return _then(_$AcademicMasterBundleModelImpl(
      subjects: null == subjects
          ? _value._subjects
          : subjects // ignore: cast_nullable_to_non_nullable
              as List<SubjectModel>,
      topics: null == topics
          ? _value._topics
          : topics // ignore: cast_nullable_to_non_nullable
              as List<TopicModel>,
      concepts: null == concepts
          ? _value._concepts
          : concepts // ignore: cast_nullable_to_non_nullable
              as List<ConceptModel>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AcademicMasterBundleModelImpl implements _AcademicMasterBundleModel {
  const _$AcademicMasterBundleModelImpl(
      {required final List<SubjectModel> subjects,
      required final List<TopicModel> topics,
      required final List<ConceptModel> concepts})
      : _subjects = subjects,
        _topics = topics,
        _concepts = concepts;

  factory _$AcademicMasterBundleModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AcademicMasterBundleModelImplFromJson(json);

  final List<SubjectModel> _subjects;
  @override
  List<SubjectModel> get subjects {
    if (_subjects is EqualUnmodifiableListView) return _subjects;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_subjects);
  }

  final List<TopicModel> _topics;
  @override
  List<TopicModel> get topics {
    if (_topics is EqualUnmodifiableListView) return _topics;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_topics);
  }

  final List<ConceptModel> _concepts;
  @override
  List<ConceptModel> get concepts {
    if (_concepts is EqualUnmodifiableListView) return _concepts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_concepts);
  }

  @override
  String toString() {
    return 'AcademicMasterBundleModel(subjects: $subjects, topics: $topics, concepts: $concepts)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AcademicMasterBundleModelImpl &&
            const DeepCollectionEquality().equals(other._subjects, _subjects) &&
            const DeepCollectionEquality().equals(other._topics, _topics) &&
            const DeepCollectionEquality().equals(other._concepts, _concepts));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_subjects),
      const DeepCollectionEquality().hash(_topics),
      const DeepCollectionEquality().hash(_concepts));

  /// Create a copy of AcademicMasterBundleModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AcademicMasterBundleModelImplCopyWith<_$AcademicMasterBundleModelImpl>
      get copyWith => __$$AcademicMasterBundleModelImplCopyWithImpl<
          _$AcademicMasterBundleModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AcademicMasterBundleModelImplToJson(
      this,
    );
  }
}

abstract class _AcademicMasterBundleModel implements AcademicMasterBundleModel {
  const factory _AcademicMasterBundleModel(
          {required final List<SubjectModel> subjects,
          required final List<TopicModel> topics,
          required final List<ConceptModel> concepts}) =
      _$AcademicMasterBundleModelImpl;

  factory _AcademicMasterBundleModel.fromJson(Map<String, dynamic> json) =
      _$AcademicMasterBundleModelImpl.fromJson;

  @override
  List<SubjectModel> get subjects;
  @override
  List<TopicModel> get topics;
  @override
  List<ConceptModel> get concepts;

  /// Create a copy of AcademicMasterBundleModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AcademicMasterBundleModelImplCopyWith<_$AcademicMasterBundleModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
