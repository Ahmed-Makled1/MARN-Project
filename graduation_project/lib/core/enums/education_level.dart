enum EducationLevel {
  unknown,
  highSchool,
  bachelor,
  master,
  doctorate,
}

extension EducationLevelX on EducationLevel {
  String get value {
    switch (this) {
      case EducationLevel.unknown: return "Unknown";
      case EducationLevel.highSchool: return "HighSchool";
      case EducationLevel.bachelor: return "Bachelor";
      case EducationLevel.master: return "Master";
      case EducationLevel.doctorate: return "Doctorate";
    }
  }
}
