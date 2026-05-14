import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:MARN/features/main_layout/domain/entities/dashboard_entity.dart';
import 'package:MARN/features/main_layout/presentation/ui/widgets/sub_widgets/active_bookings_list.dart';
import 'package:MARN/features/main_layout/presentation/ui/widgets/sub_widgets/booking_requests_section.dart';
import 'package:MARN/features/main_layout/presentation/ui/widgets/sub_widgets/dashboard_general_info.dart';
import 'package:MARN/features/main_layout/presentation/ui/widgets/sub_widgets/dashboard_section_header.dart';
import 'package:MARN/features/main_layout/presentation/ui/widgets/sub_widgets/earning_section.dart';
import 'package:MARN/features/main_layout/presentation/ui/widgets/sub_widgets/financial_and_contracts_section.dart';
import 'package:MARN/features/main_layout/presentation/ui/widgets/sub_widgets/owner_details_section.dart';
import 'package:MARN/features/main_layout/presentation/ui/widgets/sub_widgets/stat_card.dart';
import 'package:flutter/material.dart';

class DashBoardForm extends StatelessWidget {
  final DashboardEntity dashboardStats;
  final bool isOwner;
  const DashBoardForm({
    super.key,
    required this.dashboardStats,
    required this.isOwner,
  });

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        // Header
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Dashboard Overview', style: AppTextStyles.titleLarge),
              ],
            ),
          ),
        ),

        // Horizontal Stats
        SliverToBoxAdapter(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              spacing: 12,
              children: buildStatCards(dashboardStats, isOwner),
            ),
          ),
        ),

        // General Info (Account Status)
        DashboardGeneralInfo(dashboardStats: dashboardStats),

        // Owner Extra Info (Vacant Places, Ratings, Stripe)
        if (isOwner) OwnerDetailsSection(dashboardStats: dashboardStats),

        // Earnings Overview (Owner Only)
        if (isOwner)
          SliverToBoxAdapter(
            child: EarningSection(
              monthlyEarning: dashboardStats.monthlyEarning ?? [],
              yearlyEarning: dashboardStats.yearlyEarning ?? [],
            ),
          ),

        // Active Bookings Section
        if (dashboardStats.activeRentals != null &&
            dashboardStats.activeRentals!.isNotEmpty) ...[
          const DashboardSectionHeader(title: 'Active Bookings'),
          ActiveBookingsList(dashboardStats: dashboardStats),
        ],

        // Booking Requests Section (Owner and Renter)
        BookingRequestsSection(
          dashboardStats: dashboardStats,
          isOwner: isOwner,
        ),

        // Remaining Data (Received/Paid Payments and Contracts)
        FinancialAndContractsSection(
          dashboardStats: dashboardStats,
          isOwner: isOwner,
        ),

        const SliverPadding(padding: EdgeInsets.only(bottom: 100)),
      ],
    );
  }
}
