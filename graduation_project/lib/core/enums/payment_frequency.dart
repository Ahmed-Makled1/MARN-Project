enum PaymentFrequency { oneTime, monthly, quarterly, yearly }

extension PaymentFrequencyX on PaymentFrequency {
  static PaymentFrequency fromString(String value) {
    switch (value) {
      case "OneTime": return PaymentFrequency.oneTime;
      case "Monthly": return PaymentFrequency.monthly;
      case "Quarterly": return PaymentFrequency.quarterly;
      case "Yearly": return PaymentFrequency.yearly;
      default: return PaymentFrequency.monthly;
    }
  }

  static PaymentFrequency fromInt(int? value) {
    if (value == null || value < 0 || value >= PaymentFrequency.values.length) {
      return PaymentFrequency.monthly;
    }
    return PaymentFrequency.values[value];
  }

  String get value {
    switch (this) {
      case PaymentFrequency.oneTime: return "OneTime";
      case PaymentFrequency.monthly: return "Monthly";
      case PaymentFrequency.quarterly: return "Quarterly";
      case PaymentFrequency.yearly: return "Yearly";
    }
  }
}

