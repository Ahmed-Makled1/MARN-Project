enum NotificationType {
  general,
  newMessage,
  newBookingRequest,
  bookingRequestCanceled,
  bookingRequestRejected,
  newReview,
  contractStarted,
  contractCanceled,
  contractSigned,
  contractCompleted,
  upcomingPayment,
  paymentArrived,
  delayedPayment,
  paymentSuccessful,
  paymentFailed,
  paymentReceived,
  availableForWithdrawal,
  connectAccountSuccess,
  connectAccountFailed,
  withdrawSuccess,
  withdrawFailed,
  propertyAdded,
  propertyEdited,
  propertyDeleted,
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
      case NotificationType.bookingRequestCanceled:
        return "BookingRequestCanceled";
      case NotificationType.bookingRequestRejected:
        return "BookingRequestRejected";
      case NotificationType.newReview:
        return "NewReview";
      case NotificationType.contractStarted:
        return "ContractStarted";
      case NotificationType.contractCanceled:
        return "ContractCanceled";
      case NotificationType.contractSigned:
        return "ContractSigned";
      case NotificationType.contractCompleted:
        return "ContractCompleted";
      case NotificationType.upcomingPayment:
        return "UpcomingPayment";
      case NotificationType.paymentArrived:
        return "PaymentArrived";
      case NotificationType.delayedPayment:
        return "DelayedPayment";
      case NotificationType.paymentSuccessful:
        return "PaymentSuccessful";
      case NotificationType.paymentFailed:
        return "PaymentFailed";
      case NotificationType.paymentReceived:
        return "PaymentReceived";
      case NotificationType.availableForWithdrawal:
        return "AvailableForWithdrawal";
      case NotificationType.connectAccountSuccess:
        return "ConnectAccountSuccess";
      case NotificationType.connectAccountFailed:
        return "ConnectAccountFailed";
      case NotificationType.withdrawSuccess:
        return "WithdrawSuccess";
      case NotificationType.withdrawFailed:
        return "WithdrawFailed";
      case NotificationType.propertyAdded:
        return "PropertyAdded";
      case NotificationType.propertyEdited:
        return "PropertyEdited";
      case NotificationType.propertyDeleted:
        return "PropertyDeleted";
    }
  }
}
