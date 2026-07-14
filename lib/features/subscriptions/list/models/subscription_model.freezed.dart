// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'subscription_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SubscriptionModel _$SubscriptionModelFromJson(Map<String, dynamic> json) {
  return _SubscriptionModel.fromJson(json);
}

/// @nodoc
mixin _$SubscriptionModel {
  String get id => throw _privateConstructorUsedError;
  String get institutionId => throw _privateConstructorUsedError;
  String get institution => throw _privateConstructorUsedError;
  String get scopeType => throw _privateConstructorUsedError;
  String get scopeEntityId => throw _privateConstructorUsedError;
  String get scopeName => throw _privateConstructorUsedError;
  String get examType => throw _privateConstructorUsedError;
  String get grade => throw _privateConstructorUsedError;
  String? get subject => throw _privateConstructorUsedError;
  int get studentLimit => throw _privateConstructorUsedError;
  int get weeklyTestLimit => throw _privateConstructorUsedError;
  int get monthlyTestLimit => throw _privateConstructorUsedError;
  int get yearlyTestLimit => throw _privateConstructorUsedError;
  int get currentStudentCount => throw _privateConstructorUsedError;
  int get currentWeekTestCount => throw _privateConstructorUsedError;
  int get currentMonthTestCount => throw _privateConstructorUsedError;
  int get currentYearTestCount => throw _privateConstructorUsedError;
  String get plan => throw _privateConstructorUsedError;
  String get startDate => throw _privateConstructorUsedError;
  String get expiryDate => throw _privateConstructorUsedError;
  int get usageUsed => throw _privateConstructorUsedError;
  int get usageTotal => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String get renewalStatus => throw _privateConstructorUsedError;
  double get mrr => throw _privateConstructorUsedError;
  List<UsagePointModel> get usageTrend => throw _privateConstructorUsedError;
  List<RenewalHistoryModel> get renewalHistory =>
      throw _privateConstructorUsedError;
  List<String> get alerts => throw _privateConstructorUsedError;

  /// Serializes this SubscriptionModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionModelCopyWith<SubscriptionModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionModelCopyWith<$Res> {
  factory $SubscriptionModelCopyWith(
          SubscriptionModel value, $Res Function(SubscriptionModel) then) =
      _$SubscriptionModelCopyWithImpl<$Res, SubscriptionModel>;
  @useResult
  $Res call(
      {String id,
      String institutionId,
      String institution,
      String scopeType,
      String scopeEntityId,
      String scopeName,
      String examType,
      String grade,
      String? subject,
      int studentLimit,
      int weeklyTestLimit,
      int monthlyTestLimit,
      int yearlyTestLimit,
      int currentStudentCount,
      int currentWeekTestCount,
      int currentMonthTestCount,
      int currentYearTestCount,
      String plan,
      String startDate,
      String expiryDate,
      int usageUsed,
      int usageTotal,
      String status,
      String renewalStatus,
      double mrr,
      List<UsagePointModel> usageTrend,
      List<RenewalHistoryModel> renewalHistory,
      List<String> alerts});
}

/// @nodoc
class _$SubscriptionModelCopyWithImpl<$Res, $Val extends SubscriptionModel>
    implements $SubscriptionModelCopyWith<$Res> {
  _$SubscriptionModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? institutionId = null,
    Object? institution = null,
    Object? scopeType = null,
    Object? scopeEntityId = null,
    Object? scopeName = null,
    Object? examType = null,
    Object? grade = null,
    Object? subject = freezed,
    Object? studentLimit = null,
    Object? weeklyTestLimit = null,
    Object? monthlyTestLimit = null,
    Object? yearlyTestLimit = null,
    Object? currentStudentCount = null,
    Object? currentWeekTestCount = null,
    Object? currentMonthTestCount = null,
    Object? currentYearTestCount = null,
    Object? plan = null,
    Object? startDate = null,
    Object? expiryDate = null,
    Object? usageUsed = null,
    Object? usageTotal = null,
    Object? status = null,
    Object? renewalStatus = null,
    Object? mrr = null,
    Object? usageTrend = null,
    Object? renewalHistory = null,
    Object? alerts = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      institutionId: null == institutionId
          ? _value.institutionId
          : institutionId // ignore: cast_nullable_to_non_nullable
              as String,
      institution: null == institution
          ? _value.institution
          : institution // ignore: cast_nullable_to_non_nullable
              as String,
      scopeType: null == scopeType
          ? _value.scopeType
          : scopeType // ignore: cast_nullable_to_non_nullable
              as String,
      scopeEntityId: null == scopeEntityId
          ? _value.scopeEntityId
          : scopeEntityId // ignore: cast_nullable_to_non_nullable
              as String,
      scopeName: null == scopeName
          ? _value.scopeName
          : scopeName // ignore: cast_nullable_to_non_nullable
              as String,
      examType: null == examType
          ? _value.examType
          : examType // ignore: cast_nullable_to_non_nullable
              as String,
      grade: null == grade
          ? _value.grade
          : grade // ignore: cast_nullable_to_non_nullable
              as String,
      subject: freezed == subject
          ? _value.subject
          : subject // ignore: cast_nullable_to_non_nullable
              as String?,
      studentLimit: null == studentLimit
          ? _value.studentLimit
          : studentLimit // ignore: cast_nullable_to_non_nullable
              as int,
      weeklyTestLimit: null == weeklyTestLimit
          ? _value.weeklyTestLimit
          : weeklyTestLimit // ignore: cast_nullable_to_non_nullable
              as int,
      monthlyTestLimit: null == monthlyTestLimit
          ? _value.monthlyTestLimit
          : monthlyTestLimit // ignore: cast_nullable_to_non_nullable
              as int,
      yearlyTestLimit: null == yearlyTestLimit
          ? _value.yearlyTestLimit
          : yearlyTestLimit // ignore: cast_nullable_to_non_nullable
              as int,
      currentStudentCount: null == currentStudentCount
          ? _value.currentStudentCount
          : currentStudentCount // ignore: cast_nullable_to_non_nullable
              as int,
      currentWeekTestCount: null == currentWeekTestCount
          ? _value.currentWeekTestCount
          : currentWeekTestCount // ignore: cast_nullable_to_non_nullable
              as int,
      currentMonthTestCount: null == currentMonthTestCount
          ? _value.currentMonthTestCount
          : currentMonthTestCount // ignore: cast_nullable_to_non_nullable
              as int,
      currentYearTestCount: null == currentYearTestCount
          ? _value.currentYearTestCount
          : currentYearTestCount // ignore: cast_nullable_to_non_nullable
              as int,
      plan: null == plan
          ? _value.plan
          : plan // ignore: cast_nullable_to_non_nullable
              as String,
      startDate: null == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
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
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      renewalStatus: null == renewalStatus
          ? _value.renewalStatus
          : renewalStatus // ignore: cast_nullable_to_non_nullable
              as String,
      mrr: null == mrr
          ? _value.mrr
          : mrr // ignore: cast_nullable_to_non_nullable
              as double,
      usageTrend: null == usageTrend
          ? _value.usageTrend
          : usageTrend // ignore: cast_nullable_to_non_nullable
              as List<UsagePointModel>,
      renewalHistory: null == renewalHistory
          ? _value.renewalHistory
          : renewalHistory // ignore: cast_nullable_to_non_nullable
              as List<RenewalHistoryModel>,
      alerts: null == alerts
          ? _value.alerts
          : alerts // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SubscriptionModelImplCopyWith<$Res>
    implements $SubscriptionModelCopyWith<$Res> {
  factory _$$SubscriptionModelImplCopyWith(_$SubscriptionModelImpl value,
          $Res Function(_$SubscriptionModelImpl) then) =
      __$$SubscriptionModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String institutionId,
      String institution,
      String scopeType,
      String scopeEntityId,
      String scopeName,
      String examType,
      String grade,
      String? subject,
      int studentLimit,
      int weeklyTestLimit,
      int monthlyTestLimit,
      int yearlyTestLimit,
      int currentStudentCount,
      int currentWeekTestCount,
      int currentMonthTestCount,
      int currentYearTestCount,
      String plan,
      String startDate,
      String expiryDate,
      int usageUsed,
      int usageTotal,
      String status,
      String renewalStatus,
      double mrr,
      List<UsagePointModel> usageTrend,
      List<RenewalHistoryModel> renewalHistory,
      List<String> alerts});
}

/// @nodoc
class __$$SubscriptionModelImplCopyWithImpl<$Res>
    extends _$SubscriptionModelCopyWithImpl<$Res, _$SubscriptionModelImpl>
    implements _$$SubscriptionModelImplCopyWith<$Res> {
  __$$SubscriptionModelImplCopyWithImpl(_$SubscriptionModelImpl _value,
      $Res Function(_$SubscriptionModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of SubscriptionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? institutionId = null,
    Object? institution = null,
    Object? scopeType = null,
    Object? scopeEntityId = null,
    Object? scopeName = null,
    Object? examType = null,
    Object? grade = null,
    Object? subject = freezed,
    Object? studentLimit = null,
    Object? weeklyTestLimit = null,
    Object? monthlyTestLimit = null,
    Object? yearlyTestLimit = null,
    Object? currentStudentCount = null,
    Object? currentWeekTestCount = null,
    Object? currentMonthTestCount = null,
    Object? currentYearTestCount = null,
    Object? plan = null,
    Object? startDate = null,
    Object? expiryDate = null,
    Object? usageUsed = null,
    Object? usageTotal = null,
    Object? status = null,
    Object? renewalStatus = null,
    Object? mrr = null,
    Object? usageTrend = null,
    Object? renewalHistory = null,
    Object? alerts = null,
  }) {
    return _then(_$SubscriptionModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      institutionId: null == institutionId
          ? _value.institutionId
          : institutionId // ignore: cast_nullable_to_non_nullable
              as String,
      institution: null == institution
          ? _value.institution
          : institution // ignore: cast_nullable_to_non_nullable
              as String,
      scopeType: null == scopeType
          ? _value.scopeType
          : scopeType // ignore: cast_nullable_to_non_nullable
              as String,
      scopeEntityId: null == scopeEntityId
          ? _value.scopeEntityId
          : scopeEntityId // ignore: cast_nullable_to_non_nullable
              as String,
      scopeName: null == scopeName
          ? _value.scopeName
          : scopeName // ignore: cast_nullable_to_non_nullable
              as String,
      examType: null == examType
          ? _value.examType
          : examType // ignore: cast_nullable_to_non_nullable
              as String,
      grade: null == grade
          ? _value.grade
          : grade // ignore: cast_nullable_to_non_nullable
              as String,
      subject: freezed == subject
          ? _value.subject
          : subject // ignore: cast_nullable_to_non_nullable
              as String?,
      studentLimit: null == studentLimit
          ? _value.studentLimit
          : studentLimit // ignore: cast_nullable_to_non_nullable
              as int,
      weeklyTestLimit: null == weeklyTestLimit
          ? _value.weeklyTestLimit
          : weeklyTestLimit // ignore: cast_nullable_to_non_nullable
              as int,
      monthlyTestLimit: null == monthlyTestLimit
          ? _value.monthlyTestLimit
          : monthlyTestLimit // ignore: cast_nullable_to_non_nullable
              as int,
      yearlyTestLimit: null == yearlyTestLimit
          ? _value.yearlyTestLimit
          : yearlyTestLimit // ignore: cast_nullable_to_non_nullable
              as int,
      currentStudentCount: null == currentStudentCount
          ? _value.currentStudentCount
          : currentStudentCount // ignore: cast_nullable_to_non_nullable
              as int,
      currentWeekTestCount: null == currentWeekTestCount
          ? _value.currentWeekTestCount
          : currentWeekTestCount // ignore: cast_nullable_to_non_nullable
              as int,
      currentMonthTestCount: null == currentMonthTestCount
          ? _value.currentMonthTestCount
          : currentMonthTestCount // ignore: cast_nullable_to_non_nullable
              as int,
      currentYearTestCount: null == currentYearTestCount
          ? _value.currentYearTestCount
          : currentYearTestCount // ignore: cast_nullable_to_non_nullable
              as int,
      plan: null == plan
          ? _value.plan
          : plan // ignore: cast_nullable_to_non_nullable
              as String,
      startDate: null == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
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
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      renewalStatus: null == renewalStatus
          ? _value.renewalStatus
          : renewalStatus // ignore: cast_nullable_to_non_nullable
              as String,
      mrr: null == mrr
          ? _value.mrr
          : mrr // ignore: cast_nullable_to_non_nullable
              as double,
      usageTrend: null == usageTrend
          ? _value._usageTrend
          : usageTrend // ignore: cast_nullable_to_non_nullable
              as List<UsagePointModel>,
      renewalHistory: null == renewalHistory
          ? _value._renewalHistory
          : renewalHistory // ignore: cast_nullable_to_non_nullable
              as List<RenewalHistoryModel>,
      alerts: null == alerts
          ? _value._alerts
          : alerts // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SubscriptionModelImpl implements _SubscriptionModel {
  const _$SubscriptionModelImpl(
      {required this.id,
      required this.institutionId,
      required this.institution,
      this.scopeType = 'Institution Group',
      this.scopeEntityId = '',
      this.scopeName = '',
      this.examType = 'JEE Main',
      this.grade = 'Grade 11',
      this.subject,
      this.studentLimit = 1,
      this.weeklyTestLimit = 0,
      this.monthlyTestLimit = 0,
      this.yearlyTestLimit = 0,
      this.currentStudentCount = 0,
      this.currentWeekTestCount = 0,
      this.currentMonthTestCount = 0,
      this.currentYearTestCount = 0,
      required this.plan,
      required this.startDate,
      required this.expiryDate,
      required this.usageUsed,
      required this.usageTotal,
      required this.status,
      required this.renewalStatus,
      required this.mrr,
      required final List<UsagePointModel> usageTrend,
      required final List<RenewalHistoryModel> renewalHistory,
      required final List<String> alerts})
      : _usageTrend = usageTrend,
        _renewalHistory = renewalHistory,
        _alerts = alerts;

  factory _$SubscriptionModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubscriptionModelImplFromJson(json);

  @override
  final String id;
  @override
  final String institutionId;
  @override
  final String institution;
  @override
  @JsonKey()
  final String scopeType;
  @override
  @JsonKey()
  final String scopeEntityId;
  @override
  @JsonKey()
  final String scopeName;
  @override
  @JsonKey()
  final String examType;
  @override
  @JsonKey()
  final String grade;
  @override
  final String? subject;
  @override
  @JsonKey()
  final int studentLimit;
  @override
  @JsonKey()
  final int weeklyTestLimit;
  @override
  @JsonKey()
  final int monthlyTestLimit;
  @override
  @JsonKey()
  final int yearlyTestLimit;
  @override
  @JsonKey()
  final int currentStudentCount;
  @override
  @JsonKey()
  final int currentWeekTestCount;
  @override
  @JsonKey()
  final int currentMonthTestCount;
  @override
  @JsonKey()
  final int currentYearTestCount;
  @override
  final String plan;
  @override
  final String startDate;
  @override
  final String expiryDate;
  @override
  final int usageUsed;
  @override
  final int usageTotal;
  @override
  final String status;
  @override
  final String renewalStatus;
  @override
  final double mrr;
  final List<UsagePointModel> _usageTrend;
  @override
  List<UsagePointModel> get usageTrend {
    if (_usageTrend is EqualUnmodifiableListView) return _usageTrend;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_usageTrend);
  }

  final List<RenewalHistoryModel> _renewalHistory;
  @override
  List<RenewalHistoryModel> get renewalHistory {
    if (_renewalHistory is EqualUnmodifiableListView) return _renewalHistory;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_renewalHistory);
  }

  final List<String> _alerts;
  @override
  List<String> get alerts {
    if (_alerts is EqualUnmodifiableListView) return _alerts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_alerts);
  }

  @override
  String toString() {
    return 'SubscriptionModel(id: $id, institutionId: $institutionId, institution: $institution, scopeType: $scopeType, scopeEntityId: $scopeEntityId, scopeName: $scopeName, examType: $examType, grade: $grade, subject: $subject, studentLimit: $studentLimit, weeklyTestLimit: $weeklyTestLimit, monthlyTestLimit: $monthlyTestLimit, yearlyTestLimit: $yearlyTestLimit, currentStudentCount: $currentStudentCount, currentWeekTestCount: $currentWeekTestCount, currentMonthTestCount: $currentMonthTestCount, currentYearTestCount: $currentYearTestCount, plan: $plan, startDate: $startDate, expiryDate: $expiryDate, usageUsed: $usageUsed, usageTotal: $usageTotal, status: $status, renewalStatus: $renewalStatus, mrr: $mrr, usageTrend: $usageTrend, renewalHistory: $renewalHistory, alerts: $alerts)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.institutionId, institutionId) ||
                other.institutionId == institutionId) &&
            (identical(other.institution, institution) ||
                other.institution == institution) &&
            (identical(other.scopeType, scopeType) ||
                other.scopeType == scopeType) &&
            (identical(other.scopeEntityId, scopeEntityId) ||
                other.scopeEntityId == scopeEntityId) &&
            (identical(other.scopeName, scopeName) ||
                other.scopeName == scopeName) &&
            (identical(other.examType, examType) ||
                other.examType == examType) &&
            (identical(other.grade, grade) || other.grade == grade) &&
            (identical(other.subject, subject) || other.subject == subject) &&
            (identical(other.studentLimit, studentLimit) ||
                other.studentLimit == studentLimit) &&
            (identical(other.weeklyTestLimit, weeklyTestLimit) ||
                other.weeklyTestLimit == weeklyTestLimit) &&
            (identical(other.monthlyTestLimit, monthlyTestLimit) ||
                other.monthlyTestLimit == monthlyTestLimit) &&
            (identical(other.yearlyTestLimit, yearlyTestLimit) ||
                other.yearlyTestLimit == yearlyTestLimit) &&
            (identical(other.currentStudentCount, currentStudentCount) ||
                other.currentStudentCount == currentStudentCount) &&
            (identical(other.currentWeekTestCount, currentWeekTestCount) ||
                other.currentWeekTestCount == currentWeekTestCount) &&
            (identical(other.currentMonthTestCount, currentMonthTestCount) ||
                other.currentMonthTestCount == currentMonthTestCount) &&
            (identical(other.currentYearTestCount, currentYearTestCount) ||
                other.currentYearTestCount == currentYearTestCount) &&
            (identical(other.plan, plan) || other.plan == plan) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.expiryDate, expiryDate) ||
                other.expiryDate == expiryDate) &&
            (identical(other.usageUsed, usageUsed) ||
                other.usageUsed == usageUsed) &&
            (identical(other.usageTotal, usageTotal) ||
                other.usageTotal == usageTotal) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.renewalStatus, renewalStatus) ||
                other.renewalStatus == renewalStatus) &&
            (identical(other.mrr, mrr) || other.mrr == mrr) &&
            const DeepCollectionEquality()
                .equals(other._usageTrend, _usageTrend) &&
            const DeepCollectionEquality()
                .equals(other._renewalHistory, _renewalHistory) &&
            const DeepCollectionEquality().equals(other._alerts, _alerts));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        institutionId,
        institution,
        scopeType,
        scopeEntityId,
        scopeName,
        examType,
        grade,
        subject,
        studentLimit,
        weeklyTestLimit,
        monthlyTestLimit,
        yearlyTestLimit,
        currentStudentCount,
        currentWeekTestCount,
        currentMonthTestCount,
        currentYearTestCount,
        plan,
        startDate,
        expiryDate,
        usageUsed,
        usageTotal,
        status,
        renewalStatus,
        mrr,
        const DeepCollectionEquality().hash(_usageTrend),
        const DeepCollectionEquality().hash(_renewalHistory),
        const DeepCollectionEquality().hash(_alerts)
      ]);

  /// Create a copy of SubscriptionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionModelImplCopyWith<_$SubscriptionModelImpl> get copyWith =>
      __$$SubscriptionModelImplCopyWithImpl<_$SubscriptionModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionModelImplToJson(
      this,
    );
  }
}

abstract class _SubscriptionModel implements SubscriptionModel {
  const factory _SubscriptionModel(
      {required final String id,
      required final String institutionId,
      required final String institution,
      final String scopeType,
      final String scopeEntityId,
      final String scopeName,
      final String examType,
      final String grade,
      final String? subject,
      final int studentLimit,
      final int weeklyTestLimit,
      final int monthlyTestLimit,
      final int yearlyTestLimit,
      final int currentStudentCount,
      final int currentWeekTestCount,
      final int currentMonthTestCount,
      final int currentYearTestCount,
      required final String plan,
      required final String startDate,
      required final String expiryDate,
      required final int usageUsed,
      required final int usageTotal,
      required final String status,
      required final String renewalStatus,
      required final double mrr,
      required final List<UsagePointModel> usageTrend,
      required final List<RenewalHistoryModel> renewalHistory,
      required final List<String> alerts}) = _$SubscriptionModelImpl;

  factory _SubscriptionModel.fromJson(Map<String, dynamic> json) =
      _$SubscriptionModelImpl.fromJson;

  @override
  String get id;
  @override
  String get institutionId;
  @override
  String get institution;
  @override
  String get scopeType;
  @override
  String get scopeEntityId;
  @override
  String get scopeName;
  @override
  String get examType;
  @override
  String get grade;
  @override
  String? get subject;
  @override
  int get studentLimit;
  @override
  int get weeklyTestLimit;
  @override
  int get monthlyTestLimit;
  @override
  int get yearlyTestLimit;
  @override
  int get currentStudentCount;
  @override
  int get currentWeekTestCount;
  @override
  int get currentMonthTestCount;
  @override
  int get currentYearTestCount;
  @override
  String get plan;
  @override
  String get startDate;
  @override
  String get expiryDate;
  @override
  int get usageUsed;
  @override
  int get usageTotal;
  @override
  String get status;
  @override
  String get renewalStatus;
  @override
  double get mrr;
  @override
  List<UsagePointModel> get usageTrend;
  @override
  List<RenewalHistoryModel> get renewalHistory;
  @override
  List<String> get alerts;

  /// Create a copy of SubscriptionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionModelImplCopyWith<_$SubscriptionModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UsagePointModel _$UsagePointModelFromJson(Map<String, dynamic> json) {
  return _UsagePointModel.fromJson(json);
}

/// @nodoc
mixin _$UsagePointModel {
  String get label => throw _privateConstructorUsedError;
  double get value => throw _privateConstructorUsedError;

  /// Serializes this UsagePointModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UsagePointModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UsagePointModelCopyWith<UsagePointModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UsagePointModelCopyWith<$Res> {
  factory $UsagePointModelCopyWith(
          UsagePointModel value, $Res Function(UsagePointModel) then) =
      _$UsagePointModelCopyWithImpl<$Res, UsagePointModel>;
  @useResult
  $Res call({String label, double value});
}

/// @nodoc
class _$UsagePointModelCopyWithImpl<$Res, $Val extends UsagePointModel>
    implements $UsagePointModelCopyWith<$Res> {
  _$UsagePointModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UsagePointModel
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
abstract class _$$UsagePointModelImplCopyWith<$Res>
    implements $UsagePointModelCopyWith<$Res> {
  factory _$$UsagePointModelImplCopyWith(_$UsagePointModelImpl value,
          $Res Function(_$UsagePointModelImpl) then) =
      __$$UsagePointModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String label, double value});
}

/// @nodoc
class __$$UsagePointModelImplCopyWithImpl<$Res>
    extends _$UsagePointModelCopyWithImpl<$Res, _$UsagePointModelImpl>
    implements _$$UsagePointModelImplCopyWith<$Res> {
  __$$UsagePointModelImplCopyWithImpl(
      _$UsagePointModelImpl _value, $Res Function(_$UsagePointModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of UsagePointModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? label = null,
    Object? value = null,
  }) {
    return _then(_$UsagePointModelImpl(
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
class _$UsagePointModelImpl implements _UsagePointModel {
  const _$UsagePointModelImpl({required this.label, required this.value});

  factory _$UsagePointModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$UsagePointModelImplFromJson(json);

  @override
  final String label;
  @override
  final double value;

  @override
  String toString() {
    return 'UsagePointModel(label: $label, value: $value)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UsagePointModelImpl &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.value, value) || other.value == value));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, label, value);

  /// Create a copy of UsagePointModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UsagePointModelImplCopyWith<_$UsagePointModelImpl> get copyWith =>
      __$$UsagePointModelImplCopyWithImpl<_$UsagePointModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UsagePointModelImplToJson(
      this,
    );
  }
}

abstract class _UsagePointModel implements UsagePointModel {
  const factory _UsagePointModel(
      {required final String label,
      required final double value}) = _$UsagePointModelImpl;

  factory _UsagePointModel.fromJson(Map<String, dynamic> json) =
      _$UsagePointModelImpl.fromJson;

  @override
  String get label;
  @override
  double get value;

  /// Create a copy of UsagePointModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UsagePointModelImplCopyWith<_$UsagePointModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RenewalHistoryModel _$RenewalHistoryModelFromJson(Map<String, dynamic> json) {
  return _RenewalHistoryModel.fromJson(json);
}

/// @nodoc
mixin _$RenewalHistoryModel {
  String get date => throw _privateConstructorUsedError;
  String get event => throw _privateConstructorUsedError;
  String get actor => throw _privateConstructorUsedError;

  /// Serializes this RenewalHistoryModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RenewalHistoryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RenewalHistoryModelCopyWith<RenewalHistoryModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RenewalHistoryModelCopyWith<$Res> {
  factory $RenewalHistoryModelCopyWith(
          RenewalHistoryModel value, $Res Function(RenewalHistoryModel) then) =
      _$RenewalHistoryModelCopyWithImpl<$Res, RenewalHistoryModel>;
  @useResult
  $Res call({String date, String event, String actor});
}

/// @nodoc
class _$RenewalHistoryModelCopyWithImpl<$Res, $Val extends RenewalHistoryModel>
    implements $RenewalHistoryModelCopyWith<$Res> {
  _$RenewalHistoryModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RenewalHistoryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? event = null,
    Object? actor = null,
  }) {
    return _then(_value.copyWith(
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
      event: null == event
          ? _value.event
          : event // ignore: cast_nullable_to_non_nullable
              as String,
      actor: null == actor
          ? _value.actor
          : actor // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RenewalHistoryModelImplCopyWith<$Res>
    implements $RenewalHistoryModelCopyWith<$Res> {
  factory _$$RenewalHistoryModelImplCopyWith(_$RenewalHistoryModelImpl value,
          $Res Function(_$RenewalHistoryModelImpl) then) =
      __$$RenewalHistoryModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String date, String event, String actor});
}

/// @nodoc
class __$$RenewalHistoryModelImplCopyWithImpl<$Res>
    extends _$RenewalHistoryModelCopyWithImpl<$Res, _$RenewalHistoryModelImpl>
    implements _$$RenewalHistoryModelImplCopyWith<$Res> {
  __$$RenewalHistoryModelImplCopyWithImpl(_$RenewalHistoryModelImpl _value,
      $Res Function(_$RenewalHistoryModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of RenewalHistoryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? event = null,
    Object? actor = null,
  }) {
    return _then(_$RenewalHistoryModelImpl(
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
      event: null == event
          ? _value.event
          : event // ignore: cast_nullable_to_non_nullable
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
class _$RenewalHistoryModelImpl implements _RenewalHistoryModel {
  const _$RenewalHistoryModelImpl(
      {required this.date, required this.event, required this.actor});

  factory _$RenewalHistoryModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$RenewalHistoryModelImplFromJson(json);

  @override
  final String date;
  @override
  final String event;
  @override
  final String actor;

  @override
  String toString() {
    return 'RenewalHistoryModel(date: $date, event: $event, actor: $actor)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RenewalHistoryModelImpl &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.event, event) || other.event == event) &&
            (identical(other.actor, actor) || other.actor == actor));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, date, event, actor);

  /// Create a copy of RenewalHistoryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RenewalHistoryModelImplCopyWith<_$RenewalHistoryModelImpl> get copyWith =>
      __$$RenewalHistoryModelImplCopyWithImpl<_$RenewalHistoryModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RenewalHistoryModelImplToJson(
      this,
    );
  }
}

abstract class _RenewalHistoryModel implements RenewalHistoryModel {
  const factory _RenewalHistoryModel(
      {required final String date,
      required final String event,
      required final String actor}) = _$RenewalHistoryModelImpl;

  factory _RenewalHistoryModel.fromJson(Map<String, dynamic> json) =
      _$RenewalHistoryModelImpl.fromJson;

  @override
  String get date;
  @override
  String get event;
  @override
  String get actor;

  /// Create a copy of RenewalHistoryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RenewalHistoryModelImplCopyWith<_$RenewalHistoryModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
