enum NotificationActionType {
  property,
  chatUser,
  editProfile,
  renterDashboard,
  ownerDashboard,
}

extension NotificationActionTypeX on NotificationActionType {
  static NotificationActionType fromString(String name) {
    return NotificationActionType.values.firstWhere((e) => e.value == name);
  }

  String get value {
    switch (this) {
      case NotificationActionType.property:
        return "Property";
      case NotificationActionType.chatUser:
        return "ChatUser";
      case NotificationActionType.editProfile:
        return "EditProfile";
      case NotificationActionType.renterDashboard:
        return "RenterDashboard";
      case NotificationActionType.ownerDashboard:
        return "OwnerDashboard";
    }
  }
}
