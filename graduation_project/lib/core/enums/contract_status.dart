enum ContractStatus { pending, active, cancelled, expired }

extension ContractStatusX on ContractStatus {
  String get value {
    switch (this) {
      case ContractStatus.pending: return "Pending";
      case ContractStatus.active: return "Active";
      case ContractStatus.cancelled: return "Cancelled";
      case ContractStatus.expired: return "Expired";
    }
  }
}
