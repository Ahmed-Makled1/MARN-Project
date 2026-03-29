enum PaymentFrequency { oneTime, monthly, quarterly, yearly }

extension PaymentFrequencyX on PaymentFrequency {
  String get value {
    switch (this) {
      case PaymentFrequency.oneTime: return "OneTime";
      case PaymentFrequency.monthly: return "Monthly";
      case PaymentFrequency.quarterly: return "Quarterly";
      case PaymentFrequency.yearly: return "Yearly";
    }
  }
}
