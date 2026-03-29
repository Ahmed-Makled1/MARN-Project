enum FieldOfStudy {
  unknown,
  engineering,
  medicine,
  business,
  computerScience,
  arts,
  law,
  physics,
  psychology,
  pharmacy,
  other,
}

extension FieldOfStudyX on FieldOfStudy {
  String get value {
    switch (this) {
      case FieldOfStudy.unknown: return "Unknown";
      case FieldOfStudy.engineering: return "Engineering";
      case FieldOfStudy.medicine: return "Medicine";
      case FieldOfStudy.business: return "Business";
      case FieldOfStudy.computerScience: return "ComputerScience";
      case FieldOfStudy.arts: return "Arts";
      case FieldOfStudy.law: return "Law";
      case FieldOfStudy.physics: return "Physics";
      case FieldOfStudy.psychology: return "Psychology";
      case FieldOfStudy.pharmacy: return "Pharmacy";
      case FieldOfStudy.other: return "Other";
    }
  }
}
