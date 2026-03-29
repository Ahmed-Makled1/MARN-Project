enum Gender { unknown, male, female }

extension GenderX on Gender {
  String get value {
    switch (this) {
      case Gender.male:
        return "Male";
      case Gender.female:
        return "Female";
      case Gender.unknown:
        return "Unknown";
    }
  }
}
