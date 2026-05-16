enum PropertyStatus { pending, verified, declined }

extension PropertyStatusX on PropertyStatus {
  static PropertyStatus fromInt(int? value) {
    if (value == null || value < 0 || value >= PropertyStatus.values.length) {
      return PropertyStatus.pending;
    }
    return PropertyStatus.values[value];
  }

  static PropertyStatus fromString(String? value) {
    if (value == null) return PropertyStatus.pending;
    return PropertyStatus.values.firstWhere(
      (e) => e.value.toLowerCase() == value.toLowerCase(),
      orElse: () => PropertyStatus.pending,
    );
  }

  String get value {
    switch (this) {
      case PropertyStatus.pending:
        return "Pending";
      case PropertyStatus.verified:
        return "Verified";
      case PropertyStatus.declined:
        return "Declined";
    }
  }
}
