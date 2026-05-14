enum PaymentScheduleStatus { pending, paid, overdue, cancelled }

extension PaymentScheduleStatusX on PaymentScheduleStatus {
  String get value {
    switch (this) {
      case PaymentScheduleStatus.pending:
        return "Pending";
      case PaymentScheduleStatus.paid:
        return "Paid";
      case PaymentScheduleStatus.overdue:
        return "Overdue";
      case PaymentScheduleStatus.cancelled:
        return "Cancelled";
    }
  }

  static PaymentScheduleStatus fromString(String value) {
    switch (value) {
      case "Pending":
        return PaymentScheduleStatus.pending;
      case "Paid":
        return PaymentScheduleStatus.paid;
      case "Overdue":
        return PaymentScheduleStatus.overdue;
      case "Cancelled":
        return PaymentScheduleStatus.cancelled;
      default:
        return PaymentScheduleStatus.pending;
    }
  }

  static PaymentScheduleStatus? fromInt(int? value) {
    if (value == null) return null;
    return PaymentScheduleStatus.values[value];
  }
}
