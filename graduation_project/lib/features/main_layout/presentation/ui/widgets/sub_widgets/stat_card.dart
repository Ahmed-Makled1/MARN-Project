import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:MARN/features/main_layout/domain/entities/dashboard_entity.dart';
import 'package:MARN/core/widgets/date_formatter.dart';

List<Widget> buildStatCards(DashboardEntity dashboardStats, bool isOwner) {
  List<Widget> cards = [];

  // Renter Stats (Always show if available)
  if (dashboardStats.nextPayment != null) {
    cards.add(
      StatCard(
        title: 'Monthly Rent',
        value: '${dashboardStats.nextPayment!.amount.toStringAsFixed(0)} EGP',
        subtitle:
            'Due: ${DateFormatter.format(dashboardStats.nextPayment!.date).split(' ')[0]}',
        icon: Icons.credit_card,
        color: AppColors.primary,
        width: 200,
      ),
    );
  }

  if (dashboardStats.activeRentalsCount != null) {
    cards.add(
      StatCard(
        title: 'Active Rentals',
        value: dashboardStats.activeRentalsCount.toString(),
        icon: Icons.home_outlined,
        color: AppColors.primary,
        width: 160,
      ),
    );
  }

  if (dashboardStats.savedPropertiesCount != null) {
    cards.add(
      StatCard(
        title: 'Saved Properties',
        value: dashboardStats.savedPropertiesCount.toString(),
        icon: Icons.favorite_border,
        color: AppColors.secondary,
        width: 160,
      ),
    );
  }

  if (isOwner) {
    cards.add(
      StatCard(
        title: 'Total Revenue',
        value:
            '${dashboardStats.withdrawableEarnings?.toStringAsFixed(0) ?? '0'} EGP',
        subtitle:
            'On hold: ${dashboardStats.onHoldEarnings?.toStringAsFixed(0) ?? '0'} EGP',
        icon: Icons.account_balance_wallet_outlined,
        color: AppColors.success,
        width: 200,
      ),
    );
    cards.add(
      StatCard(
        title: 'My Properties',
        value: dashboardStats.propertiesCount?.toString() ?? '0',
        subtitle: '${dashboardStats.occupiedPlaces ?? 0} occupied',
        icon: Icons.home_work_outlined,
        color: AppColors.primary,
        width: 170,
      ),
    );
    cards.add(
      StatCard(
        title: 'Pending Requests',
        value: dashboardStats.pendingBookingRequestsCount?.toString() ?? '0',
        icon: Icons.pending_actions_outlined,
        color: AppColors.warning,
        width: 180,
      ),
    );
    cards.add(
      StatCard(
        title: 'Total Views',
        value: dashboardStats.totalViews?.toString() ?? '0',
        icon: Icons.visibility_outlined,
        color: AppColors.secondary,
        width: 160,
      ),
    );
  }

  return cards;
}

class StatCard extends StatelessWidget {
  final String title;
  final String value;
  final String? subtitle;
  final IconData icon;
  final Color color;
  final double? width;

  const StatCard({
    required this.title,
    required this.value,
    this.subtitle,
    required this.icon,
    required this.color,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? 160,
      height: 120,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: AppTextStyles.labelSmall.copyWith(
                    color: AppColors.textSecondary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Icon(icon, color: color, size: 18),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: AppTextStyles.titleLarge.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 4),
            Text(
              subtitle!,
              style: AppTextStyles.labelSmall.copyWith(
                color: AppColors.textTertiary,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ],
      ),
    );
  }
}
