enum PropertyAvailability {
  available,
  booked,
}

extension PropertyAvailabilityX on PropertyAvailability {
  String get value {
    switch (this) {
      case PropertyAvailability.available:
        return "Available";
      case PropertyAvailability.booked:
        return "Booked";
    }
  }
}
