import 'package:MARN/core/enums/all_enums.dart';
import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:MARN/core/widgets/custom_general_container.dart';
import 'package:MARN/core/widgets/date_formatter.dart';
import 'package:MARN/features/main_layout/domain/entities/dashboard_entity.dart';
import 'package:MARN/features/main_layout/presentation/ui/widgets/sub_widgets/dashboard_section_header.dart';
import 'package:flutter/material.dart';

class FinancialAndContractsSection extends StatelessWidget {
  final DashboardEntity dashboardStats;
  final bool isOwner;

  const FinancialAndContractsSection({
    super.key,
    required this.dashboardStats,
    required this.isOwner,
  });

  @override
  Widget build(BuildContext context) {
    return SliverMainAxisGroup(
      slivers: _buildRemainingDataSlivers(),
    );
  }

  List<Widget> _buildRemainingDataSlivers() {
    final List<Widget> slivers = [];

    // Owner Received Payments
    if (isOwner &&
        dashboardStats.receivedPayments != null &&
        dashboardStats.receivedPayments!.isNotEmpty) {
      slivers.add(const DashboardSectionHeader(title: 'Recent Received Payments'));
      slivers.add(
        SliverList(
          delegate: SliverChildBuilderDelegate((context, index) {
            final payment = dashboardStats.receivedPayments![index];
            return CustomGeneralContainer(
              child: ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.successContainer,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.arrow_downward,
                    color: AppColors.success,
                    size: 20,
                  ),
                ),
                title: Text(
                  '${payment.amountReceived.toStringAsFixed(0)} EGP',
                  style: AppTextStyles.titleMedium,
                ),
                subtitle: Text(
                  'Received on ${DateFormatter.format(payment.paidAt)}',
                ),
                trailing: Text(
                  payment.status.name.toUpperCase(),
                  style: AppTextStyles.labelSmall.copyWith(
                    color: _getPaymentStatusColor(payment.status),
                  ),
                ),
              ),
            );
          }, childCount: dashboardStats.receivedPayments!.length),
        ),
      );
    }

    // Renter Paid Payments
    if (dashboardStats.paidPayments != null &&
        dashboardStats.paidPayments!.isNotEmpty) {
      slivers.add(const DashboardSectionHeader(title: 'Payment History'));
      slivers.add(
        SliverList(
          delegate: SliverChildBuilderDelegate((context, index) {
            final payment = dashboardStats.paidPayments![index];
            return CustomGeneralContainer(
              child: ListTile(
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.successContainer,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.check,
                    color: AppColors.success,
                    size: 20,
                  ),
                ),
                title: Text(
                  '${payment.amountPaid.toStringAsFixed(0)} EGP',
                  style: AppTextStyles.titleMedium,
                ),
                subtitle: Text(
                  'Paid on ${DateFormatter.format(payment.paidAt)}',
                ),
                trailing: Text(
                  'SUCCESS',
                  style: AppTextStyles.labelSmall.copyWith(
                    color: AppColors.success,
                  ),
                ),
              ),
            );
          }, childCount: dashboardStats.paidPayments!.length),
        ),
      );
    }

    // Owner All Contracts
    if (isOwner &&
        dashboardStats.ownerAllContracts != null &&
        dashboardStats.ownerAllContracts!.isNotEmpty) {
      slivers.add(const DashboardSectionHeader(title: 'All Contracts (Owner)'));
      slivers.add(
        SliverList(
          delegate: SliverChildBuilderDelegate((context, index) {
            final contract = dashboardStats.ownerAllContracts![index];
            return CustomGeneralContainer(
              child: ListTile(
                title: Text(
                  contract.propertyTitle,
                  style: AppTextStyles.titleMedium,
                ),
                subtitle: Text(
                  'Renter: ${contract.renterName}\nExpires: ${DateFormatter.format(contract.expiryDate).split(' ')[0]}',
                ),
                trailing: Icon(
                  Icons.description_outlined,
                  color: AppColors.primary,
                ),
              ),
            );
          }, childCount: dashboardStats.ownerAllContracts!.length),
        ),
      );
    }

    // Renter All Contracts
    if (dashboardStats.renterAllContracts != null &&
        dashboardStats.renterAllContracts!.isNotEmpty) {
      slivers.add(const DashboardSectionHeader(title: 'All Contracts (Renter)'));
      slivers.add(
        SliverList(
          delegate: SliverChildBuilderDelegate((context, index) {
            final contract = dashboardStats.renterAllContracts![index];
            return CustomGeneralContainer(
              child: ListTile(
                title: Text(
                  contract.propertyTitle,
                  style: AppTextStyles.titleMedium,
                ),
                subtitle: Text(
                  'Owner: ${contract.ownerName}\nExpires: ${DateFormatter.format(contract.expiryDate).split(' ')[0]}',
                ),
                trailing: Icon(
                  Icons.description_outlined,
                  color: AppColors.primary,
                ),
              ),
            );
          }, childCount: dashboardStats.renterAllContracts!.length),
        ),
      );
    }

    return slivers;
  }

  Color _getPaymentStatusColor(PaymentStatus status) {
    switch (status) {
      case PaymentStatus.succeeded:
        return AppColors.success;
      case PaymentStatus.pending:
        return AppColors.pending;
      case PaymentStatus.failed:
        return AppColors.error;
      case PaymentStatus.refunded:
        return AppColors.grey;
    }
  }
}
