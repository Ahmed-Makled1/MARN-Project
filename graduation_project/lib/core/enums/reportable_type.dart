enum ReportableType { user, property, message, propertyComment }

extension ReportableTypeX on ReportableType {
  static ReportableType fromInt(int? value) {
    if (value == null || value < 0 || value >= ReportableType.values.length) {
      return ReportableType.user;
    }
    return ReportableType.values[value];
  }

  static ReportableType fromString(String? value) {
    if (value == null) return ReportableType.user;
    return ReportableType.values.firstWhere(
      (e) => e.value.toLowerCase() == value.toLowerCase(),
      orElse: () => ReportableType.user,
    );
  }

  String get value {
    switch (this) {
      case ReportableType.user:
        return "User";
      case ReportableType.property:
        return "Property";
      case ReportableType.message:
        return "Message";
      case ReportableType.propertyComment:
        return "PropertyComment";
    }
  }

  int get id {
    switch (this) {
      case ReportableType.user:
        return 0;
      case ReportableType.property:
        return 1;
      case ReportableType.message:
        return 2;
      case ReportableType.propertyComment:
        return 3;
    }
  }
}
