import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_screen.dart';
import '../../../../core/widgets/responsive_background_wrapper.dart';
import '../../../../core/widgets/app_logo.dart';
import '../../../../core/constants/app_strings.dart';
import '../widgets/nex_scholars_login_form_widget.dart';
import '../widgets/feature_item.dart';
import '../widgets/stats_item.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: _AuthResponsiveLayout(),
    );
  }
}

class _AuthResponsiveLayout extends StatefulWidget {
  const _AuthResponsiveLayout();

  @override
  State<_AuthResponsiveLayout> createState() => _AuthResponsiveLayoutState();
}

class _AuthResponsiveLayoutState extends State<_AuthResponsiveLayout> {
  void _openMobileDrawer(BuildContext context) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: AppStrings.authBarrierLabel,
      barrierColor: AppColors.black54,
      transitionDuration: const Duration(milliseconds: 350),
      pageBuilder: (_, __, ___) => const SizedBox.shrink(),
      transitionBuilder: (ctx, animation, secondaryAnimation, child) {
        final slide = Tween<Offset>(
          begin: const Offset(1, 0),
          end: Offset.zero,
        ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOutCubic));

        return Align(
          alignment: Alignment.centerRight,
          child: SlideTransition(
            position: slide,
            child: const Material(
              color: AppColors.transparent,
              child: _MobileDrawerBody(),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth >= 1024;

        if (isDesktop) {
          return Row(
            children: [
              // LEFT animated hero content (65%)
              Expanded(
                flex: 65,
                child: ResponsiveBackgroundWrapper(
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 400),
                      transitionBuilder: (child, animation) => FadeTransition(
                        opacity: animation,
                        child: SlideTransition(
                          position: Tween<Offset>(
                            begin: const Offset(0, 0.05),
                            end: Offset.zero,
                          ).animate(animation),
                          child: child,
                        ),
                      ),
                      child: const _LoginHeroContent(key: ValueKey('loginHero')),
                    ),
                  ),
                ),
              ),

              // RIGHT animated form card (35%)
              Expanded(
                flex: 35,
                child: Container(
                  color: AppColors.white,
                  child: Center(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                      child: NexScholarsLoginFormWidget(
                        key: const ValueKey('loginForm'),
                        onLogin: (email, password) {},
                        onGoogleLogin: (email) {},
                        onRegister: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Registration is disabled for Admin accounts.'),
                            ),
                          );
                        },
                        onForgotPassword: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Password reset must be requested from IT Support.'),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        } else {
          // Mobile / tablet - hero page with hamburger menu
          return ResponsiveBackgroundWrapper(
            showLogo: false,
            child: SafeArea(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  /// TOP LOGO + MENU
                  Padding(
                    padding: EdgeInsets.only(bottom: 16.h),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const AppLogo(),
                        IconButton(
                          icon: const Icon(Icons.menu, color: AppColors.textPrimary, size: 28),
                          onPressed: () => _openMobileDrawer(context),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 400),
                      child: const _LoginHeroContent(key: ValueKey('loginHeroMob')),
                    ),
                  ),
                ],
              ),
            ),
          );
        }
      },
    );
  }
}

class _MobileDrawerBody extends StatelessWidget {
  const _MobileDrawerBody();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppScreen.width,
      height: double.infinity,
      color: AppColors.white,
      child: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Back button
                IconButton(
                  onPressed: () {
                    context.pop();
                  },
                  icon: const Icon(Icons.arrow_back),
                ),
                const SizedBox(height: 20),
                Center(
                  child: NexScholarsLoginFormWidget(
                    key: const ValueKey('loginFormMob'),
                    onLogin: (email, password) {},
                    onGoogleLogin: (email) {},
                    onRegister: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Registration is disabled for Admin accounts.'),
                        ),
                      );
                    },
                    onForgotPassword: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Password reset must be requested from IT Support.'),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LoginHeroContent extends StatelessWidget {
  const _LoginHeroContent({super.key});

  static const double _desktopBreakpoint = 1024;

  @override
  Widget build(BuildContext context) {
    final screenWidth = AppScreen.width;
    final isDesktop = screenWidth >= _desktopBreakpoint;
    final isTablet = screenWidth >= 768 && screenWidth < _desktopBreakpoint;
    final titleSize = isDesktop ? 42.0 : (isTablet ? 42.0 : 32.0);
    final descSize = isDesktop ? 16.0 : 12.0;

    return SingleChildScrollView(
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: isDesktop ? AppScreen.height - 140.h : 0),
        child: Column(
          mainAxisAlignment: isDesktop
              ? MainAxisAlignment.spaceBetween
              : MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: isDesktop ? 48.h : 32.h),
                RichText(
                  text: TextSpan(
                    style: TextStyle(
                      fontSize: titleSize,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textPrimary,
                      height: 1.15,
                    ),
                    children: const [
                      TextSpan(text: AppStrings.empoweringTheNext),
                      TextSpan(
                        text: AppStrings.generation,
                        style: TextStyle(color: AppColors.gold),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: isDesktop ? 20 : 14.h),
                Container(
                  width: isDesktop ? 60.w : 240.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: AppColors.gold,
                    borderRadius: BorderRadius.circular(100),
                    ),
                ),
                SizedBox(height: isDesktop ? 28 : 18.h),
                SizedBox(
                  width: isDesktop ? screenWidth * 0.18 : screenWidth * 0.58,
                  child: Text(
                    AppStrings.loginHeroSubtitle,
                    style: TextStyle(
                      fontSize: descSize,
                      color: AppColors.textSecondary,
                      height: 1.8,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: isDesktop ? 40.h : 240.h),
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Expanded(
                      child: FeatureItem(
                        icon: Icons.menu_book_rounded,
                        title: AppStrings.featureQualityEducation,
                        description: AppStrings.featureQualityEducationDesc,
                        iconBgColor: AppColors.goldSoft,
                        iconColor: AppColors.gold,
                      ),
                    ),
                    SizedBox(width: 28.w),
                    const Expanded(
                      child: FeatureItem(
                        icon: Icons.groups_rounded,
                        title: AppStrings.featureExpertMentors,
                        description: AppStrings.featureExpertMentorsDesc,
                        iconBgColor: AppColors.softBlue,
                        iconColor: AppColors.blueAccent,
                      ),
                    ),
                    SizedBox(width: 28.w),
                    const Expanded(
                      child: FeatureItem(
                        icon: Icons.verified_user_outlined,
                        title: AppStrings.featureTrustedPlatform,
                        description: AppStrings.featureTrustedPlatformDesc,
                        iconBgColor: AppColors.greenSoft,
                        iconColor: AppColors.green,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: isDesktop ? 20.h : 12.h),
                const _StatsBar(),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatsBar extends StatelessWidget {
  const _StatsBar();

  static const double _desktopBreakpoint = 1024;

  @override
  Widget build(BuildContext context) {
    final screenWidth = AppScreen.width;
    final isDesktop = screenWidth >= _desktopBreakpoint;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        vertical: isDesktop ? 16.h : 18.h,
        horizontal: isDesktop ? 16.w : 40.w,
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(isDesktop ? 16.r : 32.r),
        border: Border.all(color: AppColors.panelBorder),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.03),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: StatsItem(
              icon: Icons.groups_rounded,
              value: AppStrings.statsLearnersCount,
              label: isDesktop
                  ? AppStrings.statsActiveLearners
                  : AppStrings.statsLearners,
              iconBgColor: AppColors.purpleSoft,
              iconColor: AppColors.accentPurple,
              showDivider: true,
            ),
          ),
          Expanded(
            child: StatsItem(
              icon: Icons.person_outline_rounded,
              value: AppStrings.statsMentorsCount,
              label: isDesktop ? AppStrings.statsExpertMentors : AppStrings.statsMentors,
              iconBgColor: AppColors.goldSoft,
              iconColor: AppColors.gold,
              showDivider: true,
            ),
          ),
          Expanded(
            child: StatsItem(
              icon: Icons.trending_up_rounded,
              value: AppStrings.statsSatisfactionRate,
              label: isDesktop
                  ? AppStrings.statsSatisfactionLabel
                  : AppStrings.statsRateLabel,
              iconBgColor: AppColors.softGreenAlt,
              iconColor: AppColors.green,
            ),
          ),
        ],
      ),
    );
  }
}
