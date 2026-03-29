enum ReportStatus { inReview, resolved, rejected }

extension ReportStatusX on ReportStatus {
  String get value {
    switch (this) {
      case ReportStatus.inReview: return "InReview";
      case ReportStatus.resolved: return "Resolved";
      case ReportStatus.rejected: return "Rejected";
    }
  }
}
