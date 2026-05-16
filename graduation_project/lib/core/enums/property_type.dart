enum PropertyType { apartment, house, room, villa, studio, sharedRoom }

extension PropertyTypeX on PropertyType {
  static PropertyType fromInt(int? value) {
    if (value == null || value < 0 || value >= PropertyType.values.length) {
      return PropertyType.apartment;
    }
    return PropertyType.values[value];
  }

  static PropertyType fromString(String? value) {
    if (value == null) return PropertyType.apartment;
    return PropertyType.values.firstWhere(
      (e) => e.value.toLowerCase() == value.toLowerCase(),
      orElse: () => PropertyType.apartment,
    );
  }

  String get value {
    switch (this) {
      case PropertyType.apartment:
        return "Apartment";
      case PropertyType.house:
        return "House";
      case PropertyType.room:
        return "Room";
      case PropertyType.villa:
        return "Villa";
      case PropertyType.studio:
        return "Studio";
      case PropertyType.sharedRoom:
        return "SharedRoom";
    }
  }
}
