enum UserActivityType {
  login,
  logout,
  createdProperty,
  updatedProperty,
  deletedProperty,
  createdBookingRequest,
  updatedBookingRequest,
  createdContract,
  paymentMade,
  viewedProperty,
  other,
}

extension UserActivityTypeX on UserActivityType {
  String get value {
    switch (this) {
      case UserActivityType.login:
        return "Login";
      case UserActivityType.logout:
        return "Logout";
      case UserActivityType.createdProperty:
        return "CreatedProperty";
      case UserActivityType.updatedProperty:
        return "UpdatedProperty";
      case UserActivityType.deletedProperty:
        return "DeletedProperty";
      case UserActivityType.createdBookingRequest:
        return "CreatedBookingRequest";
      case UserActivityType.updatedBookingRequest:
        return "UpdatedBookingRequest";
      case UserActivityType.createdContract:
        return "CreatedContract";
      case UserActivityType.paymentMade:
        return "PaymentMade";
      case UserActivityType.viewedProperty:
        return "ViewedProperty";
      case UserActivityType.other:
        return "Other";
    }
  }
}
