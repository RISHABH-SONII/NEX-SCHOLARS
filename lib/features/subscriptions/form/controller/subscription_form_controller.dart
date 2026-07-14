import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../list/models/subscription_model.dart';
import '../../list/repositories/subscription_repository.dart';
import '../state/subscription_form_state.dart';

final subscriptionFormControllerProvider =
    NotifierProvider.family<
      SubscriptionFormController,
      SubscriptionFormState,
      String?
    >(SubscriptionFormController.new);

class SubscriptionFormController extends FamilyNotifier<SubscriptionFormState, String?> {
  String? get subscriptionId => arg;

  static const scopeTypes = [
    'Institution Group',
    'College',
    'Institution Exam Group',
  ];
  static const examTypes = ['JEE Main', 'NEET', 'Foundation'];
  static const grades = [
    'Grade 8',
    'Grade 9',
    'Grade 10',
    'Grade 11',
    'Grade 12',
  ];
  static const statuses = ['ACTIVE', 'INACTIVE', 'EXPIRED', 'SUSPENDED'];

  static const scopeOptions = {
    'Institution Group': [
      ('inst_nvu', 'North Valley University'),
      ('inst_delta', 'Delta Academy of Sciences'),
      ('inst_veda', 'Veda Engineering Group'),
      ('inst_westbridge', 'Westbridge College Network'),
    ],
    'College': [
      ('college_nvu_eng', 'North Valley College of Engineering'),
      ('college_delta_science', 'Delta College of Applied Sciences'),
      ('college_aurora_main', 'Aurora Main Campus'),
    ],
    'Institution Exam Group': [
      ('exam_nvu_sem6', 'Engineering Semester VI'),
      ('exam_delta_bsc', 'B.Sc Core Assessment'),
      ('exam_veda_launch', 'Launch Readiness Mock'),
    ],
  };

  @override
  SubscriptionFormState build(String? arg) {
    final isEdit = subscriptionId != null && subscriptionId!.isNotEmpty;
    final state = SubscriptionFormState(
      loading: isEdit,
      editMode: isEdit,
      draft: _emptyDraft(),
    );
    if (isEdit) Future.microtask(_load);
    return state;
  }

  Future<void> _load() async {
    state = state.copyWith(loading: true, error: null);
    try {
      final subscription = await ref
          .read(subscriptionRepositoryProvider)
          .getSubscriptionById(subscriptionId!);
      state = state.copyWith(loading: false, draft: subscription);
    } on SubscriptionRepositoryException catch (error) {
      state = state.copyWith(loading: false, error: error.message);
    } catch (_) {
      state = state.copyWith(
        loading: false,
        error: 'Subscription could not be loaded.',
      );
    }
  }

  void update(SubscriptionModel draft) {
    state = state.copyWith(draft: draft, error: null, saved: false);
  }

  void changeScopeType(String scopeType) {
    final first = scopeOptions[scopeType]!.first;
    update(
      state.draft.copyWith(
        scopeType: scopeType,
        scopeEntityId: first.$1,
        scopeName: first.$2,
        institutionId: first.$1.startsWith('inst_') ? first.$1 : '',
        institution: first.$2,
      ),
    );
  }

  void changeScopeEntity(String entityId) {
    final match = scopeOptions[state.draft.scopeType]!.firstWhere(
      (item) => item.$1 == entityId,
    );
    update(
      state.draft.copyWith(
        scopeEntityId: match.$1,
        scopeName: match.$2,
        institutionId: state.draft.scopeType == 'Institution Group'
            ? match.$1
            : state.draft.institutionId,
        institution: match.$2,
      ),
    );
  }

  Future<bool> save() async {
    state = state.copyWith(saving: true, error: null, saved: false);
    try {
      final repository = ref.read(subscriptionRepositoryProvider);
      final saved = state.editMode
          ? await repository.updateSubscription(state.draft)
          : await repository.createSubscription(state.draft);
      state = state.copyWith(saving: false, saved: true, draft: saved);
      return true;
    } on SubscriptionRepositoryException catch (error) {
      state = state.copyWith(saving: false, error: error.message);
      return false;
    } catch (_) {
      state = state.copyWith(
        saving: false,
        error: 'Subscription could not be saved.',
      );
      return false;
    }
  }

  SubscriptionModel _emptyDraft() {
    final firstScope = scopeOptions['Institution Group']!.first;
    return SubscriptionModel(
      id: '',
      institutionId: firstScope.$1,
      institution: firstScope.$2,
      scopeEntityId: firstScope.$1,
      scopeName: firstScope.$2,
      plan: 'Custom',
      startDate: DateTime.now().toIso8601String().substring(0, 10),
      expiryDate: DateTime.now()
          .add(const Duration(days: 365))
          .toIso8601String()
          .substring(0, 10),
      usageUsed: 0,
      usageTotal: 1,
      status: 'ACTIVE',
      renewalStatus: 'New subscription',
      mrr: 0,
      studentLimit: 1,
      weeklyTestLimit: 0,
      monthlyTestLimit: 0,
      yearlyTestLimit: 0,
      usageTrend: const [],
      renewalHistory: const [],
      alerts: const [],
    );
  }
}
