enum AccountStatus { unverified, pending, verified, declined, banned }

extension AccountStatusX on AccountStatus {
  String get value {
    switch (this) {
      case AccountStatus.unverified:
        return "Unverified";
      case AccountStatus.pending:
        return "Pending";
      case AccountStatus.verified:
        return "Verified";
      case AccountStatus.declined:
        return "Declined";
      case AccountStatus.banned:
        return "Banned";
    }
  }
}
