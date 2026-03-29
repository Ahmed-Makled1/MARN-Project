enum SleepSchedule { unknown, earlyBird, nightOwl, flexible }

extension SleepScheduleX on SleepSchedule {
  String get value {
    switch (this) {
      case SleepSchedule.unknown: return "Unknown";
      case SleepSchedule.earlyBird: return "EarlyBird";
      case SleepSchedule.nightOwl: return "NightOwl";
      case SleepSchedule.flexible: return "Flexible";
    }
  }
}
