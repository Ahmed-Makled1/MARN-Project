enum SharingLevel { unknown, low, medium, high }

extension SharingLevelX on SharingLevel {
  String get value {
    switch (this) {
      case SharingLevel.unknown: return "Unknown";
      case SharingLevel.low: return "Low";
      case SharingLevel.medium: return "Medium";
      case SharingLevel.high: return "High";
    }
  }
}
