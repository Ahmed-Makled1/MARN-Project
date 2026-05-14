enum AccountStatus { unverified, pending, verified, declined, banned }

extension AccountStatusX on AccountStatus {
  static AccountStatus fromString(String value) {
    switch (value) {
      case "Unverified": return AccountStatus.unverified;
      case "Pending": return AccountStatus.pending;
      case "Verified": return AccountStatus.verified;
      case "Declined": return AccountStatus.declined;
      case "Banned": return AccountStatus.banned;
      default: return AccountStatus.unverified;
    }
  }

  static AccountStatus fromInt(int? value) {
    if (value == null || value < 0 || value >= AccountStatus.values.length) {
      return AccountStatus.unverified;
    }
    return AccountStatus.values[value];
  }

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

