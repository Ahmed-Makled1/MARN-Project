import 'package:MARN/features/main_layout/domain/entities/dashboard_entity.dart';

class RenterDashboardModel extends DashboardEntity {
  RenterDashboardModel({
    super.activeRentalsCount,
    super.nextPayment,
    super.activeRentals,
    super.paidPayments,
    super.renterPendingBookingRequests,
    super.renterAllContracts,
  });

  factory RenterDashboardModel.fromJson(Map<String, dynamic> json) {
    return RenterDashboardModel(
      activeRentalsCount: json['activeRentalsCount'] ?? 0,
      nextPayment: json['nextPayment'],
      activeRentals: json['activeRentals'] ?? [],
      paidPayments: json['paidPayments'] ?? [],
      renterPendingBookingRequests: json['pendingBookingRequests'] ?? [],
      renterAllContracts: json['allContracts'] ?? [],
    );
  }

  addOwnerStats(DashboardEntity ownerStats) {
    occupiedPlaces = ownerStats.occupiedPlaces;
    vacantPlaces = ownerStats.vacantPlaces;
    totalViews = ownerStats.totalViews;
    monthlyEarning = ownerStats.monthlyEarning;
    yearlyEarning = ownerStats.yearlyEarning;
    withdrawableEarnings = ownerStats.withdrawableEarnings;
    onHoldEarnings = ownerStats.onHoldEarnings;
    averageRating = ownerStats.averageRating;
    ratingsCount = ownerStats.ratingsCount;
    pendingBookingRequestsCount = ownerStats.pendingBookingRequestsCount;
    receivedPayments = ownerStats.receivedPayments;
    stripeAccountEnabled = ownerStats.stripeAccountEnabled;
    ownerAllContracts = ownerStats.ownerAllContracts;
    ownerPendingBookingRequests = ownerStats.ownerPendingBookingRequests;
  }
}
