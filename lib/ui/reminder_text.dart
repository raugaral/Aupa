import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../domain/app_settings.dart';
import '../domain/reminder.dart';
import '../l10n/app_localizations.dart';

extension ReminderText on Reminder {
  String name(L10n t, AppSettings s) => switch (kind) {
    ReminderKind.stand => s.adjustableDesk ? t.kindStand : t.kindWalk,
    ReminderKind.eyes => t.kindEyes,
    ReminderKind.water => t.kindWater,
    ReminderKind.stretch => t.kindStretch,
    ReminderKind.posture => t.kindPosture,
    ReminderKind.custom => customName ?? t.noteCustom,
  };

  String note(L10n t, AppSettings s) => switch (kind) {
    ReminderKind.stand =>
      s.adjustableDesk ? t.noteStand(s.standMinutes, s.standingCm) : t.noteWalk,
    ReminderKind.eyes => t.noteEyes,
    ReminderKind.water => t.noteWater(s.waterGoal),
    ReminderKind.stretch => t.noteStretch,
    ReminderKind.posture => t.notePosture,
    ReminderKind.custom => t.noteCustom,
  };

  IconData icon(AppSettings s) => switch (kind) {
    ReminderKind.stand =>
      s.adjustableDesk
          ? Icons.table_restaurant_outlined
          : Icons.directions_walk,
    ReminderKind.eyes => Icons.visibility_outlined,
    ReminderKind.water => Icons.water_drop_outlined,
    ReminderKind.stretch => Icons.accessibility_new,
    ReminderKind.posture => Icons.airline_seat_recline_normal,
    ReminderKind.custom => Icons.notifications_none,
  };
}

/// 5:30 PM in English, 17:30 in Spanish and German.
String clockTime(BuildContext context, DateTime at) =>
    DateFormat.jm(Localizations.localeOf(context).languageCode).format(at);

/// Whole minutes until [due], rounded up; zero once it has passed.
int minutesUntil(DateTime due, DateTime now) {
  final seconds = due.difference(now).inSeconds;
  return seconds <= 0 ? 0 : (seconds / 60).ceil();
}

String durationText(L10n t, Duration d) {
  final minutes = d.inMinutes % 60;
  if (d.inHours == 0) return t.durationMin(minutes);
  return minutes == 0
      ? t.durationHour(d.inHours)
      : t.durationHourMin(d.inHours, minutes);
}
