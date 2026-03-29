enum WorkSchedule {
  unknown,
  notWorking,
  dayShift,
  nightShift,
  mixed,
  remote,
}

extension WorkScheduleX on WorkSchedule {
  String get value {
    switch (this) {
      case WorkSchedule.unknown: return "Unknown";
      case WorkSchedule.notWorking: return "NotWorking";
      case WorkSchedule.dayShift: return "DayShift";
      case WorkSchedule.nightShift: return "NightShift";
      case WorkSchedule.mixed: return "Mixed";
      case WorkSchedule.remote: return "Remote";
    }
  }
}
