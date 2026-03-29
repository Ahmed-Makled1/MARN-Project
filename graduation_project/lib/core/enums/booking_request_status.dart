enum BookingRequestStatus { pending, accepted, declined }

extension BookingRequestStatusX on BookingRequestStatus {
  String get value {
    switch (this) {
      case BookingRequestStatus.pending: return "Pending";
      case BookingRequestStatus.accepted: return "Accepted";
      case BookingRequestStatus.declined: return "Declined";
    }
  }
}
