enum RentalTransactionStatus {
  initiated,
  paid,
  contractGenerated,
  pendingAnchoring,
  expired,
  anchored,
  failed,
}

extension RentalTransactionStatusX on RentalTransactionStatus {
  String get value {
    switch (this) {
      case RentalTransactionStatus.initiated:
        return "Initiated";
      case RentalTransactionStatus.paid:
        return "Paid";
      case RentalTransactionStatus.contractGenerated:
        return "ContractGenerated";
      case RentalTransactionStatus.pendingAnchoring:
        return "PendingAnchoring";
      case RentalTransactionStatus.expired:
        return "Expired";
      case RentalTransactionStatus.anchored:
        return "Anchored";
      case RentalTransactionStatus.failed:
        return "Failed";
    }
  }
}
