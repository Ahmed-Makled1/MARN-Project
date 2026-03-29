enum GuestsFrequency { unknown, never, rarely, sometimes, often }

extension GuestsFrequencyX on GuestsFrequency {
  String get value {
    switch (this) {
      case GuestsFrequency.unknown: return "Unknown";
      case GuestsFrequency.never: return "Never";
      case GuestsFrequency.rarely: return "Rarely";
      case GuestsFrequency.sometimes: return "Sometimes";
      case GuestsFrequency.often: return "Often";
    }
  }
}
