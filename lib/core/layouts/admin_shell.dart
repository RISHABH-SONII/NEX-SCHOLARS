import 'package:flutter/material.dart';

import '../../shared/widgets/breadcrumb_bar.dart';
import '../../shared/widgets/top_header.dart';
import '../constants/app_sizes.dart';
import '../theme/app_colors.dart';
import '../widgets/app_sidebar.dart';

class AdminShell extends StatelessWidget {
  const AdminShell({super.key, required this.location, required this.child});

  final String location;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 1180;
        final pagePadding = compact ? AppSizes.md : AppSizes.lg;

        return Scaffold(
          body: Row(
            children: [
              AppSidebar(location: location, compact: compact),
              Expanded(
                child: Column(
                  children: [
                    TopHeader(compact: compact),
                    Expanded(
                      child: Container(
                        color: AppColors.background,
                        child: SingleChildScrollView(
                          padding: EdgeInsets.all(pagePadding),
                          child: Center(
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(
                                maxWidth: AppSizes.pageMaxWidth,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  BreadcrumbBar(location: location),
                                  const SizedBox(height: AppSizes.md),
                                  child,
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
