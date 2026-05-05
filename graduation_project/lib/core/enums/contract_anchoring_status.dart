enum ContractAnchoringStatus {
  pending,
  anchored,
  failed,
}

extension ContractAnchoringStatusX on ContractAnchoringStatus {
  String get value {
    switch (this) {
      case ContractAnchoringStatus.pending:
        return "Pending";
      case ContractAnchoringStatus.anchored:
        return "Anchored";
      case ContractAnchoringStatus.failed:
        return "Failed";
    }
  }
}
