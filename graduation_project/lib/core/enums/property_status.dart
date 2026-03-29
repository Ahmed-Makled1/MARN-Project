enum PropertyStatus { pending, verified, declined }

extension PropertyStatusX on PropertyStatus {
  String get value {
    switch (this) {
      case PropertyStatus.pending: return "Pending";
      case PropertyStatus.verified: return "Verified";
      case PropertyStatus.declined: return "Declined";
    }
  }
}
