import 'package:MARN/core/enums/all_enums.dart';
import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:MARN/features/main_layout/domain/entities/dashboard_entity.dart';
import 'package:flutter/material.dart';

class DashboardGeneralInfo extends StatelessWidget {
  final DashboardEntity dashboardStats;

  const DashboardGeneralInfo({super.key, required this.dashboardStats});

  @override
  Widget build(BuildContext context) {
    if (dashboardStats.accountStatus == null) return const SliverToBoxAdapter();

    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: [
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                      color: AppColors.shadow,
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Icon(
                      dashboardStats.accountStatus == AccountStatus.verified
                          ? Icons.verified_user
                          : Icons.warning_amber_rounded,
                      color: dashboardStats.accountStatus == AccountStatus.verified
                          ? AppColors.success
                          : AppColors.warning,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Status: ${dashboardStats.accountStatus!.value}',
                        style: AppTextStyles.bodyMedium,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
