import 'package:MARN/core/enums/all_enums.dart';
import 'package:MARN/features/main_layout/data/models/dashboard_sub_models.dart';
import 'package:MARN/features/main_layout/domain/entities/dashboard_entity.dart';

class RenterDashboardModel extends DashboardEntity {
  RenterDashboardModel({
    super.activeRentalsCount,
    super.nextPayment,
    super.unreadNotificationsCount,
    super.accountStatus,
    super.activeRentals,
    super.renterPendingBookingRequests,
    super.renterAllContracts,
    super.paidPayments,
  });

  factory RenterDashboardModel.fromJson(Map<String, dynamic> json) {
    return RenterDashboardModel(
      activeRentalsCount: json['activeRentalsCount'],
      nextPayment: json['nextPayment'] != null
          ? RenterNextPaymentModel.fromJson(json['nextPayment'])
          : null,
      unreadNotificationsCount: json['unreadNotificationsCount'],
      accountStatus: AccountStatusX.fromInt(json['accountStatus']),
      activeRentals: json['activeRentals'] != null
          ? (json['activeRentals'] as List)
                .map((e) => ActiveRentalCardModel.fromJson(e))
                .toList()
          : null,
      renterPendingBookingRequests: json['pendingBookingRequests'] != null
          ? (json['pendingBookingRequests'] as List)
                .map((e) => RenterPendingBookingRequestModel.fromJson(e))
                .toList()
          : null,
      renterAllContracts: json['allContracts'] != null
          ? (json['allContracts'] as List)
                .map((e) => RenterContractCardModel.fromJson(e))
                .toList()
          : null,
      paidPayments: json['paidPayments'] != null
          ? (json['paidPayments'] as List)
                .map((e) => PaidPaymentModel.fromJson(e))
                .toList()
          : null,
    );
  }

  void addOwnerStats(DashboardEntity ownerStats) {
    propertiesCount = ownerStats.propertiesCount;
    occupiedPlaces = ownerStats.occupiedPlaces;
    vacantPlaces = ownerStats.vacantPlaces;
    totalViews = ownerStats.totalViews;
    monthlyEarning = ownerStats.monthlyEarning;
    yearlyEarning = ownerStats.yearlyEarning;
    withdrawableEarnings = ownerStats.withdrawableEarnings;
    onHoldEarnings = ownerStats.onHoldEarnings;
    averageRating = ownerStats.averageRating;
    ratingsCount = ownerStats.ratingsCount;
    ownerAllContracts = ownerStats.ownerAllContracts;
    pendingBookingRequestsCount = ownerStats.pendingBookingRequestsCount;
    ownerPendingBookingRequests = ownerStats.ownerPendingBookingRequests;
    receivedPayments = ownerStats.receivedPayments;
    stripeAccountEnabled = ownerStats.stripeAccountEnabled;
  }
}
