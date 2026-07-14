// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'subscription_detail_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SubscriptionDetailModel _$SubscriptionDetailModelFromJson(
    Map<String, dynamic> json) {
  return _SubscriptionDetailModel.fromJson(json);
}

/// @nodoc
mixin _$SubscriptionDetailModel {
  SubscriptionModel get overview => throw _privateConstructorUsedError;
  SubscriptionInstitutionInfoModel get institution =>
      throw _privateConstructorUsedError;
  List<SubscriptionScopeModel> get scope => throw _privateConstructorUsedError;
  List<SubscriptionUsageMetricModel> get usageMetrics =>
      throw _privateConstructorUsedError;
  List<UsagePointModel> get analytics => throw _privateConstructorUsedError;
  List<SubscriptionCapacityModel> get capacity =>
      throw _privateConstructorUsedError;
  List<SubscriptionActivityModel> get activity =>
      throw _privateConstructorUsedError;
  List<SubscriptionAlertModel> get alerts => throw _privateConstructorUsedError;

  /// Serializes this SubscriptionDetailModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionDetailModelCopyWith<SubscriptionDetailModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionDetailModelCopyWith<$Res> {
  factory $SubscriptionDetailModelCopyWith(SubscriptionDetailModel value,
          $Res Function(SubscriptionDetailModel) then) =
      _$SubscriptionDetailModelCopyWithImpl<$Res, SubscriptionDetailModel>;
  @useResult
  $Res call(
      {SubscriptionModel overview,
      SubscriptionInstitutionInfoModel institution,
      List<SubscriptionScopeModel> scope,
      List<SubscriptionUsageMetricModel> usageMetrics,
      List<UsagePointModel> analytics,
      List<SubscriptionCapacityModel> capacity,
      List<SubscriptionActivityModel> activity,
      List<SubscriptionAlertModel> alerts});

  $SubscriptionModelCopyWith<$Res> get overview;
  $SubscriptionInstitutionInfoModelCopyWith<$Res> get institution;
}

/// @nodoc
class _$SubscriptionDetailModelCopyWithImpl<$Res,
        $Val extends SubscriptionDetailModel>
    implements $SubscriptionDetailModelCopyWith<$Res> {
  _$SubscriptionDetailModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? overview = null,
    Object? institution = null,
    Object? scope = null,
    Object? usageMetrics = null,
    Object? analytics = null,
    Object? capacity = null,
    Object? activity = null,
    Object? alerts = null,
  }) {
    return _then(_value.copyWith(
      overview: null == overview
          ? _value.overview
          : overview // ignore: cast_nullable_to_non_nullable
              as SubscriptionModel,
      institution: null == institution
          ? _value.institution
          : institution // ignore: cast_nullable_to_non_nullable
              as SubscriptionInstitutionInfoModel,
      scope: null == scope
          ? _value.scope
          : scope // ignore: cast_nullable_to_non_nullable
              as List<SubscriptionScopeModel>,
      usageMetrics: null == usageMetrics
          ? _value.usageMetrics
          : usageMetrics // ignore: cast_nullable_to_non_nullable
              as List<SubscriptionUsageMetricModel>,
      analytics: null == analytics
          ? _value.analytics
          : analytics // ignore: cast_nullable_to_non_nullable
              as List<UsagePointModel>,
      capacity: null == capacity
          ? _value.capacity
          : capacity // ignore: cast_nullable_to_non_nullable
              as List<SubscriptionCapacityModel>,
      activity: null == activity
          ? _value.activity
          : activity // ignore: cast_nullable_to_non_nullable
              as List<SubscriptionActivityModel>,
      alerts: null == alerts
          ? _value.alerts
          : alerts // ignore: cast_nullable_to_non_nullable
              as List<SubscriptionAlertModel>,
    ) as $Val);
  }

  /// Create a copy of SubscriptionDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SubscriptionModelCopyWith<$Res> get overview {
    return $SubscriptionModelCopyWith<$Res>(_value.overview, (value) {
      return _then(_value.copyWith(overview: value) as $Val);
    });
  }

  /// Create a copy of SubscriptionDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SubscriptionInstitutionInfoModelCopyWith<$Res> get institution {
    return $SubscriptionInstitutionInfoModelCopyWith<$Res>(_value.institution,
        (value) {
      return _then(_value.copyWith(institution: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SubscriptionDetailModelImplCopyWith<$Res>
    implements $SubscriptionDetailModelCopyWith<$Res> {
  factory _$$SubscriptionDetailModelImplCopyWith(
          _$SubscriptionDetailModelImpl value,
          $Res Function(_$SubscriptionDetailModelImpl) then) =
      __$$SubscriptionDetailModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {SubscriptionModel overview,
      SubscriptionInstitutionInfoModel institution,
      List<SubscriptionScopeModel> scope,
      List<SubscriptionUsageMetricModel> usageMetrics,
      List<UsagePointModel> analytics,
      List<SubscriptionCapacityModel> capacity,
      List<SubscriptionActivityModel> activity,
      List<SubscriptionAlertModel> alerts});

  @override
  $SubscriptionModelCopyWith<$Res> get overview;
  @override
  $SubscriptionInstitutionInfoModelCopyWith<$Res> get institution;
}

/// @nodoc
class __$$SubscriptionDetailModelImplCopyWithImpl<$Res>
    extends _$SubscriptionDetailModelCopyWithImpl<$Res,
        _$SubscriptionDetailModelImpl>
    implements _$$SubscriptionDetailModelImplCopyWith<$Res> {
  __$$SubscriptionDetailModelImplCopyWithImpl(
      _$SubscriptionDetailModelImpl _value,
      $Res Function(_$SubscriptionDetailModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of SubscriptionDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? overview = null,
    Object? institution = null,
    Object? scope = null,
    Object? usageMetrics = null,
    Object? analytics = null,
    Object? capacity = null,
    Object? activity = null,
    Object? alerts = null,
  }) {
    return _then(_$SubscriptionDetailModelImpl(
      overview: null == overview
          ? _value.overview
          : overview // ignore: cast_nullable_to_non_nullable
              as SubscriptionModel,
      institution: null == institution
          ? _value.institution
          : institution // ignore: cast_nullable_to_non_nullable
              as SubscriptionInstitutionInfoModel,
      scope: null == scope
          ? _value._scope
          : scope // ignore: cast_nullable_to_non_nullable
              as List<SubscriptionScopeModel>,
      usageMetrics: null == usageMetrics
          ? _value._usageMetrics
          : usageMetrics // ignore: cast_nullable_to_non_nullable
              as List<SubscriptionUsageMetricModel>,
      analytics: null == analytics
          ? _value._analytics
          : analytics // ignore: cast_nullable_to_non_nullable
              as List<UsagePointModel>,
      capacity: null == capacity
          ? _value._capacity
          : capacity // ignore: cast_nullable_to_non_nullable
              as List<SubscriptionCapacityModel>,
      activity: null == activity
          ? _value._activity
          : activity // ignore: cast_nullable_to_non_nullable
              as List<SubscriptionActivityModel>,
      alerts: null == alerts
          ? _value._alerts
          : alerts // ignore: cast_nullable_to_non_nullable
              as List<SubscriptionAlertModel>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SubscriptionDetailModelImpl implements _SubscriptionDetailModel {
  const _$SubscriptionDetailModelImpl(
      {required this.overview,
      required this.institution,
      required final List<SubscriptionScopeModel> scope,
      required final List<SubscriptionUsageMetricModel> usageMetrics,
      required final List<UsagePointModel> analytics,
      required final List<SubscriptionCapacityModel> capacity,
      required final List<SubscriptionActivityModel> activity,
      required final List<SubscriptionAlertModel> alerts})
      : _scope = scope,
        _usageMetrics = usageMetrics,
        _analytics = analytics,
        _capacity = capacity,
        _activity = activity,
        _alerts = alerts;

  factory _$SubscriptionDetailModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubscriptionDetailModelImplFromJson(json);

  @override
  final SubscriptionModel overview;
  @override
  final SubscriptionInstitutionInfoModel institution;
  final List<SubscriptionScopeModel> _scope;
  @override
  List<SubscriptionScopeModel> get scope {
    if (_scope is EqualUnmodifiableListView) return _scope;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_scope);
  }

  final List<SubscriptionUsageMetricModel> _usageMetrics;
  @override
  List<SubscriptionUsageMetricModel> get usageMetrics {
    if (_usageMetrics is EqualUnmodifiableListView) return _usageMetrics;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_usageMetrics);
  }

  final List<UsagePointModel> _analytics;
  @override
  List<UsagePointModel> get analytics {
    if (_analytics is EqualUnmodifiableListView) return _analytics;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_analytics);
  }

  final List<SubscriptionCapacityModel> _capacity;
  @override
  List<SubscriptionCapacityModel> get capacity {
    if (_capacity is EqualUnmodifiableListView) return _capacity;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_capacity);
  }

  final List<SubscriptionActivityModel> _activity;
  @override
  List<SubscriptionActivityModel> get activity {
    if (_activity is EqualUnmodifiableListView) return _activity;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_activity);
  }

  final List<SubscriptionAlertModel> _alerts;
  @override
  List<SubscriptionAlertModel> get alerts {
    if (_alerts is EqualUnmodifiableListView) return _alerts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_alerts);
  }

  @override
  String toString() {
    return 'SubscriptionDetailModel(overview: $overview, institution: $institution, scope: $scope, usageMetrics: $usageMetrics, analytics: $analytics, capacity: $capacity, activity: $activity, alerts: $alerts)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionDetailModelImpl &&
            (identical(other.overview, overview) ||
                other.overview == overview) &&
            (identical(other.institution, institution) ||
                other.institution == institution) &&
            const DeepCollectionEquality().equals(other._scope, _scope) &&
            const DeepCollectionEquality()
                .equals(other._usageMetrics, _usageMetrics) &&
            const DeepCollectionEquality()
                .equals(other._analytics, _analytics) &&
            const DeepCollectionEquality().equals(other._capacity, _capacity) &&
            const DeepCollectionEquality().equals(other._activity, _activity) &&
            const DeepCollectionEquality().equals(other._alerts, _alerts));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      overview,
      institution,
      const DeepCollectionEquality().hash(_scope),
      const DeepCollectionEquality().hash(_usageMetrics),
      const DeepCollectionEquality().hash(_analytics),
      const DeepCollectionEquality().hash(_capacity),
      const DeepCollectionEquality().hash(_activity),
      const DeepCollectionEquality().hash(_alerts));

  /// Create a copy of SubscriptionDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionDetailModelImplCopyWith<_$SubscriptionDetailModelImpl>
      get copyWith => __$$SubscriptionDetailModelImplCopyWithImpl<
          _$SubscriptionDetailModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionDetailModelImplToJson(
      this,
    );
  }
}

abstract class _SubscriptionDetailModel implements SubscriptionDetailModel {
  const factory _SubscriptionDetailModel(
          {required final SubscriptionModel overview,
          required final SubscriptionInstitutionInfoModel institution,
          required final List<SubscriptionScopeModel> scope,
          required final List<SubscriptionUsageMetricModel> usageMetrics,
          required final List<UsagePointModel> analytics,
          required final List<SubscriptionCapacityModel> capacity,
          required final List<SubscriptionActivityModel> activity,
          required final List<SubscriptionAlertModel> alerts}) =
      _$SubscriptionDetailModelImpl;

  factory _SubscriptionDetailModel.fromJson(Map<String, dynamic> json) =
      _$SubscriptionDetailModelImpl.fromJson;

  @override
  SubscriptionModel get overview;
  @override
  SubscriptionInstitutionInfoModel get institution;
  @override
  List<SubscriptionScopeModel> get scope;
  @override
  List<SubscriptionUsageMetricModel> get usageMetrics;
  @override
  List<UsagePointModel> get analytics;
  @override
  List<SubscriptionCapacityModel> get capacity;
  @override
  List<SubscriptionActivityModel> get activity;
  @override
  List<SubscriptionAlertModel> get alerts;

  /// Create a copy of SubscriptionDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionDetailModelImplCopyWith<_$SubscriptionDetailModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

SubscriptionInstitutionInfoModel _$SubscriptionInstitutionInfoModelFromJson(
    Map<String, dynamic> json) {
  return _SubscriptionInstitutionInfoModel.fromJson(json);
}

/// @nodoc
mixin _$SubscriptionInstitutionInfoModel {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get code => throw _privateConstructorUsedError;
  String get region => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;

  /// Serializes this SubscriptionInstitutionInfoModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionInstitutionInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionInstitutionInfoModelCopyWith<SubscriptionInstitutionInfoModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionInstitutionInfoModelCopyWith<$Res> {
  factory $SubscriptionInstitutionInfoModelCopyWith(
          SubscriptionInstitutionInfoModel value,
          $Res Function(SubscriptionInstitutionInfoModel) then) =
      _$SubscriptionInstitutionInfoModelCopyWithImpl<$Res,
          SubscriptionInstitutionInfoModel>;
  @useResult
  $Res call(
      {String id, String name, String code, String region, String status});
}

/// @nodoc
class _$SubscriptionInstitutionInfoModelCopyWithImpl<$Res,
        $Val extends SubscriptionInstitutionInfoModel>
    implements $SubscriptionInstitutionInfoModelCopyWith<$Res> {
  _$SubscriptionInstitutionInfoModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionInstitutionInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? code = null,
    Object? region = null,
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
      region: null == region
          ? _value.region
          : region // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SubscriptionInstitutionInfoModelImplCopyWith<$Res>
    implements $SubscriptionInstitutionInfoModelCopyWith<$Res> {
  factory _$$SubscriptionInstitutionInfoModelImplCopyWith(
          _$SubscriptionInstitutionInfoModelImpl value,
          $Res Function(_$SubscriptionInstitutionInfoModelImpl) then) =
      __$$SubscriptionInstitutionInfoModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id, String name, String code, String region, String status});
}

/// @nodoc
class __$$SubscriptionInstitutionInfoModelImplCopyWithImpl<$Res>
    extends _$SubscriptionInstitutionInfoModelCopyWithImpl<$Res,
        _$SubscriptionInstitutionInfoModelImpl>
    implements _$$SubscriptionInstitutionInfoModelImplCopyWith<$Res> {
  __$$SubscriptionInstitutionInfoModelImplCopyWithImpl(
      _$SubscriptionInstitutionInfoModelImpl _value,
      $Res Function(_$SubscriptionInstitutionInfoModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of SubscriptionInstitutionInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? code = null,
    Object? region = null,
    Object? status = null,
  }) {
    return _then(_$SubscriptionInstitutionInfoModelImpl(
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
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SubscriptionInstitutionInfoModelImpl
    implements _SubscriptionInstitutionInfoModel {
  const _$SubscriptionInstitutionInfoModelImpl(
      {required this.id,
      required this.name,
      required this.code,
      required this.region,
      required this.status});

  factory _$SubscriptionInstitutionInfoModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$SubscriptionInstitutionInfoModelImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String code;
  @override
  final String region;
  @override
  final String status;

  @override
  String toString() {
    return 'SubscriptionInstitutionInfoModel(id: $id, name: $name, code: $code, region: $region, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionInstitutionInfoModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.region, region) || other.region == region) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, code, region, status);

  /// Create a copy of SubscriptionInstitutionInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionInstitutionInfoModelImplCopyWith<
          _$SubscriptionInstitutionInfoModelImpl>
      get copyWith => __$$SubscriptionInstitutionInfoModelImplCopyWithImpl<
          _$SubscriptionInstitutionInfoModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionInstitutionInfoModelImplToJson(
      this,
    );
  }
}

abstract class _SubscriptionInstitutionInfoModel
    implements SubscriptionInstitutionInfoModel {
  const factory _SubscriptionInstitutionInfoModel(
      {required final String id,
      required final String name,
      required final String code,
      required final String region,
      required final String status}) = _$SubscriptionInstitutionInfoModelImpl;

  factory _SubscriptionInstitutionInfoModel.fromJson(
          Map<String, dynamic> json) =
      _$SubscriptionInstitutionInfoModelImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get code;
  @override
  String get region;
  @override
  String get status;

  /// Create a copy of SubscriptionInstitutionInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionInstitutionInfoModelImplCopyWith<
          _$SubscriptionInstitutionInfoModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

SubscriptionScopeModel _$SubscriptionScopeModelFromJson(
    Map<String, dynamic> json) {
  return _SubscriptionScopeModel.fromJson(json);
}

/// @nodoc
mixin _$SubscriptionScopeModel {
  String get label => throw _privateConstructorUsedError;
  String get value => throw _privateConstructorUsedError;

  /// Serializes this SubscriptionScopeModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionScopeModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionScopeModelCopyWith<SubscriptionScopeModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionScopeModelCopyWith<$Res> {
  factory $SubscriptionScopeModelCopyWith(SubscriptionScopeModel value,
          $Res Function(SubscriptionScopeModel) then) =
      _$SubscriptionScopeModelCopyWithImpl<$Res, SubscriptionScopeModel>;
  @useResult
  $Res call({String label, String value});
}

/// @nodoc
class _$SubscriptionScopeModelCopyWithImpl<$Res,
        $Val extends SubscriptionScopeModel>
    implements $SubscriptionScopeModelCopyWith<$Res> {
  _$SubscriptionScopeModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionScopeModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? label = null,
    Object? value = null,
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
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SubscriptionScopeModelImplCopyWith<$Res>
    implements $SubscriptionScopeModelCopyWith<$Res> {
  factory _$$SubscriptionScopeModelImplCopyWith(
          _$SubscriptionScopeModelImpl value,
          $Res Function(_$SubscriptionScopeModelImpl) then) =
      __$$SubscriptionScopeModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String label, String value});
}

/// @nodoc
class __$$SubscriptionScopeModelImplCopyWithImpl<$Res>
    extends _$SubscriptionScopeModelCopyWithImpl<$Res,
        _$SubscriptionScopeModelImpl>
    implements _$$SubscriptionScopeModelImplCopyWith<$Res> {
  __$$SubscriptionScopeModelImplCopyWithImpl(
      _$SubscriptionScopeModelImpl _value,
      $Res Function(_$SubscriptionScopeModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of SubscriptionScopeModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? label = null,
    Object? value = null,
  }) {
    return _then(_$SubscriptionScopeModelImpl(
      label: null == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String,
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SubscriptionScopeModelImpl implements _SubscriptionScopeModel {
  const _$SubscriptionScopeModelImpl(
      {required this.label, required this.value});

  factory _$SubscriptionScopeModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubscriptionScopeModelImplFromJson(json);

  @override
  final String label;
  @override
  final String value;

  @override
  String toString() {
    return 'SubscriptionScopeModel(label: $label, value: $value)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionScopeModelImpl &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.value, value) || other.value == value));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, label, value);

  /// Create a copy of SubscriptionScopeModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionScopeModelImplCopyWith<_$SubscriptionScopeModelImpl>
      get copyWith => __$$SubscriptionScopeModelImplCopyWithImpl<
          _$SubscriptionScopeModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionScopeModelImplToJson(
      this,
    );
  }
}

abstract class _SubscriptionScopeModel implements SubscriptionScopeModel {
  const factory _SubscriptionScopeModel(
      {required final String label,
      required final String value}) = _$SubscriptionScopeModelImpl;

  factory _SubscriptionScopeModel.fromJson(Map<String, dynamic> json) =
      _$SubscriptionScopeModelImpl.fromJson;

  @override
  String get label;
  @override
  String get value;

  /// Create a copy of SubscriptionScopeModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionScopeModelImplCopyWith<_$SubscriptionScopeModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

SubscriptionUsageMetricModel _$SubscriptionUsageMetricModelFromJson(
    Map<String, dynamic> json) {
  return _SubscriptionUsageMetricModel.fromJson(json);
}

/// @nodoc
mixin _$SubscriptionUsageMetricModel {
  String get label => throw _privateConstructorUsedError;
  String get value => throw _privateConstructorUsedError;
  double get trend => throw _privateConstructorUsedError;

  /// Serializes this SubscriptionUsageMetricModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionUsageMetricModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionUsageMetricModelCopyWith<SubscriptionUsageMetricModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionUsageMetricModelCopyWith<$Res> {
  factory $SubscriptionUsageMetricModelCopyWith(
          SubscriptionUsageMetricModel value,
          $Res Function(SubscriptionUsageMetricModel) then) =
      _$SubscriptionUsageMetricModelCopyWithImpl<$Res,
          SubscriptionUsageMetricModel>;
  @useResult
  $Res call({String label, String value, double trend});
}

/// @nodoc
class _$SubscriptionUsageMetricModelCopyWithImpl<$Res,
        $Val extends SubscriptionUsageMetricModel>
    implements $SubscriptionUsageMetricModelCopyWith<$Res> {
  _$SubscriptionUsageMetricModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionUsageMetricModel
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
abstract class _$$SubscriptionUsageMetricModelImplCopyWith<$Res>
    implements $SubscriptionUsageMetricModelCopyWith<$Res> {
  factory _$$SubscriptionUsageMetricModelImplCopyWith(
          _$SubscriptionUsageMetricModelImpl value,
          $Res Function(_$SubscriptionUsageMetricModelImpl) then) =
      __$$SubscriptionUsageMetricModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String label, String value, double trend});
}

/// @nodoc
class __$$SubscriptionUsageMetricModelImplCopyWithImpl<$Res>
    extends _$SubscriptionUsageMetricModelCopyWithImpl<$Res,
        _$SubscriptionUsageMetricModelImpl>
    implements _$$SubscriptionUsageMetricModelImplCopyWith<$Res> {
  __$$SubscriptionUsageMetricModelImplCopyWithImpl(
      _$SubscriptionUsageMetricModelImpl _value,
      $Res Function(_$SubscriptionUsageMetricModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of SubscriptionUsageMetricModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? label = null,
    Object? value = null,
    Object? trend = null,
  }) {
    return _then(_$SubscriptionUsageMetricModelImpl(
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
class _$SubscriptionUsageMetricModelImpl
    implements _SubscriptionUsageMetricModel {
  const _$SubscriptionUsageMetricModelImpl(
      {required this.label, required this.value, required this.trend});

  factory _$SubscriptionUsageMetricModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$SubscriptionUsageMetricModelImplFromJson(json);

  @override
  final String label;
  @override
  final String value;
  @override
  final double trend;

  @override
  String toString() {
    return 'SubscriptionUsageMetricModel(label: $label, value: $value, trend: $trend)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionUsageMetricModelImpl &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.trend, trend) || other.trend == trend));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, label, value, trend);

  /// Create a copy of SubscriptionUsageMetricModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionUsageMetricModelImplCopyWith<
          _$SubscriptionUsageMetricModelImpl>
      get copyWith => __$$SubscriptionUsageMetricModelImplCopyWithImpl<
          _$SubscriptionUsageMetricModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionUsageMetricModelImplToJson(
      this,
    );
  }
}

abstract class _SubscriptionUsageMetricModel
    implements SubscriptionUsageMetricModel {
  const factory _SubscriptionUsageMetricModel(
      {required final String label,
      required final String value,
      required final double trend}) = _$SubscriptionUsageMetricModelImpl;

  factory _SubscriptionUsageMetricModel.fromJson(Map<String, dynamic> json) =
      _$SubscriptionUsageMetricModelImpl.fromJson;

  @override
  String get label;
  @override
  String get value;
  @override
  double get trend;

  /// Create a copy of SubscriptionUsageMetricModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionUsageMetricModelImplCopyWith<
          _$SubscriptionUsageMetricModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

SubscriptionCapacityModel _$SubscriptionCapacityModelFromJson(
    Map<String, dynamic> json) {
  return _SubscriptionCapacityModel.fromJson(json);
}

/// @nodoc
mixin _$SubscriptionCapacityModel {
  String get label => throw _privateConstructorUsedError;
  int get used => throw _privateConstructorUsedError;
  int get total => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;

  /// Serializes this SubscriptionCapacityModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionCapacityModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionCapacityModelCopyWith<SubscriptionCapacityModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionCapacityModelCopyWith<$Res> {
  factory $SubscriptionCapacityModelCopyWith(SubscriptionCapacityModel value,
          $Res Function(SubscriptionCapacityModel) then) =
      _$SubscriptionCapacityModelCopyWithImpl<$Res, SubscriptionCapacityModel>;
  @useResult
  $Res call({String label, int used, int total, String status});
}

/// @nodoc
class _$SubscriptionCapacityModelCopyWithImpl<$Res,
        $Val extends SubscriptionCapacityModel>
    implements $SubscriptionCapacityModelCopyWith<$Res> {
  _$SubscriptionCapacityModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionCapacityModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? label = null,
    Object? used = null,
    Object? total = null,
    Object? status = null,
  }) {
    return _then(_value.copyWith(
      label: null == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String,
      used: null == used
          ? _value.used
          : used // ignore: cast_nullable_to_non_nullable
              as int,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SubscriptionCapacityModelImplCopyWith<$Res>
    implements $SubscriptionCapacityModelCopyWith<$Res> {
  factory _$$SubscriptionCapacityModelImplCopyWith(
          _$SubscriptionCapacityModelImpl value,
          $Res Function(_$SubscriptionCapacityModelImpl) then) =
      __$$SubscriptionCapacityModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String label, int used, int total, String status});
}

/// @nodoc
class __$$SubscriptionCapacityModelImplCopyWithImpl<$Res>
    extends _$SubscriptionCapacityModelCopyWithImpl<$Res,
        _$SubscriptionCapacityModelImpl>
    implements _$$SubscriptionCapacityModelImplCopyWith<$Res> {
  __$$SubscriptionCapacityModelImplCopyWithImpl(
      _$SubscriptionCapacityModelImpl _value,
      $Res Function(_$SubscriptionCapacityModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of SubscriptionCapacityModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? label = null,
    Object? used = null,
    Object? total = null,
    Object? status = null,
  }) {
    return _then(_$SubscriptionCapacityModelImpl(
      label: null == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String,
      used: null == used
          ? _value.used
          : used // ignore: cast_nullable_to_non_nullable
              as int,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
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
class _$SubscriptionCapacityModelImpl implements _SubscriptionCapacityModel {
  const _$SubscriptionCapacityModelImpl(
      {required this.label,
      required this.used,
      required this.total,
      required this.status});

  factory _$SubscriptionCapacityModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubscriptionCapacityModelImplFromJson(json);

  @override
  final String label;
  @override
  final int used;
  @override
  final int total;
  @override
  final String status;

  @override
  String toString() {
    return 'SubscriptionCapacityModel(label: $label, used: $used, total: $total, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionCapacityModelImpl &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.used, used) || other.used == used) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, label, used, total, status);

  /// Create a copy of SubscriptionCapacityModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionCapacityModelImplCopyWith<_$SubscriptionCapacityModelImpl>
      get copyWith => __$$SubscriptionCapacityModelImplCopyWithImpl<
          _$SubscriptionCapacityModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionCapacityModelImplToJson(
      this,
    );
  }
}

abstract class _SubscriptionCapacityModel implements SubscriptionCapacityModel {
  const factory _SubscriptionCapacityModel(
      {required final String label,
      required final int used,
      required final int total,
      required final String status}) = _$SubscriptionCapacityModelImpl;

  factory _SubscriptionCapacityModel.fromJson(Map<String, dynamic> json) =
      _$SubscriptionCapacityModelImpl.fromJson;

  @override
  String get label;
  @override
  int get used;
  @override
  int get total;
  @override
  String get status;

  /// Create a copy of SubscriptionCapacityModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionCapacityModelImplCopyWith<_$SubscriptionCapacityModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

SubscriptionActivityModel _$SubscriptionActivityModelFromJson(
    Map<String, dynamic> json) {
  return _SubscriptionActivityModel.fromJson(json);
}

/// @nodoc
mixin _$SubscriptionActivityModel {
  String get title => throw _privateConstructorUsedError;
  String get actor => throw _privateConstructorUsedError;
  String get timestamp => throw _privateConstructorUsedError;

  /// Serializes this SubscriptionActivityModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionActivityModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionActivityModelCopyWith<SubscriptionActivityModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionActivityModelCopyWith<$Res> {
  factory $SubscriptionActivityModelCopyWith(SubscriptionActivityModel value,
          $Res Function(SubscriptionActivityModel) then) =
      _$SubscriptionActivityModelCopyWithImpl<$Res, SubscriptionActivityModel>;
  @useResult
  $Res call({String title, String actor, String timestamp});
}

/// @nodoc
class _$SubscriptionActivityModelCopyWithImpl<$Res,
        $Val extends SubscriptionActivityModel>
    implements $SubscriptionActivityModelCopyWith<$Res> {
  _$SubscriptionActivityModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionActivityModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? actor = null,
    Object? timestamp = null,
  }) {
    return _then(_value.copyWith(
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      actor: null == actor
          ? _value.actor
          : actor // ignore: cast_nullable_to_non_nullable
              as String,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SubscriptionActivityModelImplCopyWith<$Res>
    implements $SubscriptionActivityModelCopyWith<$Res> {
  factory _$$SubscriptionActivityModelImplCopyWith(
          _$SubscriptionActivityModelImpl value,
          $Res Function(_$SubscriptionActivityModelImpl) then) =
      __$$SubscriptionActivityModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String title, String actor, String timestamp});
}

/// @nodoc
class __$$SubscriptionActivityModelImplCopyWithImpl<$Res>
    extends _$SubscriptionActivityModelCopyWithImpl<$Res,
        _$SubscriptionActivityModelImpl>
    implements _$$SubscriptionActivityModelImplCopyWith<$Res> {
  __$$SubscriptionActivityModelImplCopyWithImpl(
      _$SubscriptionActivityModelImpl _value,
      $Res Function(_$SubscriptionActivityModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of SubscriptionActivityModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? actor = null,
    Object? timestamp = null,
  }) {
    return _then(_$SubscriptionActivityModelImpl(
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      actor: null == actor
          ? _value.actor
          : actor // ignore: cast_nullable_to_non_nullable
              as String,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SubscriptionActivityModelImpl implements _SubscriptionActivityModel {
  const _$SubscriptionActivityModelImpl(
      {required this.title, required this.actor, required this.timestamp});

  factory _$SubscriptionActivityModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubscriptionActivityModelImplFromJson(json);

  @override
  final String title;
  @override
  final String actor;
  @override
  final String timestamp;

  @override
  String toString() {
    return 'SubscriptionActivityModel(title: $title, actor: $actor, timestamp: $timestamp)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionActivityModelImpl &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.actor, actor) || other.actor == actor) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, title, actor, timestamp);

  /// Create a copy of SubscriptionActivityModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionActivityModelImplCopyWith<_$SubscriptionActivityModelImpl>
      get copyWith => __$$SubscriptionActivityModelImplCopyWithImpl<
          _$SubscriptionActivityModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionActivityModelImplToJson(
      this,
    );
  }
}

abstract class _SubscriptionActivityModel implements SubscriptionActivityModel {
  const factory _SubscriptionActivityModel(
      {required final String title,
      required final String actor,
      required final String timestamp}) = _$SubscriptionActivityModelImpl;

  factory _SubscriptionActivityModel.fromJson(Map<String, dynamic> json) =
      _$SubscriptionActivityModelImpl.fromJson;

  @override
  String get title;
  @override
  String get actor;
  @override
  String get timestamp;

  /// Create a copy of SubscriptionActivityModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionActivityModelImplCopyWith<_$SubscriptionActivityModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

SubscriptionAlertModel _$SubscriptionAlertModelFromJson(
    Map<String, dynamic> json) {
  return _SubscriptionAlertModel.fromJson(json);
}

/// @nodoc
mixin _$SubscriptionAlertModel {
  String get title => throw _privateConstructorUsedError;
  String get severity => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;

  /// Serializes this SubscriptionAlertModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionAlertModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionAlertModelCopyWith<SubscriptionAlertModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionAlertModelCopyWith<$Res> {
  factory $SubscriptionAlertModelCopyWith(SubscriptionAlertModel value,
          $Res Function(SubscriptionAlertModel) then) =
      _$SubscriptionAlertModelCopyWithImpl<$Res, SubscriptionAlertModel>;
  @useResult
  $Res call({String title, String severity, String status});
}

/// @nodoc
class _$SubscriptionAlertModelCopyWithImpl<$Res,
        $Val extends SubscriptionAlertModel>
    implements $SubscriptionAlertModelCopyWith<$Res> {
  _$SubscriptionAlertModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionAlertModel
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
abstract class _$$SubscriptionAlertModelImplCopyWith<$Res>
    implements $SubscriptionAlertModelCopyWith<$Res> {
  factory _$$SubscriptionAlertModelImplCopyWith(
          _$SubscriptionAlertModelImpl value,
          $Res Function(_$SubscriptionAlertModelImpl) then) =
      __$$SubscriptionAlertModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String title, String severity, String status});
}

/// @nodoc
class __$$SubscriptionAlertModelImplCopyWithImpl<$Res>
    extends _$SubscriptionAlertModelCopyWithImpl<$Res,
        _$SubscriptionAlertModelImpl>
    implements _$$SubscriptionAlertModelImplCopyWith<$Res> {
  __$$SubscriptionAlertModelImplCopyWithImpl(
      _$SubscriptionAlertModelImpl _value,
      $Res Function(_$SubscriptionAlertModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of SubscriptionAlertModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? severity = null,
    Object? status = null,
  }) {
    return _then(_$SubscriptionAlertModelImpl(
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
class _$SubscriptionAlertModelImpl implements _SubscriptionAlertModel {
  const _$SubscriptionAlertModelImpl(
      {required this.title, required this.severity, required this.status});

  factory _$SubscriptionAlertModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubscriptionAlertModelImplFromJson(json);

  @override
  final String title;
  @override
  final String severity;
  @override
  final String status;

  @override
  String toString() {
    return 'SubscriptionAlertModel(title: $title, severity: $severity, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionAlertModelImpl &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.severity, severity) ||
                other.severity == severity) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, title, severity, status);

  /// Create a copy of SubscriptionAlertModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionAlertModelImplCopyWith<_$SubscriptionAlertModelImpl>
      get copyWith => __$$SubscriptionAlertModelImplCopyWithImpl<
          _$SubscriptionAlertModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionAlertModelImplToJson(
      this,
    );
  }
}

abstract class _SubscriptionAlertModel implements SubscriptionAlertModel {
  const factory _SubscriptionAlertModel(
      {required final String title,
      required final String severity,
      required final String status}) = _$SubscriptionAlertModelImpl;

  factory _SubscriptionAlertModel.fromJson(Map<String, dynamic> json) =
      _$SubscriptionAlertModelImpl.fromJson;

  @override
  String get title;
  @override
  String get severity;
  @override
  String get status;

  /// Create a copy of SubscriptionAlertModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionAlertModelImplCopyWith<_$SubscriptionAlertModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
