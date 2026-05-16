enum AmenityType {
  wifi,
  parking,
  airConditioning,
  heating,
  washer,
  dryer,
  gym,
  pool,
  dishwasher,
  microwave,
  refrigerator,
  balcony,
  hardwoodFloors,
  storageSpace,
  securitySystem,
  elevator,
  kitchen,
  tv,
}

extension AmenityTypeX on AmenityType {
  static AmenityType fromInt(int? value) {
    if (value == null || value < 0 || value >= AmenityType.values.length) {
      return AmenityType.wifi; // Default fallback
    }
    return AmenityType.values[value];
  }

  static AmenityType fromString(String? value) {
    if (value == null) return AmenityType.wifi;
    return AmenityType.values.firstWhere(
      (e) => e.value.toLowerCase() == value.toLowerCase(),
      orElse: () => AmenityType.wifi,
    );
  }

  String get value {
    switch (this) {
      case AmenityType.wifi:
        return "Wifi";
      case AmenityType.parking:
        return "Parking";
      case AmenityType.airConditioning:
        return "AirConditioning";
      case AmenityType.heating:
        return "Heating";
      case AmenityType.kitchen:
        return "Kitchen";
      case AmenityType.washer:
        return "Washer";
      case AmenityType.dryer:
        return "Dryer";
      case AmenityType.tv:
        return "Tv";
      case AmenityType.elevator:
        return "Elevator";
      case AmenityType.pool:
        return "Pool";
      case AmenityType.gym:
        return "Gym";
      case AmenityType.dishwasher:
        return "Dishwasher";
      case AmenityType.microwave:
        return "Microwave";
      case AmenityType.refrigerator:
        return "Refrigerator";
      case AmenityType.balcony:
        return "Balcony";
      case AmenityType.hardwoodFloors:
        return "HardwoodFloors";
      case AmenityType.storageSpace:
        return "StorageSpace";
      case AmenityType.securitySystem:
        return "SecuritySystem";
    }
  }
}
