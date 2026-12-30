import 'app_settings.dart';
import 'reminder.dart';

/// What the engine has to do after one tick.
class TickResult {
  const TickResult({this.fire = const [], this.reschedule = const {}});

  /// Reminders to show now, in order.
  final List<Reminder> fire;

  /// New due times by reminder id.
  final Map<String, DateTime> reschedule;
}

/// Decides when each reminder fires. Pure Dart: it never reads the clock, so
/// every rule can be tested with plain dates.
class Scheduler {
  const Scheduler();

  /// A reminder that is later than this was not missed at the desk: the
  /// computer slept or the app was closed. It starts over instead of firing.
  static const staleAfter = Duration(minutes: 10);
  static const snooze = Duration(minutes: 5);
  static const _shortestSit = Duration(minutes: 10);

  TickResult tick({
    required DateTime now,
    required List<Reminder> reminders,
    required AppSettings settings,
    required bool standing,
    required bool away,
  }) {
    final fire = <Reminder>[];
    final reschedule = <String, DateTime>{};
    final quiet =
        settings.isMuted(now) ||
        !settings.isWorkTime(now) ||
        (away && settings.skipWhenAway);

    for (final r in reminders) {
      if (!r.enabled) continue;
      final due = r.nextDueAt;
      if (due == null) {
        reschedule[r.id] = nextDue(r, settings, now, standing: standing);
        continue;
      }
      if (now.isBefore(due)) continue;
      if (!quiet && now.difference(due) <= staleAfter) fire.add(r);
      // Always move on. If the user ignores the notice it simply comes back
      // one interval later, and answering it overrides this time.
      reschedule[r.id] = nextDue(r, settings, now, standing: standing);
    }
    return TickResult(fire: fire, reschedule: reschedule);
  }

  /// When [r] is due if its cycle starts at [from].
  DateTime nextDue(
    Reminder r,
    AppSettings settings,
    DateTime from, {
    bool standing = false,
  }) {
    final wait = _wait(r, settings, standing: standing);
    final muted = settings.mutedUntil;
    final start = muted != null && muted.isAfter(from) ? muted : from;
    if (settings.isWorkTime(start)) {
      final due = start.add(wait);
      if (due.isBefore(settings.workEnd(start))) return due;
      // Nobody has to stand until tomorrow: the day ends standing.
      if (standing && r.kind == ReminderKind.stand && settings.adjustableDesk) {
        return settings.workEnd(start);
      }
    }
    return _nextWorkStart(settings, start).add(wait);
  }

  /// Future standing blocks for the rest of the day.
  List<(DateTime, DateTime)> plannedStands({
    required DateTime now,
    required Reminder stand,
    required AppSettings settings,
    required bool standing,
  }) {
    final due = stand.nextDueAt;
    if (!settings.adjustableDesk || !stand.enabled || due == null) return [];
    final end = settings.workEnd(now);
    final up = Duration(minutes: settings.standMinutes);
    final down = _wait(stand, settings, standing: false);
    final blocks = <(DateTime, DateTime)>[];
    // While standing, the due time is when to sit, so the next block starts
    // one sitting period later.
    var start = standing ? due.add(down) : due;
    if (standing && due.isAfter(now)) blocks.add((now, due));
    while (start.isBefore(end)) {
      final stop = start.add(up);
      blocks.add((start, stop.isAfter(end) ? end : stop));
      start = stop.add(down);
    }
    return blocks;
  }

  /// "Every 60 min" means from one stand to the next, so the sitting part is
  /// what is left after standing.
  Duration _wait(Reminder r, AppSettings s, {required bool standing}) {
    if (r.kind != ReminderKind.stand || !s.adjustableDesk) return r.interval;
    final up = Duration(minutes: s.standMinutes);
    if (standing) return up;
    final sit = r.interval - up;
    return sit < _shortestSit ? _shortestSit : sit;
  }

  DateTime _nextWorkStart(AppSettings s, DateTime from) {
    for (var i = 0; i <= 7; i++) {
      final day = DateTime(from.year, from.month, from.day + i);
      final start = s.workStart(day);
      if (s.isWorkday(day) && start.isAfter(from)) return start;
    }
    // No working days selected: look again in a week.
    return from.add(const Duration(days: 7));
  }
}
