import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:MARN/features/main_layout/domain/entities/dashboard_entity.dart';
import 'package:flutter/material.dart';

class OwnerDetailsSection extends StatelessWidget {
  final OwnerDashboardEntity dashboardStats;

  const OwnerDetailsSection({super.key, required this.dashboardStats});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Container(
          padding: const EdgeInsets.all(16),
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Owner Details', style: AppTextStyles.titleMedium),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _OwnerInfoItem(
                    label: 'Vacant Places',
                    value: dashboardStats.vacantPlaces?.toString() ?? '0',
                  ),
                  _OwnerInfoItem(
                    label: 'Rating',
                    value:
                        '${dashboardStats.averageRating?.toStringAsFixed(1) ?? '0.0'} (${dashboardStats.ratingsCount ?? 0})',
                  ),
                  _OwnerInfoItem(
                    label: 'Stripe Linked',
                    value: dashboardStats.stripeAccountEnabled == true
                        ? 'Yes'
                        : 'No',
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OwnerInfoItem extends StatelessWidget {
  final String label;
  final String value;

  const _OwnerInfoItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.bodySmall.copyWith(
            color: AppColors.textTertiary,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: AppTextStyles.bodyMedium.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}
