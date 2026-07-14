import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:responsive_framework/responsive_framework.dart';

import 'core/routing/app_router.dart';
import 'core/theme/app_theme.dart';

class NexScholarsApp extends ConsumerWidget {
  const NexScholarsApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);

    return ScreenUtilInit(
      designSize: const Size(1440, 1024),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp.router(
          title: 'NexScholars',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          routerConfig: router,
          builder: (context, child) {
            return ResponsiveBreakpoints.builder(
              child: child ?? const SizedBox.shrink(),
              breakpoints: const [
                Breakpoint(start: 0, end: 1023, name: TABLET),
                Breakpoint(start: 1024, end: 1279, name: 'DESKTOP_SMALL'),
                Breakpoint(start: 1280, end: 1439, name: DESKTOP),
                Breakpoint(start: 1440, end: 1919, name: 'DESKTOP_LARGE'),
                Breakpoint(start: 1920, end: double.infinity, name: 'DESKTOP_XL'),
              ],
            );
          },
        );
      },
    );
  }
}
