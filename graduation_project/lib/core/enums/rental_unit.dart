enum RentalUnit { daily, monthly, yearly }

extension RentalUnitX on RentalUnit {
  String get value {
    switch (this) {
      case RentalUnit.daily: return "Daily";
      case RentalUnit.monthly: return "Monthly";
      case RentalUnit.yearly: return "Yearly";
    }
  }
}
