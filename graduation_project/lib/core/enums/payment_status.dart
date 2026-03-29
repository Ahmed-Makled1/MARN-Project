enum PaymentStatus { pending, succeeded, failed, refunded }

extension PaymentStatusX on PaymentStatus {
  String get value {
    switch (this) {
      case PaymentStatus.pending: return "Pending";
      case PaymentStatus.succeeded: return "Succeeded";
      case PaymentStatus.failed: return "Failed";
      case PaymentStatus.refunded: return "Refunded";
    }
  }
}
