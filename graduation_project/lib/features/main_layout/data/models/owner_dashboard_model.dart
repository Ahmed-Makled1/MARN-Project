import 'package:MARN/features/main_layout/domain/entities/dashboard_entity.dart';

class OwnerDashboardModel extends DashboardEntity {
  OwnerDashboardModel({
    super.occupiedPlaces,
    super.vacantPlaces,
    super.totalViews,
    super.monthlyEarning,
    super.yearlyEarning,
    super.withdrawableEarnings,
    super.onHoldEarnings,
    super.averageRating,
    super.ratingsCount,
    super.pendingBookingRequestsCount,
    super.receivedPayments,
    super.stripeAccountEnabled,
    super.ownerPendingBookingRequests,
    super.ownerAllContracts,
  });

  factory OwnerDashboardModel.fromJson(Map<String, dynamic> json) {
    return OwnerDashboardModel(
      occupiedPlaces: json['occupiedPlaces'] ?? 0,
      vacantPlaces: json['vacantPlaces'] ?? 0,
      totalViews: json['totalViews'] ?? 0,
      monthlyEarning: json['monthlyEarning'] ?? [],
      yearlyEarning: json['yearlyEarning'] ?? [],
      withdrawableEarnings: json['withdrawableEarnings'] ?? 0,
      onHoldEarnings: json['onHoldEarnings'] ?? 0,
      averageRating: json['averageRating'] ?? 0,
      ratingsCount: json['ratingsCount'] ?? 0,
      pendingBookingRequestsCount: json['pendingBookingRequestsCount'] ?? 0,
      receivedPayments: json['receivedPayments'] ?? [],
      stripeAccountEnabled: json['stripeAccountEnabled'] ?? false,
      ownerPendingBookingRequests: json['ownerPendingBookingRequests'] ?? [],
      ownerAllContracts: json['ownerAllContracts'] ?? [],
    );
  }

  addRenterStats(DashboardEntity renterStats) {
    activeRentalsCount = renterStats.activeRentalsCount;
    nextPayment = renterStats.nextPayment;
    activeRentals = renterStats.activeRentals;
    paidPayments = renterStats.paidPayments;
    renterPendingBookingRequests = renterStats.renterPendingBookingRequests;
    renterAllContracts = renterStats.renterPendingBookingRequests;
  }
}
