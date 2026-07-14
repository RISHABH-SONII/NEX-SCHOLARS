// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'institution_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

InstitutionModel _$InstitutionModelFromJson(Map<String, dynamic> json) {
  return _InstitutionModel.fromJson(json);
}

/// @nodoc
mixin _$InstitutionModel {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get code => throw _privateConstructorUsedError;
  String get region => throw _privateConstructorUsedError;
  String get subscriptionPlan => throw _privateConstructorUsedError;
  String get subscriptionStatus => throw _privateConstructorUsedError;
  int get capacityUsed => throw _privateConstructorUsedError;
  int get capacityTotal => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String get lastActivity => throw _privateConstructorUsedError;
  int get colleges => throw _privateConstructorUsedError;
  int get examGroups => throw _privateConstructorUsedError;
  List<InstitutionMetricModel> get metrics =>
      throw _privateConstructorUsedError;
  List<InstitutionActivityModel> get activity =>
      throw _privateConstructorUsedError;
  List<InstitutionAlertModel> get alerts => throw _privateConstructorUsedError;

  /// Serializes this InstitutionModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of InstitutionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InstitutionModelCopyWith<InstitutionModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InstitutionModelCopyWith<$Res> {
  factory $InstitutionModelCopyWith(
          InstitutionModel value, $Res Function(InstitutionModel) then) =
      _$InstitutionModelCopyWithImpl<$Res, InstitutionModel>;
  @useResult
  $Res call(
      {String id,
      String name,
      String code,
      String region,
      String subscriptionPlan,
      String subscriptionStatus,
      int capacityUsed,
      int capacityTotal,
      String status,
      String lastActivity,
      int colleges,
      int examGroups,
      List<InstitutionMetricModel> metrics,
      List<InstitutionActivityModel> activity,
      List<InstitutionAlertModel> alerts});
}

/// @nodoc
class _$InstitutionModelCopyWithImpl<$Res, $Val extends InstitutionModel>
    implements $InstitutionModelCopyWith<$Res> {
  _$InstitutionModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InstitutionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? code = null,
    Object? region = null,
    Object? subscriptionPlan = null,
    Object? subscriptionStatus = null,
    Object? capacityUsed = null,
    Object? capacityTotal = null,
    Object? status = null,
    Object? lastActivity = null,
    Object? colleges = null,
    Object? examGroups = null,
    Object? metrics = null,
    Object? activity = null,
    Object? alerts = null,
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
      region: null == region
          ? _value.region
          : region // ignore: cast_nullable_to_non_nullable
              as String,
      subscriptionPlan: null == subscriptionPlan
          ? _value.subscriptionPlan
          : subscriptionPlan // ignore: cast_nullable_to_non_nullable
              as String,
      subscriptionStatus: null == subscriptionStatus
          ? _value.subscriptionStatus
          : subscriptionStatus // ignore: cast_nullable_to_non_nullable
              as String,
      capacityUsed: null == capacityUsed
          ? _value.capacityUsed
          : capacityUsed // ignore: cast_nullable_to_non_nullable
              as int,
      capacityTotal: null == capacityTotal
          ? _value.capacityTotal
          : capacityTotal // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      lastActivity: null == lastActivity
          ? _value.lastActivity
          : lastActivity // ignore: cast_nullable_to_non_nullable
              as String,
      colleges: null == colleges
          ? _value.colleges
          : colleges // ignore: cast_nullable_to_non_nullable
              as int,
      examGroups: null == examGroups
          ? _value.examGroups
          : examGroups // ignore: cast_nullable_to_non_nullable
              as int,
      metrics: null == metrics
          ? _value.metrics
          : metrics // ignore: cast_nullable_to_non_nullable
              as List<InstitutionMetricModel>,
      activity: null == activity
          ? _value.activity
          : activity // ignore: cast_nullable_to_non_nullable
              as List<InstitutionActivityModel>,
      alerts: null == alerts
          ? _value.alerts
          : alerts // ignore: cast_nullable_to_non_nullable
              as List<InstitutionAlertModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InstitutionModelImplCopyWith<$Res>
    implements $InstitutionModelCopyWith<$Res> {
  factory _$$InstitutionModelImplCopyWith(_$InstitutionModelImpl value,
          $Res Function(_$InstitutionModelImpl) then) =
      __$$InstitutionModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      String code,
      String region,
      String subscriptionPlan,
      String subscriptionStatus,
      int capacityUsed,
      int capacityTotal,
      String status,
      String lastActivity,
      int colleges,
      int examGroups,
      List<InstitutionMetricModel> metrics,
      List<InstitutionActivityModel> activity,
      List<InstitutionAlertModel> alerts});
}

/// @nodoc
class __$$InstitutionModelImplCopyWithImpl<$Res>
    extends _$InstitutionModelCopyWithImpl<$Res, _$InstitutionModelImpl>
    implements _$$InstitutionModelImplCopyWith<$Res> {
  __$$InstitutionModelImplCopyWithImpl(_$InstitutionModelImpl _value,
      $Res Function(_$InstitutionModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of InstitutionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? code = null,
    Object? region = null,
    Object? subscriptionPlan = null,
    Object? subscriptionStatus = null,
    Object? capacityUsed = null,
    Object? capacityTotal = null,
    Object? status = null,
    Object? lastActivity = null,
    Object? colleges = null,
    Object? examGroups = null,
    Object? metrics = null,
    Object? activity = null,
    Object? alerts = null,
  }) {
    return _then(_$InstitutionModelImpl(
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
      region: null == region
          ? _value.region
          : region // ignore: cast_nullable_to_non_nullable
              as String,
      subscriptionPlan: null == subscriptionPlan
          ? _value.subscriptionPlan
          : subscriptionPlan // ignore: cast_nullable_to_non_nullable
              as String,
      subscriptionStatus: null == subscriptionStatus
          ? _value.subscriptionStatus
          : subscriptionStatus // ignore: cast_nullable_to_non_nullable
              as String,
      capacityUsed: null == capacityUsed
          ? _value.capacityUsed
          : capacityUsed // ignore: cast_nullable_to_non_nullable
              as int,
      capacityTotal: null == capacityTotal
          ? _value.capacityTotal
          : capacityTotal // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      lastActivity: null == lastActivity
          ? _value.lastActivity
          : lastActivity // ignore: cast_nullable_to_non_nullable
              as String,
      colleges: null == colleges
          ? _value.colleges
          : colleges // ignore: cast_nullable_to_non_nullable
              as int,
      examGroups: null == examGroups
          ? _value.examGroups
          : examGroups // ignore: cast_nullable_to_non_nullable
              as int,
      metrics: null == metrics
          ? _value._metrics
          : metrics // ignore: cast_nullable_to_non_nullable
              as List<InstitutionMetricModel>,
      activity: null == activity
          ? _value._activity
          : activity // ignore: cast_nullable_to_non_nullable
              as List<InstitutionActivityModel>,
      alerts: null == alerts
          ? _value._alerts
          : alerts // ignore: cast_nullable_to_non_nullable
              as List<InstitutionAlertModel>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InstitutionModelImpl implements _InstitutionModel {
  const _$InstitutionModelImpl(
      {required this.id,
      required this.name,
      required this.code,
      required this.region,
      required this.subscriptionPlan,
      required this.subscriptionStatus,
      required this.capacityUsed,
      required this.capacityTotal,
      required this.status,
      required this.lastActivity,
      required this.colleges,
      required this.examGroups,
      required final List<InstitutionMetricModel> metrics,
      required final List<InstitutionActivityModel> activity,
      required final List<InstitutionAlertModel> alerts})
      : _metrics = metrics,
        _activity = activity,
        _alerts = alerts;

  factory _$InstitutionModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$InstitutionModelImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String code;
  @override
  final String region;
  @override
  final String subscriptionPlan;
  @override
  final String subscriptionStatus;
  @override
  final int capacityUsed;
  @override
  final int capacityTotal;
  @override
  final String status;
  @override
  final String lastActivity;
  @override
  final int colleges;
  @override
  final int examGroups;
  final List<InstitutionMetricModel> _metrics;
  @override
  List<InstitutionMetricModel> get metrics {
    if (_metrics is EqualUnmodifiableListView) return _metrics;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_metrics);
  }

  final List<InstitutionActivityModel> _activity;
  @override
  List<InstitutionActivityModel> get activity {
    if (_activity is EqualUnmodifiableListView) return _activity;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_activity);
  }

  final List<InstitutionAlertModel> _alerts;
  @override
  List<InstitutionAlertModel> get alerts {
    if (_alerts is EqualUnmodifiableListView) return _alerts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_alerts);
  }

  @override
  String toString() {
    return 'InstitutionModel(id: $id, name: $name, code: $code, region: $region, subscriptionPlan: $subscriptionPlan, subscriptionStatus: $subscriptionStatus, capacityUsed: $capacityUsed, capacityTotal: $capacityTotal, status: $status, lastActivity: $lastActivity, colleges: $colleges, examGroups: $examGroups, metrics: $metrics, activity: $activity, alerts: $alerts)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InstitutionModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.region, region) || other.region == region) &&
            (identical(other.subscriptionPlan, subscriptionPlan) ||
                other.subscriptionPlan == subscriptionPlan) &&
            (identical(other.subscriptionStatus, subscriptionStatus) ||
                other.subscriptionStatus == subscriptionStatus) &&
            (identical(other.capacityUsed, capacityUsed) ||
                other.capacityUsed == capacityUsed) &&
            (identical(other.capacityTotal, capacityTotal) ||
                other.capacityTotal == capacityTotal) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.lastActivity, lastActivity) ||
                other.lastActivity == lastActivity) &&
            (identical(other.colleges, colleges) ||
                other.colleges == colleges) &&
            (identical(other.examGroups, examGroups) ||
                other.examGroups == examGroups) &&
            const DeepCollectionEquality().equals(other._metrics, _metrics) &&
            const DeepCollectionEquality().equals(other._activity, _activity) &&
            const DeepCollectionEquality().equals(other._alerts, _alerts));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      code,
      region,
      subscriptionPlan,
      subscriptionStatus,
      capacityUsed,
      capacityTotal,
      status,
      lastActivity,
      colleges,
      examGroups,
      const DeepCollectionEquality().hash(_metrics),
      const DeepCollectionEquality().hash(_activity),
      const DeepCollectionEquality().hash(_alerts));

  /// Create a copy of InstitutionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InstitutionModelImplCopyWith<_$InstitutionModelImpl> get copyWith =>
      __$$InstitutionModelImplCopyWithImpl<_$InstitutionModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InstitutionModelImplToJson(
      this,
    );
  }
}

abstract class _InstitutionModel implements InstitutionModel {
  const factory _InstitutionModel(
          {required final String id,
          required final String name,
          required final String code,
          required final String region,
          required final String subscriptionPlan,
          required final String subscriptionStatus,
          required final int capacityUsed,
          required final int capacityTotal,
          required final String status,
          required final String lastActivity,
          required final int colleges,
          required final int examGroups,
          required final List<InstitutionMetricModel> metrics,
          required final List<InstitutionActivityModel> activity,
          required final List<InstitutionAlertModel> alerts}) =
      _$InstitutionModelImpl;

  factory _InstitutionModel.fromJson(Map<String, dynamic> json) =
      _$InstitutionModelImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get code;
  @override
  String get region;
  @override
  String get subscriptionPlan;
  @override
  String get subscriptionStatus;
  @override
  int get capacityUsed;
  @override
  int get capacityTotal;
  @override
  String get status;
  @override
  String get lastActivity;
  @override
  int get colleges;
  @override
  int get examGroups;
  @override
  List<InstitutionMetricModel> get metrics;
  @override
  List<InstitutionActivityModel> get activity;
  @override
  List<InstitutionAlertModel> get alerts;

  /// Create a copy of InstitutionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InstitutionModelImplCopyWith<_$InstitutionModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

InstitutionMetricModel _$InstitutionMetricModelFromJson(
    Map<String, dynamic> json) {
  return _InstitutionMetricModel.fromJson(json);
}

/// @nodoc
mixin _$InstitutionMetricModel {
  String get label => throw _privateConstructorUsedError;
  String get value => throw _privateConstructorUsedError;
  double get trend => throw _privateConstructorUsedError;

  /// Serializes this InstitutionMetricModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of InstitutionMetricModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InstitutionMetricModelCopyWith<InstitutionMetricModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InstitutionMetricModelCopyWith<$Res> {
  factory $InstitutionMetricModelCopyWith(InstitutionMetricModel value,
          $Res Function(InstitutionMetricModel) then) =
      _$InstitutionMetricModelCopyWithImpl<$Res, InstitutionMetricModel>;
  @useResult
  $Res call({String label, String value, double trend});
}

/// @nodoc
class _$InstitutionMetricModelCopyWithImpl<$Res,
        $Val extends InstitutionMetricModel>
    implements $InstitutionMetricModelCopyWith<$Res> {
  _$InstitutionMetricModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InstitutionMetricModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? label = null,
    Object? value = null,
    Object? trend = null,
  }) {
    return _then(_value.copyWith(
      label: null == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String,
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as String,
      trend: null == trend
          ? _value.trend
          : trend // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InstitutionMetricModelImplCopyWith<$Res>
    implements $InstitutionMetricModelCopyWith<$Res> {
  factory _$$InstitutionMetricModelImplCopyWith(
          _$InstitutionMetricModelImpl value,
          $Res Function(_$InstitutionMetricModelImpl) then) =
      __$$InstitutionMetricModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String label, String value, double trend});
}

/// @nodoc
class __$$InstitutionMetricModelImplCopyWithImpl<$Res>
    extends _$InstitutionMetricModelCopyWithImpl<$Res,
        _$InstitutionMetricModelImpl>
    implements _$$InstitutionMetricModelImplCopyWith<$Res> {
  __$$InstitutionMetricModelImplCopyWithImpl(
      _$InstitutionMetricModelImpl _value,
      $Res Function(_$InstitutionMetricModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of InstitutionMetricModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? label = null,
    Object? value = null,
    Object? trend = null,
  }) {
    return _then(_$InstitutionMetricModelImpl(
      label: null == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String,
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as String,
      trend: null == trend
          ? _value.trend
          : trend // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InstitutionMetricModelImpl implements _InstitutionMetricModel {
  const _$InstitutionMetricModelImpl(
      {required this.label, required this.value, required this.trend});

  factory _$InstitutionMetricModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$InstitutionMetricModelImplFromJson(json);

  @override
  final String label;
  @override
  final String value;
  @override
  final double trend;

  @override
  String toString() {
    return 'InstitutionMetricModel(label: $label, value: $value, trend: $trend)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InstitutionMetricModelImpl &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.trend, trend) || other.trend == trend));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, label, value, trend);

  /// Create a copy of InstitutionMetricModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InstitutionMetricModelImplCopyWith<_$InstitutionMetricModelImpl>
      get copyWith => __$$InstitutionMetricModelImplCopyWithImpl<
          _$InstitutionMetricModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InstitutionMetricModelImplToJson(
      this,
    );
  }
}

abstract class _InstitutionMetricModel implements InstitutionMetricModel {
  const factory _InstitutionMetricModel(
      {required final String label,
      required final String value,
      required final double trend}) = _$InstitutionMetricModelImpl;

  factory _InstitutionMetricModel.fromJson(Map<String, dynamic> json) =
      _$InstitutionMetricModelImpl.fromJson;

  @override
  String get label;
  @override
  String get value;
  @override
  double get trend;

  /// Create a copy of InstitutionMetricModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InstitutionMetricModelImplCopyWith<_$InstitutionMetricModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

InstitutionActivityModel _$InstitutionActivityModelFromJson(
    Map<String, dynamic> json) {
  return _InstitutionActivityModel.fromJson(json);
}

/// @nodoc
mixin _$InstitutionActivityModel {
  String get title => throw _privateConstructorUsedError;
  String get timestamp => throw _privateConstructorUsedError;
  String get actor => throw _privateConstructorUsedError;

  /// Serializes this InstitutionActivityModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of InstitutionActivityModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InstitutionActivityModelCopyWith<InstitutionActivityModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InstitutionActivityModelCopyWith<$Res> {
  factory $InstitutionActivityModelCopyWith(InstitutionActivityModel value,
          $Res Function(InstitutionActivityModel) then) =
      _$InstitutionActivityModelCopyWithImpl<$Res, InstitutionActivityModel>;
  @useResult
  $Res call({String title, String timestamp, String actor});
}

/// @nodoc
class _$InstitutionActivityModelCopyWithImpl<$Res,
        $Val extends InstitutionActivityModel>
    implements $InstitutionActivityModelCopyWith<$Res> {
  _$InstitutionActivityModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InstitutionActivityModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? timestamp = null,
    Object? actor = null,
  }) {
    return _then(_value.copyWith(
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as String,
      actor: null == actor
          ? _value.actor
          : actor // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InstitutionActivityModelImplCopyWith<$Res>
    implements $InstitutionActivityModelCopyWith<$Res> {
  factory _$$InstitutionActivityModelImplCopyWith(
          _$InstitutionActivityModelImpl value,
          $Res Function(_$InstitutionActivityModelImpl) then) =
      __$$InstitutionActivityModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String title, String timestamp, String actor});
}

/// @nodoc
class __$$InstitutionActivityModelImplCopyWithImpl<$Res>
    extends _$InstitutionActivityModelCopyWithImpl<$Res,
        _$InstitutionActivityModelImpl>
    implements _$$InstitutionActivityModelImplCopyWith<$Res> {
  __$$InstitutionActivityModelImplCopyWithImpl(
      _$InstitutionActivityModelImpl _value,
      $Res Function(_$InstitutionActivityModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of InstitutionActivityModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? timestamp = null,
    Object? actor = null,
  }) {
    return _then(_$InstitutionActivityModelImpl(
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as String,
      actor: null == actor
          ? _value.actor
          : actor // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InstitutionActivityModelImpl implements _InstitutionActivityModel {
  const _$InstitutionActivityModelImpl(
      {required this.title, required this.timestamp, required this.actor});

  factory _$InstitutionActivityModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$InstitutionActivityModelImplFromJson(json);

  @override
  final String title;
  @override
  final String timestamp;
  @override
  final String actor;

  @override
  String toString() {
    return 'InstitutionActivityModel(title: $title, timestamp: $timestamp, actor: $actor)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InstitutionActivityModelImpl &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.actor, actor) || other.actor == actor));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, title, timestamp, actor);

  /// Create a copy of InstitutionActivityModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InstitutionActivityModelImplCopyWith<_$InstitutionActivityModelImpl>
      get copyWith => __$$InstitutionActivityModelImplCopyWithImpl<
          _$InstitutionActivityModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InstitutionActivityModelImplToJson(
      this,
    );
  }
}

abstract class _InstitutionActivityModel implements InstitutionActivityModel {
  const factory _InstitutionActivityModel(
      {required final String title,
      required final String timestamp,
      required final String actor}) = _$InstitutionActivityModelImpl;

  factory _InstitutionActivityModel.fromJson(Map<String, dynamic> json) =
      _$InstitutionActivityModelImpl.fromJson;

  @override
  String get title;
  @override
  String get timestamp;
  @override
  String get actor;

  /// Create a copy of InstitutionActivityModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InstitutionActivityModelImplCopyWith<_$InstitutionActivityModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

InstitutionAlertModel _$InstitutionAlertModelFromJson(
    Map<String, dynamic> json) {
  return _InstitutionAlertModel.fromJson(json);
}

/// @nodoc
mixin _$InstitutionAlertModel {
  String get title => throw _privateConstructorUsedError;
  String get severity => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;

  /// Serializes this InstitutionAlertModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of InstitutionAlertModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InstitutionAlertModelCopyWith<InstitutionAlertModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InstitutionAlertModelCopyWith<$Res> {
  factory $InstitutionAlertModelCopyWith(InstitutionAlertModel value,
          $Res Function(InstitutionAlertModel) then) =
      _$InstitutionAlertModelCopyWithImpl<$Res, InstitutionAlertModel>;
  @useResult
  $Res call({String title, String severity, String status});
}

/// @nodoc
class _$InstitutionAlertModelCopyWithImpl<$Res,
        $Val extends InstitutionAlertModel>
    implements $InstitutionAlertModelCopyWith<$Res> {
  _$InstitutionAlertModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InstitutionAlertModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? severity = null,
    Object? status = null,
  }) {
    return _then(_value.copyWith(
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      severity: null == severity
          ? _value.severity
          : severity // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InstitutionAlertModelImplCopyWith<$Res>
    implements $InstitutionAlertModelCopyWith<$Res> {
  factory _$$InstitutionAlertModelImplCopyWith(
          _$InstitutionAlertModelImpl value,
          $Res Function(_$InstitutionAlertModelImpl) then) =
      __$$InstitutionAlertModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String title, String severity, String status});
}

/// @nodoc
class __$$InstitutionAlertModelImplCopyWithImpl<$Res>
    extends _$InstitutionAlertModelCopyWithImpl<$Res,
        _$InstitutionAlertModelImpl>
    implements _$$InstitutionAlertModelImplCopyWith<$Res> {
  __$$InstitutionAlertModelImplCopyWithImpl(_$InstitutionAlertModelImpl _value,
      $Res Function(_$InstitutionAlertModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of InstitutionAlertModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? severity = null,
    Object? status = null,
  }) {
    return _then(_$InstitutionAlertModelImpl(
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      severity: null == severity
          ? _value.severity
          : severity // ignore: cast_nullable_to_non_nullable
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
class _$InstitutionAlertModelImpl implements _InstitutionAlertModel {
  const _$InstitutionAlertModelImpl(
      {required this.title, required this.severity, required this.status});

  factory _$InstitutionAlertModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$InstitutionAlertModelImplFromJson(json);

  @override
  final String title;
  @override
  final String severity;
  @override
  final String status;

  @override
  String toString() {
    return 'InstitutionAlertModel(title: $title, severity: $severity, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InstitutionAlertModelImpl &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.severity, severity) ||
                other.severity == severity) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, title, severity, status);

  /// Create a copy of InstitutionAlertModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InstitutionAlertModelImplCopyWith<_$InstitutionAlertModelImpl>
      get copyWith => __$$InstitutionAlertModelImplCopyWithImpl<
          _$InstitutionAlertModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InstitutionAlertModelImplToJson(
      this,
    );
  }
}

abstract class _InstitutionAlertModel implements InstitutionAlertModel {
  const factory _InstitutionAlertModel(
      {required final String title,
      required final String severity,
      required final String status}) = _$InstitutionAlertModelImpl;

  factory _InstitutionAlertModel.fromJson(Map<String, dynamic> json) =
      _$InstitutionAlertModelImpl.fromJson;

  @override
  String get title;
  @override
  String get severity;
  @override
  String get status;

  /// Create a copy of InstitutionAlertModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InstitutionAlertModelImplCopyWith<_$InstitutionAlertModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
