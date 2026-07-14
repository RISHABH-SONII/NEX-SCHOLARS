// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_metrics_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DashboardMetricsModel _$DashboardMetricsModelFromJson(
    Map<String, dynamic> json) {
  return _DashboardMetricsModel.fromJson(json);
}

/// @nodoc
mixin _$DashboardMetricsModel {
  List<KpiMetricModel> get kpis => throw _privateConstructorUsedError;
  List<ChartPointModel> get institutionGrowth =>
      throw _privateConstructorUsedError;
  List<ChartPointModel> get usageTrend => throw _privateConstructorUsedError;
  List<SubscriptionMetricModel> get subscriptionMetrics =>
      throw _privateConstructorUsedError;
  List<CapacityInsightModel> get capacityInsights =>
      throw _privateConstructorUsedError;
  List<SystemHealthModel> get systemHealth =>
      throw _privateConstructorUsedError;
  List<ActivityItemModel> get activityFeed =>
      throw _privateConstructorUsedError;
  List<AlertSummaryModel> get alerts => throw _privateConstructorUsedError;

  /// Serializes this DashboardMetricsModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DashboardMetricsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DashboardMetricsModelCopyWith<DashboardMetricsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DashboardMetricsModelCopyWith<$Res> {
  factory $DashboardMetricsModelCopyWith(DashboardMetricsModel value,
          $Res Function(DashboardMetricsModel) then) =
      _$DashboardMetricsModelCopyWithImpl<$Res, DashboardMetricsModel>;
  @useResult
  $Res call(
      {List<KpiMetricModel> kpis,
      List<ChartPointModel> institutionGrowth,
      List<ChartPointModel> usageTrend,
      List<SubscriptionMetricModel> subscriptionMetrics,
      List<CapacityInsightModel> capacityInsights,
      List<SystemHealthModel> systemHealth,
      List<ActivityItemModel> activityFeed,
      List<AlertSummaryModel> alerts});
}

/// @nodoc
class _$DashboardMetricsModelCopyWithImpl<$Res,
        $Val extends DashboardMetricsModel>
    implements $DashboardMetricsModelCopyWith<$Res> {
  _$DashboardMetricsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DashboardMetricsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? kpis = null,
    Object? institutionGrowth = null,
    Object? usageTrend = null,
    Object? subscriptionMetrics = null,
    Object? capacityInsights = null,
    Object? systemHealth = null,
    Object? activityFeed = null,
    Object? alerts = null,
  }) {
    return _then(_value.copyWith(
      kpis: null == kpis
          ? _value.kpis
          : kpis // ignore: cast_nullable_to_non_nullable
              as List<KpiMetricModel>,
      institutionGrowth: null == institutionGrowth
          ? _value.institutionGrowth
          : institutionGrowth // ignore: cast_nullable_to_non_nullable
              as List<ChartPointModel>,
      usageTrend: null == usageTrend
          ? _value.usageTrend
          : usageTrend // ignore: cast_nullable_to_non_nullable
              as List<ChartPointModel>,
      subscriptionMetrics: null == subscriptionMetrics
          ? _value.subscriptionMetrics
          : subscriptionMetrics // ignore: cast_nullable_to_non_nullable
              as List<SubscriptionMetricModel>,
      capacityInsights: null == capacityInsights
          ? _value.capacityInsights
          : capacityInsights // ignore: cast_nullable_to_non_nullable
              as List<CapacityInsightModel>,
      systemHealth: null == systemHealth
          ? _value.systemHealth
          : systemHealth // ignore: cast_nullable_to_non_nullable
              as List<SystemHealthModel>,
      activityFeed: null == activityFeed
          ? _value.activityFeed
          : activityFeed // ignore: cast_nullable_to_non_nullable
              as List<ActivityItemModel>,
      alerts: null == alerts
          ? _value.alerts
          : alerts // ignore: cast_nullable_to_non_nullable
              as List<AlertSummaryModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DashboardMetricsModelImplCopyWith<$Res>
    implements $DashboardMetricsModelCopyWith<$Res> {
  factory _$$DashboardMetricsModelImplCopyWith(
          _$DashboardMetricsModelImpl value,
          $Res Function(_$DashboardMetricsModelImpl) then) =
      __$$DashboardMetricsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<KpiMetricModel> kpis,
      List<ChartPointModel> institutionGrowth,
      List<ChartPointModel> usageTrend,
      List<SubscriptionMetricModel> subscriptionMetrics,
      List<CapacityInsightModel> capacityInsights,
      List<SystemHealthModel> systemHealth,
      List<ActivityItemModel> activityFeed,
      List<AlertSummaryModel> alerts});
}

/// @nodoc
class __$$DashboardMetricsModelImplCopyWithImpl<$Res>
    extends _$DashboardMetricsModelCopyWithImpl<$Res,
        _$DashboardMetricsModelImpl>
    implements _$$DashboardMetricsModelImplCopyWith<$Res> {
  __$$DashboardMetricsModelImplCopyWithImpl(_$DashboardMetricsModelImpl _value,
      $Res Function(_$DashboardMetricsModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of DashboardMetricsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? kpis = null,
    Object? institutionGrowth = null,
    Object? usageTrend = null,
    Object? subscriptionMetrics = null,
    Object? capacityInsights = null,
    Object? systemHealth = null,
    Object? activityFeed = null,
    Object? alerts = null,
  }) {
    return _then(_$DashboardMetricsModelImpl(
      kpis: null == kpis
          ? _value._kpis
          : kpis // ignore: cast_nullable_to_non_nullable
              as List<KpiMetricModel>,
      institutionGrowth: null == institutionGrowth
          ? _value._institutionGrowth
          : institutionGrowth // ignore: cast_nullable_to_non_nullable
              as List<ChartPointModel>,
      usageTrend: null == usageTrend
          ? _value._usageTrend
          : usageTrend // ignore: cast_nullable_to_non_nullable
              as List<ChartPointModel>,
      subscriptionMetrics: null == subscriptionMetrics
          ? _value._subscriptionMetrics
          : subscriptionMetrics // ignore: cast_nullable_to_non_nullable
              as List<SubscriptionMetricModel>,
      capacityInsights: null == capacityInsights
          ? _value._capacityInsights
          : capacityInsights // ignore: cast_nullable_to_non_nullable
              as List<CapacityInsightModel>,
      systemHealth: null == systemHealth
          ? _value._systemHealth
          : systemHealth // ignore: cast_nullable_to_non_nullable
              as List<SystemHealthModel>,
      activityFeed: null == activityFeed
          ? _value._activityFeed
          : activityFeed // ignore: cast_nullable_to_non_nullable
              as List<ActivityItemModel>,
      alerts: null == alerts
          ? _value._alerts
          : alerts // ignore: cast_nullable_to_non_nullable
              as List<AlertSummaryModel>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DashboardMetricsModelImpl implements _DashboardMetricsModel {
  const _$DashboardMetricsModelImpl(
      {required final List<KpiMetricModel> kpis,
      required final List<ChartPointModel> institutionGrowth,
      required final List<ChartPointModel> usageTrend,
      required final List<SubscriptionMetricModel> subscriptionMetrics,
      required final List<CapacityInsightModel> capacityInsights,
      required final List<SystemHealthModel> systemHealth,
      required final List<ActivityItemModel> activityFeed,
      required final List<AlertSummaryModel> alerts})
      : _kpis = kpis,
        _institutionGrowth = institutionGrowth,
        _usageTrend = usageTrend,
        _subscriptionMetrics = subscriptionMetrics,
        _capacityInsights = capacityInsights,
        _systemHealth = systemHealth,
        _activityFeed = activityFeed,
        _alerts = alerts;

  factory _$DashboardMetricsModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$DashboardMetricsModelImplFromJson(json);

  final List<KpiMetricModel> _kpis;
  @override
  List<KpiMetricModel> get kpis {
    if (_kpis is EqualUnmodifiableListView) return _kpis;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_kpis);
  }

  final List<ChartPointModel> _institutionGrowth;
  @override
  List<ChartPointModel> get institutionGrowth {
    if (_institutionGrowth is EqualUnmodifiableListView)
      return _institutionGrowth;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_institutionGrowth);
  }

  final List<ChartPointModel> _usageTrend;
  @override
  List<ChartPointModel> get usageTrend {
    if (_usageTrend is EqualUnmodifiableListView) return _usageTrend;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_usageTrend);
  }

  final List<SubscriptionMetricModel> _subscriptionMetrics;
  @override
  List<SubscriptionMetricModel> get subscriptionMetrics {
    if (_subscriptionMetrics is EqualUnmodifiableListView)
      return _subscriptionMetrics;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_subscriptionMetrics);
  }

  final List<CapacityInsightModel> _capacityInsights;
  @override
  List<CapacityInsightModel> get capacityInsights {
    if (_capacityInsights is EqualUnmodifiableListView)
      return _capacityInsights;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_capacityInsights);
  }

  final List<SystemHealthModel> _systemHealth;
  @override
  List<SystemHealthModel> get systemHealth {
    if (_systemHealth is EqualUnmodifiableListView) return _systemHealth;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_systemHealth);
  }

  final List<ActivityItemModel> _activityFeed;
  @override
  List<ActivityItemModel> get activityFeed {
    if (_activityFeed is EqualUnmodifiableListView) return _activityFeed;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_activityFeed);
  }

  final List<AlertSummaryModel> _alerts;
  @override
  List<AlertSummaryModel> get alerts {
    if (_alerts is EqualUnmodifiableListView) return _alerts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_alerts);
  }

  @override
  String toString() {
    return 'DashboardMetricsModel(kpis: $kpis, institutionGrowth: $institutionGrowth, usageTrend: $usageTrend, subscriptionMetrics: $subscriptionMetrics, capacityInsights: $capacityInsights, systemHealth: $systemHealth, activityFeed: $activityFeed, alerts: $alerts)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DashboardMetricsModelImpl &&
            const DeepCollectionEquality().equals(other._kpis, _kpis) &&
            const DeepCollectionEquality()
                .equals(other._institutionGrowth, _institutionGrowth) &&
            const DeepCollectionEquality()
                .equals(other._usageTrend, _usageTrend) &&
            const DeepCollectionEquality()
                .equals(other._subscriptionMetrics, _subscriptionMetrics) &&
            const DeepCollectionEquality()
                .equals(other._capacityInsights, _capacityInsights) &&
            const DeepCollectionEquality()
                .equals(other._systemHealth, _systemHealth) &&
            const DeepCollectionEquality()
                .equals(other._activityFeed, _activityFeed) &&
            const DeepCollectionEquality().equals(other._alerts, _alerts));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_kpis),
      const DeepCollectionEquality().hash(_institutionGrowth),
      const DeepCollectionEquality().hash(_usageTrend),
      const DeepCollectionEquality().hash(_subscriptionMetrics),
      const DeepCollectionEquality().hash(_capacityInsights),
      const DeepCollectionEquality().hash(_systemHealth),
      const DeepCollectionEquality().hash(_activityFeed),
      const DeepCollectionEquality().hash(_alerts));

  /// Create a copy of DashboardMetricsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DashboardMetricsModelImplCopyWith<_$DashboardMetricsModelImpl>
      get copyWith => __$$DashboardMetricsModelImplCopyWithImpl<
          _$DashboardMetricsModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DashboardMetricsModelImplToJson(
      this,
    );
  }
}

abstract class _DashboardMetricsModel implements DashboardMetricsModel {
  const factory _DashboardMetricsModel(
          {required final List<KpiMetricModel> kpis,
          required final List<ChartPointModel> institutionGrowth,
          required final List<ChartPointModel> usageTrend,
          required final List<SubscriptionMetricModel> subscriptionMetrics,
          required final List<CapacityInsightModel> capacityInsights,
          required final List<SystemHealthModel> systemHealth,
          required final List<ActivityItemModel> activityFeed,
          required final List<AlertSummaryModel> alerts}) =
      _$DashboardMetricsModelImpl;

  factory _DashboardMetricsModel.fromJson(Map<String, dynamic> json) =
      _$DashboardMetricsModelImpl.fromJson;

  @override
  List<KpiMetricModel> get kpis;
  @override
  List<ChartPointModel> get institutionGrowth;
  @override
  List<ChartPointModel> get usageTrend;
  @override
  List<SubscriptionMetricModel> get subscriptionMetrics;
  @override
  List<CapacityInsightModel> get capacityInsights;
  @override
  List<SystemHealthModel> get systemHealth;
  @override
  List<ActivityItemModel> get activityFeed;
  @override
  List<AlertSummaryModel> get alerts;

  /// Create a copy of DashboardMetricsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DashboardMetricsModelImplCopyWith<_$DashboardMetricsModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

KpiMetricModel _$KpiMetricModelFromJson(Map<String, dynamic> json) {
  return _KpiMetricModel.fromJson(json);
}

/// @nodoc
mixin _$KpiMetricModel {
  String get label => throw _privateConstructorUsedError;
  String get value => throw _privateConstructorUsedError;
  double get trend => throw _privateConstructorUsedError;
  String get trendLabel => throw _privateConstructorUsedError;
  String get icon => throw _privateConstructorUsedError;

  /// Serializes this KpiMetricModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of KpiMetricModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $KpiMetricModelCopyWith<KpiMetricModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $KpiMetricModelCopyWith<$Res> {
  factory $KpiMetricModelCopyWith(
          KpiMetricModel value, $Res Function(KpiMetricModel) then) =
      _$KpiMetricModelCopyWithImpl<$Res, KpiMetricModel>;
  @useResult
  $Res call(
      {String label,
      String value,
      double trend,
      String trendLabel,
      String icon});
}

/// @nodoc
class _$KpiMetricModelCopyWithImpl<$Res, $Val extends KpiMetricModel>
    implements $KpiMetricModelCopyWith<$Res> {
  _$KpiMetricModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of KpiMetricModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? label = null,
    Object? value = null,
    Object? trend = null,
    Object? trendLabel = null,
    Object? icon = null,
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
      trendLabel: null == trendLabel
          ? _value.trendLabel
          : trendLabel // ignore: cast_nullable_to_non_nullable
              as String,
      icon: null == icon
          ? _value.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$KpiMetricModelImplCopyWith<$Res>
    implements $KpiMetricModelCopyWith<$Res> {
  factory _$$KpiMetricModelImplCopyWith(_$KpiMetricModelImpl value,
          $Res Function(_$KpiMetricModelImpl) then) =
      __$$KpiMetricModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String label,
      String value,
      double trend,
      String trendLabel,
      String icon});
}

/// @nodoc
class __$$KpiMetricModelImplCopyWithImpl<$Res>
    extends _$KpiMetricModelCopyWithImpl<$Res, _$KpiMetricModelImpl>
    implements _$$KpiMetricModelImplCopyWith<$Res> {
  __$$KpiMetricModelImplCopyWithImpl(
      _$KpiMetricModelImpl _value, $Res Function(_$KpiMetricModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of KpiMetricModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? label = null,
    Object? value = null,
    Object? trend = null,
    Object? trendLabel = null,
    Object? icon = null,
  }) {
    return _then(_$KpiMetricModelImpl(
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
      trendLabel: null == trendLabel
          ? _value.trendLabel
          : trendLabel // ignore: cast_nullable_to_non_nullable
              as String,
      icon: null == icon
          ? _value.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$KpiMetricModelImpl implements _KpiMetricModel {
  const _$KpiMetricModelImpl(
      {required this.label,
      required this.value,
      required this.trend,
      required this.trendLabel,
      required this.icon});

  factory _$KpiMetricModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$KpiMetricModelImplFromJson(json);

  @override
  final String label;
  @override
  final String value;
  @override
  final double trend;
  @override
  final String trendLabel;
  @override
  final String icon;

  @override
  String toString() {
    return 'KpiMetricModel(label: $label, value: $value, trend: $trend, trendLabel: $trendLabel, icon: $icon)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$KpiMetricModelImpl &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.trend, trend) || other.trend == trend) &&
            (identical(other.trendLabel, trendLabel) ||
                other.trendLabel == trendLabel) &&
            (identical(other.icon, icon) || other.icon == icon));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, label, value, trend, trendLabel, icon);

  /// Create a copy of KpiMetricModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$KpiMetricModelImplCopyWith<_$KpiMetricModelImpl> get copyWith =>
      __$$KpiMetricModelImplCopyWithImpl<_$KpiMetricModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$KpiMetricModelImplToJson(
      this,
    );
  }
}

abstract class _KpiMetricModel implements KpiMetricModel {
  const factory _KpiMetricModel(
      {required final String label,
      required final String value,
      required final double trend,
      required final String trendLabel,
      required final String icon}) = _$KpiMetricModelImpl;

  factory _KpiMetricModel.fromJson(Map<String, dynamic> json) =
      _$KpiMetricModelImpl.fromJson;

  @override
  String get label;
  @override
  String get value;
  @override
  double get trend;
  @override
  String get trendLabel;
  @override
  String get icon;

  /// Create a copy of KpiMetricModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$KpiMetricModelImplCopyWith<_$KpiMetricModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ChartPointModel _$ChartPointModelFromJson(Map<String, dynamic> json) {
  return _ChartPointModel.fromJson(json);
}

/// @nodoc
mixin _$ChartPointModel {
  String get label => throw _privateConstructorUsedError;
  double get value => throw _privateConstructorUsedError;

  /// Serializes this ChartPointModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ChartPointModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ChartPointModelCopyWith<ChartPointModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChartPointModelCopyWith<$Res> {
  factory $ChartPointModelCopyWith(
          ChartPointModel value, $Res Function(ChartPointModel) then) =
      _$ChartPointModelCopyWithImpl<$Res, ChartPointModel>;
  @useResult
  $Res call({String label, double value});
}

/// @nodoc
class _$ChartPointModelCopyWithImpl<$Res, $Val extends ChartPointModel>
    implements $ChartPointModelCopyWith<$Res> {
  _$ChartPointModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ChartPointModel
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
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ChartPointModelImplCopyWith<$Res>
    implements $ChartPointModelCopyWith<$Res> {
  factory _$$ChartPointModelImplCopyWith(_$ChartPointModelImpl value,
          $Res Function(_$ChartPointModelImpl) then) =
      __$$ChartPointModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String label, double value});
}

/// @nodoc
class __$$ChartPointModelImplCopyWithImpl<$Res>
    extends _$ChartPointModelCopyWithImpl<$Res, _$ChartPointModelImpl>
    implements _$$ChartPointModelImplCopyWith<$Res> {
  __$$ChartPointModelImplCopyWithImpl(
      _$ChartPointModelImpl _value, $Res Function(_$ChartPointModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of ChartPointModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? label = null,
    Object? value = null,
  }) {
    return _then(_$ChartPointModelImpl(
      label: null == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String,
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ChartPointModelImpl implements _ChartPointModel {
  const _$ChartPointModelImpl({required this.label, required this.value});

  factory _$ChartPointModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ChartPointModelImplFromJson(json);

  @override
  final String label;
  @override
  final double value;

  @override
  String toString() {
    return 'ChartPointModel(label: $label, value: $value)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChartPointModelImpl &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.value, value) || other.value == value));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, label, value);

  /// Create a copy of ChartPointModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ChartPointModelImplCopyWith<_$ChartPointModelImpl> get copyWith =>
      __$$ChartPointModelImplCopyWithImpl<_$ChartPointModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ChartPointModelImplToJson(
      this,
    );
  }
}

abstract class _ChartPointModel implements ChartPointModel {
  const factory _ChartPointModel(
      {required final String label,
      required final double value}) = _$ChartPointModelImpl;

  factory _ChartPointModel.fromJson(Map<String, dynamic> json) =
      _$ChartPointModelImpl.fromJson;

  @override
  String get label;
  @override
  double get value;

  /// Create a copy of ChartPointModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ChartPointModelImplCopyWith<_$ChartPointModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SubscriptionMetricModel _$SubscriptionMetricModelFromJson(
    Map<String, dynamic> json) {
  return _SubscriptionMetricModel.fromJson(json);
}

/// @nodoc
mixin _$SubscriptionMetricModel {
  String get plan => throw _privateConstructorUsedError;
  int get count => throw _privateConstructorUsedError;
  double get revenueShare => throw _privateConstructorUsedError;

  /// Serializes this SubscriptionMetricModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionMetricModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionMetricModelCopyWith<SubscriptionMetricModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionMetricModelCopyWith<$Res> {
  factory $SubscriptionMetricModelCopyWith(SubscriptionMetricModel value,
          $Res Function(SubscriptionMetricModel) then) =
      _$SubscriptionMetricModelCopyWithImpl<$Res, SubscriptionMetricModel>;
  @useResult
  $Res call({String plan, int count, double revenueShare});
}

/// @nodoc
class _$SubscriptionMetricModelCopyWithImpl<$Res,
        $Val extends SubscriptionMetricModel>
    implements $SubscriptionMetricModelCopyWith<$Res> {
  _$SubscriptionMetricModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionMetricModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? plan = null,
    Object? count = null,
    Object? revenueShare = null,
  }) {
    return _then(_value.copyWith(
      plan: null == plan
          ? _value.plan
          : plan // ignore: cast_nullable_to_non_nullable
              as String,
      count: null == count
          ? _value.count
          : count // ignore: cast_nullable_to_non_nullable
              as int,
      revenueShare: null == revenueShare
          ? _value.revenueShare
          : revenueShare // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SubscriptionMetricModelImplCopyWith<$Res>
    implements $SubscriptionMetricModelCopyWith<$Res> {
  factory _$$SubscriptionMetricModelImplCopyWith(
          _$SubscriptionMetricModelImpl value,
          $Res Function(_$SubscriptionMetricModelImpl) then) =
      __$$SubscriptionMetricModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String plan, int count, double revenueShare});
}

/// @nodoc
class __$$SubscriptionMetricModelImplCopyWithImpl<$Res>
    extends _$SubscriptionMetricModelCopyWithImpl<$Res,
        _$SubscriptionMetricModelImpl>
    implements _$$SubscriptionMetricModelImplCopyWith<$Res> {
  __$$SubscriptionMetricModelImplCopyWithImpl(
      _$SubscriptionMetricModelImpl _value,
      $Res Function(_$SubscriptionMetricModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of SubscriptionMetricModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? plan = null,
    Object? count = null,
    Object? revenueShare = null,
  }) {
    return _then(_$SubscriptionMetricModelImpl(
      plan: null == plan
          ? _value.plan
          : plan // ignore: cast_nullable_to_non_nullable
              as String,
      count: null == count
          ? _value.count
          : count // ignore: cast_nullable_to_non_nullable
              as int,
      revenueShare: null == revenueShare
          ? _value.revenueShare
          : revenueShare // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SubscriptionMetricModelImpl implements _SubscriptionMetricModel {
  const _$SubscriptionMetricModelImpl(
      {required this.plan, required this.count, required this.revenueShare});

  factory _$SubscriptionMetricModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubscriptionMetricModelImplFromJson(json);

  @override
  final String plan;
  @override
  final int count;
  @override
  final double revenueShare;

  @override
  String toString() {
    return 'SubscriptionMetricModel(plan: $plan, count: $count, revenueShare: $revenueShare)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionMetricModelImpl &&
            (identical(other.plan, plan) || other.plan == plan) &&
            (identical(other.count, count) || other.count == count) &&
            (identical(other.revenueShare, revenueShare) ||
                other.revenueShare == revenueShare));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, plan, count, revenueShare);

  /// Create a copy of SubscriptionMetricModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionMetricModelImplCopyWith<_$SubscriptionMetricModelImpl>
      get copyWith => __$$SubscriptionMetricModelImplCopyWithImpl<
          _$SubscriptionMetricModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionMetricModelImplToJson(
      this,
    );
  }
}

abstract class _SubscriptionMetricModel implements SubscriptionMetricModel {
  const factory _SubscriptionMetricModel(
      {required final String plan,
      required final int count,
      required final double revenueShare}) = _$SubscriptionMetricModelImpl;

  factory _SubscriptionMetricModel.fromJson(Map<String, dynamic> json) =
      _$SubscriptionMetricModelImpl.fromJson;

  @override
  String get plan;
  @override
  int get count;
  @override
  double get revenueShare;

  /// Create a copy of SubscriptionMetricModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionMetricModelImplCopyWith<_$SubscriptionMetricModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

CapacityInsightModel _$CapacityInsightModelFromJson(Map<String, dynamic> json) {
  return _CapacityInsightModel.fromJson(json);
}

/// @nodoc
mixin _$CapacityInsightModel {
  String get label => throw _privateConstructorUsedError;
  int get used => throw _privateConstructorUsedError;
  int get total => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;

  /// Serializes this CapacityInsightModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CapacityInsightModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CapacityInsightModelCopyWith<CapacityInsightModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CapacityInsightModelCopyWith<$Res> {
  factory $CapacityInsightModelCopyWith(CapacityInsightModel value,
          $Res Function(CapacityInsightModel) then) =
      _$CapacityInsightModelCopyWithImpl<$Res, CapacityInsightModel>;
  @useResult
  $Res call({String label, int used, int total, String status});
}

/// @nodoc
class _$CapacityInsightModelCopyWithImpl<$Res,
        $Val extends CapacityInsightModel>
    implements $CapacityInsightModelCopyWith<$Res> {
  _$CapacityInsightModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CapacityInsightModel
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
abstract class _$$CapacityInsightModelImplCopyWith<$Res>
    implements $CapacityInsightModelCopyWith<$Res> {
  factory _$$CapacityInsightModelImplCopyWith(_$CapacityInsightModelImpl value,
          $Res Function(_$CapacityInsightModelImpl) then) =
      __$$CapacityInsightModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String label, int used, int total, String status});
}

/// @nodoc
class __$$CapacityInsightModelImplCopyWithImpl<$Res>
    extends _$CapacityInsightModelCopyWithImpl<$Res, _$CapacityInsightModelImpl>
    implements _$$CapacityInsightModelImplCopyWith<$Res> {
  __$$CapacityInsightModelImplCopyWithImpl(_$CapacityInsightModelImpl _value,
      $Res Function(_$CapacityInsightModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of CapacityInsightModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? label = null,
    Object? used = null,
    Object? total = null,
    Object? status = null,
  }) {
    return _then(_$CapacityInsightModelImpl(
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
class _$CapacityInsightModelImpl implements _CapacityInsightModel {
  const _$CapacityInsightModelImpl(
      {required this.label,
      required this.used,
      required this.total,
      required this.status});

  factory _$CapacityInsightModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CapacityInsightModelImplFromJson(json);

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
    return 'CapacityInsightModel(label: $label, used: $used, total: $total, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CapacityInsightModelImpl &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.used, used) || other.used == used) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, label, used, total, status);

  /// Create a copy of CapacityInsightModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CapacityInsightModelImplCopyWith<_$CapacityInsightModelImpl>
      get copyWith =>
          __$$CapacityInsightModelImplCopyWithImpl<_$CapacityInsightModelImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CapacityInsightModelImplToJson(
      this,
    );
  }
}

abstract class _CapacityInsightModel implements CapacityInsightModel {
  const factory _CapacityInsightModel(
      {required final String label,
      required final int used,
      required final int total,
      required final String status}) = _$CapacityInsightModelImpl;

  factory _CapacityInsightModel.fromJson(Map<String, dynamic> json) =
      _$CapacityInsightModelImpl.fromJson;

  @override
  String get label;
  @override
  int get used;
  @override
  int get total;
  @override
  String get status;

  /// Create a copy of CapacityInsightModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CapacityInsightModelImplCopyWith<_$CapacityInsightModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

SystemHealthModel _$SystemHealthModelFromJson(Map<String, dynamic> json) {
  return _SystemHealthModel.fromJson(json);
}

/// @nodoc
mixin _$SystemHealthModel {
  String get service => throw _privateConstructorUsedError;
  double get uptime => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;

  /// Serializes this SystemHealthModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SystemHealthModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SystemHealthModelCopyWith<SystemHealthModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SystemHealthModelCopyWith<$Res> {
  factory $SystemHealthModelCopyWith(
          SystemHealthModel value, $Res Function(SystemHealthModel) then) =
      _$SystemHealthModelCopyWithImpl<$Res, SystemHealthModel>;
  @useResult
  $Res call({String service, double uptime, String status});
}

/// @nodoc
class _$SystemHealthModelCopyWithImpl<$Res, $Val extends SystemHealthModel>
    implements $SystemHealthModelCopyWith<$Res> {
  _$SystemHealthModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SystemHealthModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? service = null,
    Object? uptime = null,
    Object? status = null,
  }) {
    return _then(_value.copyWith(
      service: null == service
          ? _value.service
          : service // ignore: cast_nullable_to_non_nullable
              as String,
      uptime: null == uptime
          ? _value.uptime
          : uptime // ignore: cast_nullable_to_non_nullable
              as double,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SystemHealthModelImplCopyWith<$Res>
    implements $SystemHealthModelCopyWith<$Res> {
  factory _$$SystemHealthModelImplCopyWith(_$SystemHealthModelImpl value,
          $Res Function(_$SystemHealthModelImpl) then) =
      __$$SystemHealthModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String service, double uptime, String status});
}

/// @nodoc
class __$$SystemHealthModelImplCopyWithImpl<$Res>
    extends _$SystemHealthModelCopyWithImpl<$Res, _$SystemHealthModelImpl>
    implements _$$SystemHealthModelImplCopyWith<$Res> {
  __$$SystemHealthModelImplCopyWithImpl(_$SystemHealthModelImpl _value,
      $Res Function(_$SystemHealthModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of SystemHealthModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? service = null,
    Object? uptime = null,
    Object? status = null,
  }) {
    return _then(_$SystemHealthModelImpl(
      service: null == service
          ? _value.service
          : service // ignore: cast_nullable_to_non_nullable
              as String,
      uptime: null == uptime
          ? _value.uptime
          : uptime // ignore: cast_nullable_to_non_nullable
              as double,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SystemHealthModelImpl implements _SystemHealthModel {
  const _$SystemHealthModelImpl(
      {required this.service, required this.uptime, required this.status});

  factory _$SystemHealthModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SystemHealthModelImplFromJson(json);

  @override
  final String service;
  @override
  final double uptime;
  @override
  final String status;

  @override
  String toString() {
    return 'SystemHealthModel(service: $service, uptime: $uptime, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SystemHealthModelImpl &&
            (identical(other.service, service) || other.service == service) &&
            (identical(other.uptime, uptime) || other.uptime == uptime) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, service, uptime, status);

  /// Create a copy of SystemHealthModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SystemHealthModelImplCopyWith<_$SystemHealthModelImpl> get copyWith =>
      __$$SystemHealthModelImplCopyWithImpl<_$SystemHealthModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SystemHealthModelImplToJson(
      this,
    );
  }
}

abstract class _SystemHealthModel implements SystemHealthModel {
  const factory _SystemHealthModel(
      {required final String service,
      required final double uptime,
      required final String status}) = _$SystemHealthModelImpl;

  factory _SystemHealthModel.fromJson(Map<String, dynamic> json) =
      _$SystemHealthModelImpl.fromJson;

  @override
  String get service;
  @override
  double get uptime;
  @override
  String get status;

  /// Create a copy of SystemHealthModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SystemHealthModelImplCopyWith<_$SystemHealthModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ActivityItemModel _$ActivityItemModelFromJson(Map<String, dynamic> json) {
  return _ActivityItemModel.fromJson(json);
}

/// @nodoc
mixin _$ActivityItemModel {
  String get title => throw _privateConstructorUsedError;
  String get actor => throw _privateConstructorUsedError;
  String get timestamp => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;

  /// Serializes this ActivityItemModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ActivityItemModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ActivityItemModelCopyWith<ActivityItemModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ActivityItemModelCopyWith<$Res> {
  factory $ActivityItemModelCopyWith(
          ActivityItemModel value, $Res Function(ActivityItemModel) then) =
      _$ActivityItemModelCopyWithImpl<$Res, ActivityItemModel>;
  @useResult
  $Res call({String title, String actor, String timestamp, String type});
}

/// @nodoc
class _$ActivityItemModelCopyWithImpl<$Res, $Val extends ActivityItemModel>
    implements $ActivityItemModelCopyWith<$Res> {
  _$ActivityItemModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ActivityItemModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? actor = null,
    Object? timestamp = null,
    Object? type = null,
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
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ActivityItemModelImplCopyWith<$Res>
    implements $ActivityItemModelCopyWith<$Res> {
  factory _$$ActivityItemModelImplCopyWith(_$ActivityItemModelImpl value,
          $Res Function(_$ActivityItemModelImpl) then) =
      __$$ActivityItemModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String title, String actor, String timestamp, String type});
}

/// @nodoc
class __$$ActivityItemModelImplCopyWithImpl<$Res>
    extends _$ActivityItemModelCopyWithImpl<$Res, _$ActivityItemModelImpl>
    implements _$$ActivityItemModelImplCopyWith<$Res> {
  __$$ActivityItemModelImplCopyWithImpl(_$ActivityItemModelImpl _value,
      $Res Function(_$ActivityItemModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of ActivityItemModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? actor = null,
    Object? timestamp = null,
    Object? type = null,
  }) {
    return _then(_$ActivityItemModelImpl(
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
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ActivityItemModelImpl implements _ActivityItemModel {
  const _$ActivityItemModelImpl(
      {required this.title,
      required this.actor,
      required this.timestamp,
      required this.type});

  factory _$ActivityItemModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ActivityItemModelImplFromJson(json);

  @override
  final String title;
  @override
  final String actor;
  @override
  final String timestamp;
  @override
  final String type;

  @override
  String toString() {
    return 'ActivityItemModel(title: $title, actor: $actor, timestamp: $timestamp, type: $type)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ActivityItemModelImpl &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.actor, actor) || other.actor == actor) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.type, type) || other.type == type));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, title, actor, timestamp, type);

  /// Create a copy of ActivityItemModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ActivityItemModelImplCopyWith<_$ActivityItemModelImpl> get copyWith =>
      __$$ActivityItemModelImplCopyWithImpl<_$ActivityItemModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ActivityItemModelImplToJson(
      this,
    );
  }
}

abstract class _ActivityItemModel implements ActivityItemModel {
  const factory _ActivityItemModel(
      {required final String title,
      required final String actor,
      required final String timestamp,
      required final String type}) = _$ActivityItemModelImpl;

  factory _ActivityItemModel.fromJson(Map<String, dynamic> json) =
      _$ActivityItemModelImpl.fromJson;

  @override
  String get title;
  @override
  String get actor;
  @override
  String get timestamp;
  @override
  String get type;

  /// Create a copy of ActivityItemModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ActivityItemModelImplCopyWith<_$ActivityItemModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AlertSummaryModel _$AlertSummaryModelFromJson(Map<String, dynamic> json) {
  return _AlertSummaryModel.fromJson(json);
}

/// @nodoc
mixin _$AlertSummaryModel {
  String get title => throw _privateConstructorUsedError;
  String get severity => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String get timestamp => throw _privateConstructorUsedError;

  /// Serializes this AlertSummaryModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AlertSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AlertSummaryModelCopyWith<AlertSummaryModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AlertSummaryModelCopyWith<$Res> {
  factory $AlertSummaryModelCopyWith(
          AlertSummaryModel value, $Res Function(AlertSummaryModel) then) =
      _$AlertSummaryModelCopyWithImpl<$Res, AlertSummaryModel>;
  @useResult
  $Res call({String title, String severity, String status, String timestamp});
}

/// @nodoc
class _$AlertSummaryModelCopyWithImpl<$Res, $Val extends AlertSummaryModel>
    implements $AlertSummaryModelCopyWith<$Res> {
  _$AlertSummaryModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AlertSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? severity = null,
    Object? status = null,
    Object? timestamp = null,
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
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AlertSummaryModelImplCopyWith<$Res>
    implements $AlertSummaryModelCopyWith<$Res> {
  factory _$$AlertSummaryModelImplCopyWith(_$AlertSummaryModelImpl value,
          $Res Function(_$AlertSummaryModelImpl) then) =
      __$$AlertSummaryModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String title, String severity, String status, String timestamp});
}

/// @nodoc
class __$$AlertSummaryModelImplCopyWithImpl<$Res>
    extends _$AlertSummaryModelCopyWithImpl<$Res, _$AlertSummaryModelImpl>
    implements _$$AlertSummaryModelImplCopyWith<$Res> {
  __$$AlertSummaryModelImplCopyWithImpl(_$AlertSummaryModelImpl _value,
      $Res Function(_$AlertSummaryModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of AlertSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? severity = null,
    Object? status = null,
    Object? timestamp = null,
  }) {
    return _then(_$AlertSummaryModelImpl(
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
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AlertSummaryModelImpl implements _AlertSummaryModel {
  const _$AlertSummaryModelImpl(
      {required this.title,
      required this.severity,
      required this.status,
      required this.timestamp});

  factory _$AlertSummaryModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AlertSummaryModelImplFromJson(json);

  @override
  final String title;
  @override
  final String severity;
  @override
  final String status;
  @override
  final String timestamp;

  @override
  String toString() {
    return 'AlertSummaryModel(title: $title, severity: $severity, status: $status, timestamp: $timestamp)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AlertSummaryModelImpl &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.severity, severity) ||
                other.severity == severity) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, title, severity, status, timestamp);

  /// Create a copy of AlertSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AlertSummaryModelImplCopyWith<_$AlertSummaryModelImpl> get copyWith =>
      __$$AlertSummaryModelImplCopyWithImpl<_$AlertSummaryModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AlertSummaryModelImplToJson(
      this,
    );
  }
}

abstract class _AlertSummaryModel implements AlertSummaryModel {
  const factory _AlertSummaryModel(
      {required final String title,
      required final String severity,
      required final String status,
      required final String timestamp}) = _$AlertSummaryModelImpl;

  factory _AlertSummaryModel.fromJson(Map<String, dynamic> json) =
      _$AlertSummaryModelImpl.fromJson;

  @override
  String get title;
  @override
  String get severity;
  @override
  String get status;
  @override
  String get timestamp;

  /// Create a copy of AlertSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AlertSummaryModelImplCopyWith<_$AlertSummaryModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
