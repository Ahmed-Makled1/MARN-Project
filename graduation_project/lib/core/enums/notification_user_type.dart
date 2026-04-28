enum NotificationUserType { general, renter, owner }

extension NotificationUserTypeX on NotificationUserType {
  String get value {
    switch (this) {
      case NotificationUserType.general:
        return "General";
      case NotificationUserType.renter:
        return "Renter";
      case NotificationUserType.owner:
        return "Owner";
    }
  }
}
