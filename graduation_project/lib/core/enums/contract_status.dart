enum ContractStatus { pending, active, cancelled, expired }

extension ContractStatusX on ContractStatus {
  static ContractStatus fromString(String value) {
    switch (value) {
      case "Pending": return ContractStatus.pending;
      case "Active": return ContractStatus.active;
      case "Cancelled": return ContractStatus.cancelled;
      case "Expired": return ContractStatus.expired;
      default: return ContractStatus.pending;
    }
  }

  static ContractStatus fromInt(int? value) {
    if (value == null || value < 0 || value >= ContractStatus.values.length) {
      return ContractStatus.pending;
    }
    return ContractStatus.values[value];
  }

  String get value {
    switch (this) {
      case ContractStatus.pending: return "Pending";
      case ContractStatus.active: return "Active";
      case ContractStatus.cancelled: return "Cancelled";
      case ContractStatus.expired: return "Expired";
    }
  }
}

