class AppSettings {
  const AppSettings({
    this.onboarded = false,
    this.adjustableDesk = true,
    this.sittingCm = 74,
    this.standingCm = 112,
    this.standMinutes = 30,
    this.waterGoal = 8,
    this.workStartMinute = 8 * 60 + 30,
    this.workEndMinute = 17 * 60 + 30,
    this.workDaysMask = 0x1F,
    this.skipWhenAway = true,
    this.localeCode,
    this.mutedUntil,
  });

  final bool onboarded;
  final bool adjustableDesk;
  final int sittingCm;
  final int standingCm;
  final int standMinutes;
  final int waterGoal;

  /// Minutes since midnight, local time.
  final int workStartMinute;
  final int workEndMinute;

  /// Bit 0 is Monday, bit 6 is Sunday.
  final int workDaysMask;
  final bool skipWhenAway;

  /// `null` follows the system language.
  final String? localeCode;
  final DateTime? mutedUntil;

  bool isWorkday(DateTime day) => workDaysMask & (1 << (day.weekday - 1)) != 0;

  DateTime workStart(DateTime day) =>
      DateTime(day.year, day.month, day.day, 0, workStartMinute);

  DateTime workEnd(DateTime day) =>
      DateTime(day.year, day.month, day.day, 0, workEndMinute);

  bool isWorkTime(DateTime now) =>
      isWorkday(now) &&
      !now.isBefore(workStart(now)) &&
      now.isBefore(workEnd(now));

  bool isMuted(DateTime now) => mutedUntil != null && now.isBefore(mutedUntil!);
}
