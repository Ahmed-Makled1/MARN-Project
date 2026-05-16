enum RentalUnit { daily, monthly, yearly }

extension RentalUnitX on RentalUnit {
  static RentalUnit fromInt(int? value) {
    if (value == null || value < 0 || value >= RentalUnit.values.length) {
      return RentalUnit.monthly;
    }
    return RentalUnit.values[value];
  }

  static RentalUnit fromString(String? value) {
    if (value == null) return RentalUnit.monthly;
    return RentalUnit.values.firstWhere(
      (e) => e.value.toLowerCase() == value.toLowerCase(),
      orElse: () => RentalUnit.monthly,
    );
  }

  String get value {
    switch (this) {
      case RentalUnit.daily:
        return "Daily";
      case RentalUnit.monthly:
        return "Monthly";
      case RentalUnit.yearly:
        return "Yearly";
    }
  }
}
