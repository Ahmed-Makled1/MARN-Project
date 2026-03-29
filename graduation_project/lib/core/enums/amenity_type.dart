enum AmenityType {
  wifi,
  parking,
  airConditioning,
  heating,
  kitchen,
  washer,
  dryer,
  tv,
  elevator,
  pool,
  gym,
}

extension AmenityTypeX on AmenityType {
  String get value {
    switch (this) {
      case AmenityType.wifi: return "Wifi";
      case AmenityType.parking: return "Parking";
      case AmenityType.airConditioning: return "AirConditioning";
      case AmenityType.heating: return "Heating";
      case AmenityType.kitchen: return "Kitchen";
      case AmenityType.washer: return "Washer";
      case AmenityType.dryer: return "Dryer";
      case AmenityType.tv: return "Tv";
      case AmenityType.elevator: return "Elevator";
      case AmenityType.pool: return "Pool";
      case AmenityType.gym: return "Gym";
    }
  }
}
