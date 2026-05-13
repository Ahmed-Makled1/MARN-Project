abstract class DashboardEntity {
  int? activeRentalsCount;
  String? nextPayment;
  List<dynamic>? activeRentals;
  List<dynamic>? paidPayments;
  List<dynamic>? ownerAllContracts;
  List<dynamic>? renterAllContracts;

  // owner dashboard stats
  int? occupiedPlaces;
  int? vacantPlaces;
  int? totalViews;
  List<dynamic>? monthlyEarning;
  List<dynamic>? yearlyEarning;
  num? withdrawableEarnings;
  num? onHoldEarnings;
  num? averageRating;
  int? ratingsCount;
  int? pendingBookingRequestsCount;
  List<dynamic>? receivedPayments;
  bool? stripeAccountEnabled;
  List<dynamic>? ownerPendingBookingRequests;
  List<dynamic>? renterPendingBookingRequests;

  DashboardEntity({
    this.activeRentalsCount,
    this.nextPayment,
    this.activeRentals,
    this.paidPayments,
    this.ownerAllContracts,
    this.renterAllContracts,

    this.occupiedPlaces,
    this.vacantPlaces,
    this.totalViews,

    this.monthlyEarning,
    this.yearlyEarning,
    this.withdrawableEarnings,
    this.onHoldEarnings,
    this.averageRating,

    this.ratingsCount,
    this.pendingBookingRequestsCount,
    this.receivedPayments,
    this.stripeAccountEnabled,
    this.ownerPendingBookingRequests,
    this.renterPendingBookingRequests,
  });
}
