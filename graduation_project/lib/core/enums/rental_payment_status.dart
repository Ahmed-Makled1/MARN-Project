enum RentalPaymentStatus {
  notPaid,
  paid,
}

extension RentalPaymentStatusX on RentalPaymentStatus {
  String get value {
    switch (this) {
      case RentalPaymentStatus.notPaid:
        return "NotPaid";
      case RentalPaymentStatus.paid:
        return "Paid";
    }
  }
}
