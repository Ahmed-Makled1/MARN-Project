enum ReportableType { chatRoom, property, review }

extension ReportableTypeX on ReportableType {
  String get value {
    switch (this) {
      case ReportableType.chatRoom: return "ChatRoom";
      case ReportableType.property: return "Property";
      case ReportableType.review: return "Review";
    }
  }
}
