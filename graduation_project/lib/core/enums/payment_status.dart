enum PaymentStatus { pending, succeeded, failed, refunded }

extension PaymentStatusX on PaymentStatus {
  static PaymentStatus fromString(String value) {
    switch (value) {
      case "Pending": return PaymentStatus.pending;
      case "Succeeded": return PaymentStatus.succeeded;
      case "Failed": return PaymentStatus.failed;
      case "Refunded": return PaymentStatus.refunded;
      default: return PaymentStatus.pending;
    }
  }

  static PaymentStatus fromInt(int? value) {
    if (value == null || value < 0 || value >= PaymentStatus.values.length) {
      return PaymentStatus.pending;
    }
    return PaymentStatus.values[value];
  }

  String get value {
    switch (this) {
      case PaymentStatus.pending: return "Pending";
      case PaymentStatus.succeeded: return "Succeeded";
      case PaymentStatus.failed: return "Failed";
      case PaymentStatus.refunded: return "Refunded";
    }
  }
}

