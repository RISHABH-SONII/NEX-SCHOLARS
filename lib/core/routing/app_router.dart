import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/login/controller/session_controller.dart';
import '../../features/auth/login/view/login_view.dart';
import '../../features/dashboard/overview/view/dashboard_view.dart';
import '../../features/institutions/detail/view/institution_detail_view.dart';
import '../../features/institutions/list/view/institutions_list_view.dart';
import '../../features/institutions/onboarding/view/institution_onboarding_view.dart';
import '../../features/alerts/view/alerts_view.dart';
import '../../features/academic_master/view/academic_master_view.dart';
import '../../features/exam_config/view/exam_config_view.dart';
import '../../features/notifications/view/notifications_view.dart';
import '../../features/settings/view/settings_view.dart';
import '../../features/subscriptions/detail/view/subscription_detail_view.dart';
import '../../features/subscriptions/form/view/subscription_form_view.dart';
import '../../features/subscriptions/list/view/subscriptions_list_view.dart';
import '../layouts/admin_shell.dart';
import 'app_routes.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final session = ref.watch(sessionControllerProvider);

  return GoRouter(
    initialLocation: AppRoutes.dashboard,
    redirect: (context, state) {
      final isLogin = state.matchedLocation == AppRoutes.login;
      final isAuthenticated = session != null;
      if (!isAuthenticated && !isLogin) return AppRoutes.login;
      if (isAuthenticated && isLogin) return AppRoutes.dashboard;
      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.login,
        name: 'login',
        builder: (context, state) => const LoginView(),
      ),
      ShellRoute(
        builder: (context, state, child) {
          return AdminShell(location: state.uri.path, child: child);
        },
        routes: [
          GoRoute(
            path: AppRoutes.dashboard,
            name: 'dashboard',
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: DashboardView()),
          ),
          GoRoute(
            path: AppRoutes.institutions,
            name: 'institutions',
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: InstitutionsListView()),
            routes: [
              GoRoute(
                path: 'onboarding',
                name: 'institution-onboarding',
                pageBuilder: (context, state) =>
                    const NoTransitionPage(child: InstitutionOnboardingView()),
              ),
              GoRoute(
                path: ':id',
                name: 'institution-detail',
                pageBuilder: (context, state) => NoTransitionPage(
                  child: InstitutionDetailView(
                    institutionId: state.pathParameters['id'] ?? '',
                  ),
                ),
              ),
            ],
          ),
          GoRoute(
            path: AppRoutes.subscriptions,
            name: 'subscriptions',
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: SubscriptionsListView()),
            routes: [
              GoRoute(
                path: 'create',
                name: 'subscription-create',
                pageBuilder: (context, state) =>
                    const NoTransitionPage(child: SubscriptionFormView()),
              ),
              GoRoute(
                path: ':id',
                name: 'subscription-detail',
                pageBuilder: (context, state) => NoTransitionPage(
                  child: SubscriptionDetailView(
                    subscriptionId: state.pathParameters['id'] ?? '',
                  ),
                ),
                routes: [
                  GoRoute(
                    path: 'edit',
                    name: 'subscription-edit',
                    pageBuilder: (context, state) => NoTransitionPage(
                      child: SubscriptionFormView(
                        subscriptionId: state.pathParameters['id'] ?? '',
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          GoRoute(
            path: AppRoutes.examConfiguration,
            name: 'exam-configuration',
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: ExamConfigView()),
          ),
          GoRoute(
            path: AppRoutes.academicMaster,
            name: 'academic-master',
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: AcademicMasterView()),
          ),
          GoRoute(
            path: AppRoutes.alerts,
            name: 'alerts',
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: AlertsView()),
          ),
          GoRoute(
            path: AppRoutes.notifications,
            name: 'notifications',
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: NotificationsView()),
          ),
          GoRoute(
            path: AppRoutes.settings,
            name: 'settings',
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: SettingsView()),
          ),
        ],
      ),
    ],
  );
});
