import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:MARN/features/main_layout/domain/entities/dashboard_entity.dart';
import 'package:MARN/features/main_layout/presentation/ui/widgets/sub_widgets/active_bookings_list.dart';
import 'package:MARN/features/main_layout/presentation/ui/widgets/sub_widgets/booking_requests_section.dart';
import 'package:MARN/features/main_layout/presentation/ui/widgets/sub_widgets/dashboard_general_info.dart';
import 'package:MARN/features/main_layout/presentation/ui/widgets/sub_widgets/dashboard_section_header.dart';
import 'package:MARN/features/main_layout/presentation/ui/widgets/sub_widgets/financial_and_contracts_section.dart';
import 'package:MARN/features/main_layout/presentation/ui/widgets/sub_widgets/stat_card.dart';
import 'package:flutter/material.dart';

class RenterDashBoardForm extends StatelessWidget {
  final RenterDashboardEntity dashboardStats;
  const RenterDashBoardForm({
    super.key,
    required this.dashboardStats,
  });

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Renter Dashboard', style: AppTextStyles.titleLarge),
              ],
            ),
          ),
        ),

        SliverToBoxAdapter(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              spacing: 12,
              children: buildRenterStatCards(dashboardStats),
            ),
          ),
        ),

        DashboardGeneralInfo(accountStatus: dashboardStats.accountStatus),

        if (dashboardStats.activeRentals != null &&
            dashboardStats.activeRentals!.isNotEmpty) ...[
          const DashboardSectionHeader(title: 'Active Bookings'),
          ActiveBookingsList(activeRentals: dashboardStats.activeRentals),
        ],

        BookingRequestsSection(
          renterPendingRequests: dashboardStats.renterPendingBookingRequests,
        ),

        FinancialAndContractsSection(
          paidPayments: dashboardStats.paidPayments,
          renterAllContracts: dashboardStats.renterAllContracts,
        ),

        const SliverPadding(padding: EdgeInsets.only(bottom: 100)),
      ],
    );
  }
}
