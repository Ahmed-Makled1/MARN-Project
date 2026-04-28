enum NotificationType {
  general,
  newMessage,
  newBookingRequest,
  newReview,
  contractStarted,
  contractCanceled,
  contractCompleted,
  paymentArrived,
  upcomingPayment,
  delaiedPayment,
  paymentSucces,
  paymentFailed,

  paymentReceived,
  withdrawSuccess,
  withdrawFailed,
}

extension NotificationTypeX on NotificationType {
  static NotificationType fromString(String name) {
    return NotificationType.values.firstWhere((e) => e.value == name);
  }

  String get value {
    switch (this) {
      case NotificationType.general:
        return "General";
      case NotificationType.newMessage:
        return "NewMessage";
      case NotificationType.newBookingRequest:
        return "NewBookingRequest";
      case NotificationType.newReview:
        return "NewReview";
      case NotificationType.contractStarted:
        return "ContractStarted";
      case NotificationType.contractCanceled:
        return "ContractCanceled";
      case NotificationType.contractCompleted:
        return "ContractCompleted";
      case NotificationType.paymentArrived:
        return "PaymentArrived";
      case NotificationType.upcomingPayment:
        return "UpcomingPayment";
      case NotificationType.delaiedPayment:
        return "DelaiedPayment";
      case NotificationType.paymentSucces:
        return "PaymentSucces";
      case NotificationType.paymentFailed:
        return "PaymentFailed";
      case NotificationType.paymentReceived:
        return "PaymentReceived";
      case NotificationType.withdrawSuccess:
        return "WithdrawSuccess";
      case NotificationType.withdrawFailed:
        return "WithdrawFailed";
    }
  }
}
