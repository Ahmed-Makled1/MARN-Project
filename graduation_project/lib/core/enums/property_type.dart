enum PropertyType {
  apartment,
  house,
  room,
  villa,
  studio,
  sharedRoom,
}

extension PropertyTypeX on PropertyType {
  String get value {
    switch (this) {
      case PropertyType.apartment: return "Apartment";
      case PropertyType.house: return "House";
      case PropertyType.room: return "Room";
      case PropertyType.villa: return "Villa";
      case PropertyType.studio: return "Studio";
      case PropertyType.sharedRoom: return "SharedRoom";
    }
  }
}
