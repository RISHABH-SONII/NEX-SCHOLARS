// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'institution_detail_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

InstitutionDetailModel _$InstitutionDetailModelFromJson(
    Map<String, dynamic> json) {
  return _InstitutionDetailModel.fromJson(json);
}

/// @nodoc
mixin _$InstitutionDetailModel {
  InstitutionModel get overview => throw _privateConstructorUsedError;
  List<InstitutionCollegeModel> get colleges =>
      throw _privateConstructorUsedError;
  List<InstitutionExamGroupModel> get examGroups =>
      throw _privateConstructorUsedError;
  List<InstitutionMappingModel> get mappings =>
      throw _privateConstructorUsedError;
  List<InstitutionSubscriptionModel> get subscriptions =>
      throw _privateConstructorUsedError;
  List<InstitutionAnalyticsPointModel> get analytics =>
      throw _privateConstructorUsedError;
  List<InstitutionAlertModel> get alerts => throw _privateConstructorUsedError;
  List<InstitutionActivityModel> get activity =>
      throw _privateConstructorUsedError;

  /// Serializes this InstitutionDetailModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of InstitutionDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InstitutionDetailModelCopyWith<InstitutionDetailModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InstitutionDetailModelCopyWith<$Res> {
  factory $InstitutionDetailModelCopyWith(InstitutionDetailModel value,
          $Res Function(InstitutionDetailModel) then) =
      _$InstitutionDetailModelCopyWithImpl<$Res, InstitutionDetailModel>;
  @useResult
  $Res call(
      {InstitutionModel overview,
      List<InstitutionCollegeModel> colleges,
      List<InstitutionExamGroupModel> examGroups,
      List<InstitutionMappingModel> mappings,
      List<InstitutionSubscriptionModel> subscriptions,
      List<InstitutionAnalyticsPointModel> analytics,
      List<InstitutionAlertModel> alerts,
      List<InstitutionActivityModel> activity});

  $InstitutionModelCopyWith<$Res> get overview;
}

/// @nodoc
class _$InstitutionDetailModelCopyWithImpl<$Res,
        $Val extends InstitutionDetailModel>
    implements $InstitutionDetailModelCopyWith<$Res> {
  _$InstitutionDetailModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InstitutionDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? overview = null,
    Object? colleges = null,
    Object? examGroups = null,
    Object? mappings = null,
    Object? subscriptions = null,
    Object? analytics = null,
    Object? alerts = null,
    Object? activity = null,
  }) {
    return _then(_value.copyWith(
      overview: null == overview
          ? _value.overview
          : overview // ignore: cast_nullable_to_non_nullable
              as InstitutionModel,
      colleges: null == colleges
          ? _value.colleges
          : colleges // ignore: cast_nullable_to_non_nullable
              as List<InstitutionCollegeModel>,
      examGroups: null == examGroups
          ? _value.examGroups
          : examGroups // ignore: cast_nullable_to_non_nullable
              as List<InstitutionExamGroupModel>,
      mappings: null == mappings
          ? _value.mappings
          : mappings // ignore: cast_nullable_to_non_nullable
              as List<InstitutionMappingModel>,
      subscriptions: null == subscriptions
          ? _value.subscriptions
          : subscriptions // ignore: cast_nullable_to_non_nullable
              as List<InstitutionSubscriptionModel>,
      analytics: null == analytics
          ? _value.analytics
          : analytics // ignore: cast_nullable_to_non_nullable
              as List<InstitutionAnalyticsPointModel>,
      alerts: null == alerts
          ? _value.alerts
          : alerts // ignore: cast_nullable_to_non_nullable
              as List<InstitutionAlertModel>,
      activity: null == activity
          ? _value.activity
          : activity // ignore: cast_nullable_to_non_nullable
              as List<InstitutionActivityModel>,
    ) as $Val);
  }

  /// Create a copy of InstitutionDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $InstitutionModelCopyWith<$Res> get overview {
    return $InstitutionModelCopyWith<$Res>(_value.overview, (value) {
      return _then(_value.copyWith(overview: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$InstitutionDetailModelImplCopyWith<$Res>
    implements $InstitutionDetailModelCopyWith<$Res> {
  factory _$$InstitutionDetailModelImplCopyWith(
          _$InstitutionDetailModelImpl value,
          $Res Function(_$InstitutionDetailModelImpl) then) =
      __$$InstitutionDetailModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {InstitutionModel overview,
      List<InstitutionCollegeModel> colleges,
      List<InstitutionExamGroupModel> examGroups,
      List<InstitutionMappingModel> mappings,
      List<InstitutionSubscriptionModel> subscriptions,
      List<InstitutionAnalyticsPointModel> analytics,
      List<InstitutionAlertModel> alerts,
      List<InstitutionActivityModel> activity});

  @override
  $InstitutionModelCopyWith<$Res> get overview;
}

/// @nodoc
class __$$InstitutionDetailModelImplCopyWithImpl<$Res>
    extends _$InstitutionDetailModelCopyWithImpl<$Res,
        _$InstitutionDetailModelImpl>
    implements _$$InstitutionDetailModelImplCopyWith<$Res> {
  __$$InstitutionDetailModelImplCopyWithImpl(
      _$InstitutionDetailModelImpl _value,
      $Res Function(_$InstitutionDetailModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of InstitutionDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? overview = null,
    Object? colleges = null,
    Object? examGroups = null,
    Object? mappings = null,
    Object? subscriptions = null,
    Object? analytics = null,
    Object? alerts = null,
    Object? activity = null,
  }) {
    return _then(_$InstitutionDetailModelImpl(
      overview: null == overview
          ? _value.overview
          : overview // ignore: cast_nullable_to_non_nullable
              as InstitutionModel,
      colleges: null == colleges
          ? _value._colleges
          : colleges // ignore: cast_nullable_to_non_nullable
              as List<InstitutionCollegeModel>,
      examGroups: null == examGroups
          ? _value._examGroups
          : examGroups // ignore: cast_nullable_to_non_nullable
              as List<InstitutionExamGroupModel>,
      mappings: null == mappings
          ? _value._mappings
          : mappings // ignore: cast_nullable_to_non_nullable
              as List<InstitutionMappingModel>,
      subscriptions: null == subscriptions
          ? _value._subscriptions
          : subscriptions // ignore: cast_nullable_to_non_nullable
              as List<InstitutionSubscriptionModel>,
      analytics: null == analytics
          ? _value._analytics
          : analytics // ignore: cast_nullable_to_non_nullable
              as List<InstitutionAnalyticsPointModel>,
      alerts: null == alerts
          ? _value._alerts
          : alerts // ignore: cast_nullable_to_non_nullable
              as List<InstitutionAlertModel>,
      activity: null == activity
          ? _value._activity
          : activity // ignore: cast_nullable_to_non_nullable
              as List<InstitutionActivityModel>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InstitutionDetailModelImpl implements _InstitutionDetailModel {
  const _$InstitutionDetailModelImpl(
      {required this.overview,
      required final List<InstitutionCollegeModel> colleges,
      required final List<InstitutionExamGroupModel> examGroups,
      required final List<InstitutionMappingModel> mappings,
      required final List<InstitutionSubscriptionModel> subscriptions,
      required final List<InstitutionAnalyticsPointModel> analytics,
      required final List<InstitutionAlertModel> alerts,
      required final List<InstitutionActivityModel> activity})
      : _colleges = colleges,
        _examGroups = examGroups,
        _mappings = mappings,
        _subscriptions = subscriptions,
        _analytics = analytics,
        _alerts = alerts,
        _activity = activity;

  factory _$InstitutionDetailModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$InstitutionDetailModelImplFromJson(json);

  @override
  final InstitutionModel overview;
  final List<InstitutionCollegeModel> _colleges;
  @override
  List<InstitutionCollegeModel> get colleges {
    if (_colleges is EqualUnmodifiableListView) return _colleges;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_colleges);
  }

  final List<InstitutionExamGroupModel> _examGroups;
  @override
  List<InstitutionExamGroupModel> get examGroups {
    if (_examGroups is EqualUnmodifiableListView) return _examGroups;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_examGroups);
  }

  final List<InstitutionMappingModel> _mappings;
  @override
  List<InstitutionMappingModel> get mappings {
    if (_mappings is EqualUnmodifiableListView) return _mappings;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_mappings);
  }

  final List<InstitutionSubscriptionModel> _subscriptions;
  @override
  List<InstitutionSubscriptionModel> get subscriptions {
    if (_subscriptions is EqualUnmodifiableListView) return _subscriptions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_subscriptions);
  }

  final List<InstitutionAnalyticsPointModel> _analytics;
  @override
  List<InstitutionAnalyticsPointModel> get analytics {
    if (_analytics is EqualUnmodifiableListView) return _analytics;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_analytics);
  }

  final List<InstitutionAlertModel> _alerts;
  @override
  List<InstitutionAlertModel> get alerts {
    if (_alerts is EqualUnmodifiableListView) return _alerts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_alerts);
  }

  final List<InstitutionActivityModel> _activity;
  @override
  List<InstitutionActivityModel> get activity {
    if (_activity is EqualUnmodifiableListView) return _activity;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_activity);
  }

  @override
  String toString() {
    return 'InstitutionDetailModel(overview: $overview, colleges: $colleges, examGroups: $examGroups, mappings: $mappings, subscriptions: $subscriptions, analytics: $analytics, alerts: $alerts, activity: $activity)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InstitutionDetailModelImpl &&
            (identical(other.overview, overview) ||
                other.overview == overview) &&
            const DeepCollectionEquality().equals(other._colleges, _colleges) &&
            const DeepCollectionEquality()
                .equals(other._examGroups, _examGroups) &&
            const DeepCollectionEquality().equals(other._mappings, _mappings) &&
            const DeepCollectionEquality()
                .equals(other._subscriptions, _subscriptions) &&
            const DeepCollectionEquality()
                .equals(other._analytics, _analytics) &&
            const DeepCollectionEquality().equals(other._alerts, _alerts) &&
            const DeepCollectionEquality().equals(other._activity, _activity));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      overview,
      const DeepCollectionEquality().hash(_colleges),
      const DeepCollectionEquality().hash(_examGroups),
      const DeepCollectionEquality().hash(_mappings),
      const DeepCollectionEquality().hash(_subscriptions),
      const DeepCollectionEquality().hash(_analytics),
      const DeepCollectionEquality().hash(_alerts),
      const DeepCollectionEquality().hash(_activity));

  /// Create a copy of InstitutionDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InstitutionDetailModelImplCopyWith<_$InstitutionDetailModelImpl>
      get copyWith => __$$InstitutionDetailModelImplCopyWithImpl<
          _$InstitutionDetailModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InstitutionDetailModelImplToJson(
      this,
    );
  }
}

abstract class _InstitutionDetailModel implements InstitutionDetailModel {
  const factory _InstitutionDetailModel(
          {required final InstitutionModel overview,
          required final List<InstitutionCollegeModel> colleges,
          required final List<InstitutionExamGroupModel> examGroups,
          required final List<InstitutionMappingModel> mappings,
          required final List<InstitutionSubscriptionModel> subscriptions,
          required final List<InstitutionAnalyticsPointModel> analytics,
          required final List<InstitutionAlertModel> alerts,
          required final List<InstitutionActivityModel> activity}) =
      _$InstitutionDetailModelImpl;

  factory _InstitutionDetailModel.fromJson(Map<String, dynamic> json) =
      _$InstitutionDetailModelImpl.fromJson;

  @override
  InstitutionModel get overview;
  @override
  List<InstitutionCollegeModel> get colleges;
  @override
  List<InstitutionExamGroupModel> get examGroups;
  @override
  List<InstitutionMappingModel> get mappings;
  @override
  List<InstitutionSubscriptionModel> get subscriptions;
  @override
  List<InstitutionAnalyticsPointModel> get analytics;
  @override
  List<InstitutionAlertModel> get alerts;
  @override
  List<InstitutionActivityModel> get activity;

  /// Create a copy of InstitutionDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InstitutionDetailModelImplCopyWith<_$InstitutionDetailModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

InstitutionCollegeModel _$InstitutionCollegeModelFromJson(
    Map<String, dynamic> json) {
  return _InstitutionCollegeModel.fromJson(json);
}

/// @nodoc
mixin _$InstitutionCollegeModel {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  int get students => throw _privateConstructorUsedError;

  /// Serializes this InstitutionCollegeModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of InstitutionCollegeModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InstitutionCollegeModelCopyWith<InstitutionCollegeModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InstitutionCollegeModelCopyWith<$Res> {
  factory $InstitutionCollegeModelCopyWith(InstitutionCollegeModel value,
          $Res Function(InstitutionCollegeModel) then) =
      _$InstitutionCollegeModelCopyWithImpl<$Res, InstitutionCollegeModel>;
  @useResult
  $Res call({String id, String name, String status, int students});
}

/// @nodoc
class _$InstitutionCollegeModelCopyWithImpl<$Res,
        $Val extends InstitutionCollegeModel>
    implements $InstitutionCollegeModelCopyWith<$Res> {
  _$InstitutionCollegeModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InstitutionCollegeModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? status = null,
    Object? students = null,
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
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      students: null == students
          ? _value.students
          : students // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InstitutionCollegeModelImplCopyWith<$Res>
    implements $InstitutionCollegeModelCopyWith<$Res> {
  factory _$$InstitutionCollegeModelImplCopyWith(
          _$InstitutionCollegeModelImpl value,
          $Res Function(_$InstitutionCollegeModelImpl) then) =
      __$$InstitutionCollegeModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String name, String status, int students});
}

/// @nodoc
class __$$InstitutionCollegeModelImplCopyWithImpl<$Res>
    extends _$InstitutionCollegeModelCopyWithImpl<$Res,
        _$InstitutionCollegeModelImpl>
    implements _$$InstitutionCollegeModelImplCopyWith<$Res> {
  __$$InstitutionCollegeModelImplCopyWithImpl(
      _$InstitutionCollegeModelImpl _value,
      $Res Function(_$InstitutionCollegeModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of InstitutionCollegeModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? status = null,
    Object? students = null,
  }) {
    return _then(_$InstitutionCollegeModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      students: null == students
          ? _value.students
          : students // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InstitutionCollegeModelImpl implements _InstitutionCollegeModel {
  const _$InstitutionCollegeModelImpl(
      {required this.id,
      required this.name,
      required this.status,
      required this.students});

  factory _$InstitutionCollegeModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$InstitutionCollegeModelImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String status;
  @override
  final int students;

  @override
  String toString() {
    return 'InstitutionCollegeModel(id: $id, name: $name, status: $status, students: $students)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InstitutionCollegeModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.students, students) ||
                other.students == students));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, status, students);

  /// Create a copy of InstitutionCollegeModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InstitutionCollegeModelImplCopyWith<_$InstitutionCollegeModelImpl>
      get copyWith => __$$InstitutionCollegeModelImplCopyWithImpl<
          _$InstitutionCollegeModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InstitutionCollegeModelImplToJson(
      this,
    );
  }
}

abstract class _InstitutionCollegeModel implements InstitutionCollegeModel {
  const factory _InstitutionCollegeModel(
      {required final String id,
      required final String name,
      required final String status,
      required final int students}) = _$InstitutionCollegeModelImpl;

  factory _InstitutionCollegeModel.fromJson(Map<String, dynamic> json) =
      _$InstitutionCollegeModelImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get status;
  @override
  int get students;

  /// Create a copy of InstitutionCollegeModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InstitutionCollegeModelImplCopyWith<_$InstitutionCollegeModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

InstitutionExamGroupModel _$InstitutionExamGroupModelFromJson(
    Map<String, dynamic> json) {
  return _InstitutionExamGroupModel.fromJson(json);
}

/// @nodoc
mixin _$InstitutionExamGroupModel {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get schedule => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;

  /// Serializes this InstitutionExamGroupModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of InstitutionExamGroupModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InstitutionExamGroupModelCopyWith<InstitutionExamGroupModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InstitutionExamGroupModelCopyWith<$Res> {
  factory $InstitutionExamGroupModelCopyWith(InstitutionExamGroupModel value,
          $Res Function(InstitutionExamGroupModel) then) =
      _$InstitutionExamGroupModelCopyWithImpl<$Res, InstitutionExamGroupModel>;
  @useResult
  $Res call({String id, String name, String schedule, String status});
}

/// @nodoc
class _$InstitutionExamGroupModelCopyWithImpl<$Res,
        $Val extends InstitutionExamGroupModel>
    implements $InstitutionExamGroupModelCopyWith<$Res> {
  _$InstitutionExamGroupModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InstitutionExamGroupModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? schedule = null,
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
      schedule: null == schedule
          ? _value.schedule
          : schedule // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InstitutionExamGroupModelImplCopyWith<$Res>
    implements $InstitutionExamGroupModelCopyWith<$Res> {
  factory _$$InstitutionExamGroupModelImplCopyWith(
          _$InstitutionExamGroupModelImpl value,
          $Res Function(_$InstitutionExamGroupModelImpl) then) =
      __$$InstitutionExamGroupModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String name, String schedule, String status});
}

/// @nodoc
class __$$InstitutionExamGroupModelImplCopyWithImpl<$Res>
    extends _$InstitutionExamGroupModelCopyWithImpl<$Res,
        _$InstitutionExamGroupModelImpl>
    implements _$$InstitutionExamGroupModelImplCopyWith<$Res> {
  __$$InstitutionExamGroupModelImplCopyWithImpl(
      _$InstitutionExamGroupModelImpl _value,
      $Res Function(_$InstitutionExamGroupModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of InstitutionExamGroupModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? schedule = null,
    Object? status = null,
  }) {
    return _then(_$InstitutionExamGroupModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      schedule: null == schedule
          ? _value.schedule
          : schedule // ignore: cast_nullable_to_non_nullable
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
class _$InstitutionExamGroupModelImpl implements _InstitutionExamGroupModel {
  const _$InstitutionExamGroupModelImpl(
      {required this.id,
      required this.name,
      required this.schedule,
      required this.status});

  factory _$InstitutionExamGroupModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$InstitutionExamGroupModelImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String schedule;
  @override
  final String status;

  @override
  String toString() {
    return 'InstitutionExamGroupModel(id: $id, name: $name, schedule: $schedule, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InstitutionExamGroupModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.schedule, schedule) ||
                other.schedule == schedule) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, schedule, status);

  /// Create a copy of InstitutionExamGroupModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InstitutionExamGroupModelImplCopyWith<_$InstitutionExamGroupModelImpl>
      get copyWith => __$$InstitutionExamGroupModelImplCopyWithImpl<
          _$InstitutionExamGroupModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InstitutionExamGroupModelImplToJson(
      this,
    );
  }
}

abstract class _InstitutionExamGroupModel implements InstitutionExamGroupModel {
  const factory _InstitutionExamGroupModel(
      {required final String id,
      required final String name,
      required final String schedule,
      required final String status}) = _$InstitutionExamGroupModelImpl;

  factory _InstitutionExamGroupModel.fromJson(Map<String, dynamic> json) =
      _$InstitutionExamGroupModelImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get schedule;
  @override
  String get status;

  /// Create a copy of InstitutionExamGroupModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InstitutionExamGroupModelImplCopyWith<_$InstitutionExamGroupModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

InstitutionMappingModel _$InstitutionMappingModelFromJson(
    Map<String, dynamic> json) {
  return _InstitutionMappingModel.fromJson(json);
}

/// @nodoc
mixin _$InstitutionMappingModel {
  String get college => throw _privateConstructorUsedError;
  String get examGroup => throw _privateConstructorUsedError;
  String get academicScope => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;

  /// Serializes this InstitutionMappingModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of InstitutionMappingModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InstitutionMappingModelCopyWith<InstitutionMappingModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InstitutionMappingModelCopyWith<$Res> {
  factory $InstitutionMappingModelCopyWith(InstitutionMappingModel value,
          $Res Function(InstitutionMappingModel) then) =
      _$InstitutionMappingModelCopyWithImpl<$Res, InstitutionMappingModel>;
  @useResult
  $Res call(
      {String college, String examGroup, String academicScope, String status});
}

/// @nodoc
class _$InstitutionMappingModelCopyWithImpl<$Res,
        $Val extends InstitutionMappingModel>
    implements $InstitutionMappingModelCopyWith<$Res> {
  _$InstitutionMappingModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InstitutionMappingModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? college = null,
    Object? examGroup = null,
    Object? academicScope = null,
    Object? status = null,
  }) {
    return _then(_value.copyWith(
      college: null == college
          ? _value.college
          : college // ignore: cast_nullable_to_non_nullable
              as String,
      examGroup: null == examGroup
          ? _value.examGroup
          : examGroup // ignore: cast_nullable_to_non_nullable
              as String,
      academicScope: null == academicScope
          ? _value.academicScope
          : academicScope // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InstitutionMappingModelImplCopyWith<$Res>
    implements $InstitutionMappingModelCopyWith<$Res> {
  factory _$$InstitutionMappingModelImplCopyWith(
          _$InstitutionMappingModelImpl value,
          $Res Function(_$InstitutionMappingModelImpl) then) =
      __$$InstitutionMappingModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String college, String examGroup, String academicScope, String status});
}

/// @nodoc
class __$$InstitutionMappingModelImplCopyWithImpl<$Res>
    extends _$InstitutionMappingModelCopyWithImpl<$Res,
        _$InstitutionMappingModelImpl>
    implements _$$InstitutionMappingModelImplCopyWith<$Res> {
  __$$InstitutionMappingModelImplCopyWithImpl(
      _$InstitutionMappingModelImpl _value,
      $Res Function(_$InstitutionMappingModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of InstitutionMappingModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? college = null,
    Object? examGroup = null,
    Object? academicScope = null,
    Object? status = null,
  }) {
    return _then(_$InstitutionMappingModelImpl(
      college: null == college
          ? _value.college
          : college // ignore: cast_nullable_to_non_nullable
              as String,
      examGroup: null == examGroup
          ? _value.examGroup
          : examGroup // ignore: cast_nullable_to_non_nullable
              as String,
      academicScope: null == academicScope
          ? _value.academicScope
          : academicScope // ignore: cast_nullable_to_non_nullable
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
class _$InstitutionMappingModelImpl implements _InstitutionMappingModel {
  const _$InstitutionMappingModelImpl(
      {required this.college,
      required this.examGroup,
      required this.academicScope,
      required this.status});

  factory _$InstitutionMappingModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$InstitutionMappingModelImplFromJson(json);

  @override
  final String college;
  @override
  final String examGroup;
  @override
  final String academicScope;
  @override
  final String status;

  @override
  String toString() {
    return 'InstitutionMappingModel(college: $college, examGroup: $examGroup, academicScope: $academicScope, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InstitutionMappingModelImpl &&
            (identical(other.college, college) || other.college == college) &&
            (identical(other.examGroup, examGroup) ||
                other.examGroup == examGroup) &&
            (identical(other.academicScope, academicScope) ||
                other.academicScope == academicScope) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, college, examGroup, academicScope, status);

  /// Create a copy of InstitutionMappingModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InstitutionMappingModelImplCopyWith<_$InstitutionMappingModelImpl>
      get copyWith => __$$InstitutionMappingModelImplCopyWithImpl<
          _$InstitutionMappingModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InstitutionMappingModelImplToJson(
      this,
    );
  }
}

abstract class _InstitutionMappingModel implements InstitutionMappingModel {
  const factory _InstitutionMappingModel(
      {required final String college,
      required final String examGroup,
      required final String academicScope,
      required final String status}) = _$InstitutionMappingModelImpl;

  factory _InstitutionMappingModel.fromJson(Map<String, dynamic> json) =
      _$InstitutionMappingModelImpl.fromJson;

  @override
  String get college;
  @override
  String get examGroup;
  @override
  String get academicScope;
  @override
  String get status;

  /// Create a copy of InstitutionMappingModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InstitutionMappingModelImplCopyWith<_$InstitutionMappingModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

InstitutionSubscriptionModel _$InstitutionSubscriptionModelFromJson(
    Map<String, dynamic> json) {
  return _InstitutionSubscriptionModel.fromJson(json);
}

/// @nodoc
mixin _$InstitutionSubscriptionModel {
  String get id => throw _privateConstructorUsedError;
  String get plan => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String get expiryDate => throw _privateConstructorUsedError;
  int get usageUsed => throw _privateConstructorUsedError;
  int get usageTotal => throw _privateConstructorUsedError;

  /// Serializes this InstitutionSubscriptionModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of InstitutionSubscriptionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InstitutionSubscriptionModelCopyWith<InstitutionSubscriptionModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InstitutionSubscriptionModelCopyWith<$Res> {
  factory $InstitutionSubscriptionModelCopyWith(
          InstitutionSubscriptionModel value,
          $Res Function(InstitutionSubscriptionModel) then) =
      _$InstitutionSubscriptionModelCopyWithImpl<$Res,
          InstitutionSubscriptionModel>;
  @useResult
  $Res call(
      {String id,
      String plan,
      String status,
      String expiryDate,
      int usageUsed,
      int usageTotal});
}

/// @nodoc
class _$InstitutionSubscriptionModelCopyWithImpl<$Res,
        $Val extends InstitutionSubscriptionModel>
    implements $InstitutionSubscriptionModelCopyWith<$Res> {
  _$InstitutionSubscriptionModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InstitutionSubscriptionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? plan = null,
    Object? status = null,
    Object? expiryDate = null,
    Object? usageUsed = null,
    Object? usageTotal = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      plan: null == plan
          ? _value.plan
          : plan // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      expiryDate: null == expiryDate
          ? _value.expiryDate
          : expiryDate // ignore: cast_nullable_to_non_nullable
              as String,
      usageUsed: null == usageUsed
          ? _value.usageUsed
          : usageUsed // ignore: cast_nullable_to_non_nullable
              as int,
      usageTotal: null == usageTotal
          ? _value.usageTotal
          : usageTotal // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InstitutionSubscriptionModelImplCopyWith<$Res>
    implements $InstitutionSubscriptionModelCopyWith<$Res> {
  factory _$$InstitutionSubscriptionModelImplCopyWith(
          _$InstitutionSubscriptionModelImpl value,
          $Res Function(_$InstitutionSubscriptionModelImpl) then) =
      __$$InstitutionSubscriptionModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String plan,
      String status,
      String expiryDate,
      int usageUsed,
      int usageTotal});
}

/// @nodoc
class __$$InstitutionSubscriptionModelImplCopyWithImpl<$Res>
    extends _$InstitutionSubscriptionModelCopyWithImpl<$Res,
        _$InstitutionSubscriptionModelImpl>
    implements _$$InstitutionSubscriptionModelImplCopyWith<$Res> {
  __$$InstitutionSubscriptionModelImplCopyWithImpl(
      _$InstitutionSubscriptionModelImpl _value,
      $Res Function(_$InstitutionSubscriptionModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of InstitutionSubscriptionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? plan = null,
    Object? status = null,
    Object? expiryDate = null,
    Object? usageUsed = null,
    Object? usageTotal = null,
  }) {
    return _then(_$InstitutionSubscriptionModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      plan: null == plan
          ? _value.plan
          : plan // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      expiryDate: null == expiryDate
          ? _value.expiryDate
          : expiryDate // ignore: cast_nullable_to_non_nullable
              as String,
      usageUsed: null == usageUsed
          ? _value.usageUsed
          : usageUsed // ignore: cast_nullable_to_non_nullable
              as int,
      usageTotal: null == usageTotal
          ? _value.usageTotal
          : usageTotal // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InstitutionSubscriptionModelImpl
    implements _InstitutionSubscriptionModel {
  const _$InstitutionSubscriptionModelImpl(
      {required this.id,
      required this.plan,
      required this.status,
      required this.expiryDate,
      required this.usageUsed,
      required this.usageTotal});

  factory _$InstitutionSubscriptionModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$InstitutionSubscriptionModelImplFromJson(json);

  @override
  final String id;
  @override
  final String plan;
  @override
  final String status;
  @override
  final String expiryDate;
  @override
  final int usageUsed;
  @override
  final int usageTotal;

  @override
  String toString() {
    return 'InstitutionSubscriptionModel(id: $id, plan: $plan, status: $status, expiryDate: $expiryDate, usageUsed: $usageUsed, usageTotal: $usageTotal)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InstitutionSubscriptionModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.plan, plan) || other.plan == plan) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.expiryDate, expiryDate) ||
                other.expiryDate == expiryDate) &&
            (identical(other.usageUsed, usageUsed) ||
                other.usageUsed == usageUsed) &&
            (identical(other.usageTotal, usageTotal) ||
                other.usageTotal == usageTotal));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, plan, status, expiryDate, usageUsed, usageTotal);

  /// Create a copy of InstitutionSubscriptionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InstitutionSubscriptionModelImplCopyWith<
          _$InstitutionSubscriptionModelImpl>
      get copyWith => __$$InstitutionSubscriptionModelImplCopyWithImpl<
          _$InstitutionSubscriptionModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InstitutionSubscriptionModelImplToJson(
      this,
    );
  }
}

abstract class _InstitutionSubscriptionModel
    implements InstitutionSubscriptionModel {
  const factory _InstitutionSubscriptionModel(
      {required final String id,
      required final String plan,
      required final String status,
      required final String expiryDate,
      required final int usageUsed,
      required final int usageTotal}) = _$InstitutionSubscriptionModelImpl;

  factory _InstitutionSubscriptionModel.fromJson(Map<String, dynamic> json) =
      _$InstitutionSubscriptionModelImpl.fromJson;

  @override
  String get id;
  @override
  String get plan;
  @override
  String get status;
  @override
  String get expiryDate;
  @override
  int get usageUsed;
  @override
  int get usageTotal;

  /// Create a copy of InstitutionSubscriptionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InstitutionSubscriptionModelImplCopyWith<
          _$InstitutionSubscriptionModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

InstitutionAnalyticsPointModel _$InstitutionAnalyticsPointModelFromJson(
    Map<String, dynamic> json) {
  return _InstitutionAnalyticsPointModel.fromJson(json);
}

/// @nodoc
mixin _$InstitutionAnalyticsPointModel {
  String get label => throw _privateConstructorUsedError;
  double get attempts => throw _privateConstructorUsedError;
  double get completion => throw _privateConstructorUsedError;

  /// Serializes this InstitutionAnalyticsPointModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of InstitutionAnalyticsPointModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InstitutionAnalyticsPointModelCopyWith<InstitutionAnalyticsPointModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InstitutionAnalyticsPointModelCopyWith<$Res> {
  factory $InstitutionAnalyticsPointModelCopyWith(
          InstitutionAnalyticsPointModel value,
          $Res Function(InstitutionAnalyticsPointModel) then) =
      _$InstitutionAnalyticsPointModelCopyWithImpl<$Res,
          InstitutionAnalyticsPointModel>;
  @useResult
  $Res call({String label, double attempts, double completion});
}

/// @nodoc
class _$InstitutionAnalyticsPointModelCopyWithImpl<$Res,
        $Val extends InstitutionAnalyticsPointModel>
    implements $InstitutionAnalyticsPointModelCopyWith<$Res> {
  _$InstitutionAnalyticsPointModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InstitutionAnalyticsPointModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? label = null,
    Object? attempts = null,
    Object? completion = null,
  }) {
    return _then(_value.copyWith(
      label: null == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String,
      attempts: null == attempts
          ? _value.attempts
          : attempts // ignore: cast_nullable_to_non_nullable
              as double,
      completion: null == completion
          ? _value.completion
          : completion // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InstitutionAnalyticsPointModelImplCopyWith<$Res>
    implements $InstitutionAnalyticsPointModelCopyWith<$Res> {
  factory _$$InstitutionAnalyticsPointModelImplCopyWith(
          _$InstitutionAnalyticsPointModelImpl value,
          $Res Function(_$InstitutionAnalyticsPointModelImpl) then) =
      __$$InstitutionAnalyticsPointModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String label, double attempts, double completion});
}

/// @nodoc
class __$$InstitutionAnalyticsPointModelImplCopyWithImpl<$Res>
    extends _$InstitutionAnalyticsPointModelCopyWithImpl<$Res,
        _$InstitutionAnalyticsPointModelImpl>
    implements _$$InstitutionAnalyticsPointModelImplCopyWith<$Res> {
  __$$InstitutionAnalyticsPointModelImplCopyWithImpl(
      _$InstitutionAnalyticsPointModelImpl _value,
      $Res Function(_$InstitutionAnalyticsPointModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of InstitutionAnalyticsPointModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? label = null,
    Object? attempts = null,
    Object? completion = null,
  }) {
    return _then(_$InstitutionAnalyticsPointModelImpl(
      label: null == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String,
      attempts: null == attempts
          ? _value.attempts
          : attempts // ignore: cast_nullable_to_non_nullable
              as double,
      completion: null == completion
          ? _value.completion
          : completion // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InstitutionAnalyticsPointModelImpl
    implements _InstitutionAnalyticsPointModel {
  const _$InstitutionAnalyticsPointModelImpl(
      {required this.label, required this.attempts, required this.completion});

  factory _$InstitutionAnalyticsPointModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$InstitutionAnalyticsPointModelImplFromJson(json);

  @override
  final String label;
  @override
  final double attempts;
  @override
  final double completion;

  @override
  String toString() {
    return 'InstitutionAnalyticsPointModel(label: $label, attempts: $attempts, completion: $completion)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InstitutionAnalyticsPointModelImpl &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.attempts, attempts) ||
                other.attempts == attempts) &&
            (identical(other.completion, completion) ||
                other.completion == completion));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, label, attempts, completion);

  /// Create a copy of InstitutionAnalyticsPointModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InstitutionAnalyticsPointModelImplCopyWith<
          _$InstitutionAnalyticsPointModelImpl>
      get copyWith => __$$InstitutionAnalyticsPointModelImplCopyWithImpl<
          _$InstitutionAnalyticsPointModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InstitutionAnalyticsPointModelImplToJson(
      this,
    );
  }
}

abstract class _InstitutionAnalyticsPointModel
    implements InstitutionAnalyticsPointModel {
  const factory _InstitutionAnalyticsPointModel(
      {required final String label,
      required final double attempts,
      required final double completion}) = _$InstitutionAnalyticsPointModelImpl;

  factory _InstitutionAnalyticsPointModel.fromJson(Map<String, dynamic> json) =
      _$InstitutionAnalyticsPointModelImpl.fromJson;

  @override
  String get label;
  @override
  double get attempts;
  @override
  double get completion;

  /// Create a copy of InstitutionAnalyticsPointModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InstitutionAnalyticsPointModelImplCopyWith<
          _$InstitutionAnalyticsPointModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
