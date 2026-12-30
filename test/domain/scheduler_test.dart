import 'package:aupa/domain/app_settings.dart';
import 'package:aupa/domain/reminder.dart';
import 'package:aupa/domain/scheduler.dart';
import 'package:flutter_test/flutter_test.dart';

// 5 January 2026 is a Monday. Working hours are 8:30 to 17:30.
DateTime at(int hour, [int minute = 0, int day = 5]) =>
    DateTime(2026, 1, day, hour, minute);

Reminder reminder(
  ReminderKind kind, {
  int every = 60,
  DateTime? due,
  bool enabled = true,
}) => Reminder(
  id: kind.name,
  kind: kind,
  intervalMinutes: every,
  level: NoticeLevel.card,
  enabled: enabled,
  sortOrder: 0,
  nextDueAt: due,
);

void main() {
  const scheduler = Scheduler();
  const settings = AppSettings();

  TickResult tick(
    DateTime now,
    Reminder r, {
    AppSettings settings = settings,
    bool away = false,
    bool standing = false,
  }) => scheduler.tick(
    now: now,
    reminders: [r],
    settings: settings,
    standing: standing,
    away: away,
  );

  test('fires once when due and moves on by itself', () {
    final water = reminder(ReminderKind.water, every: 55, due: at(10));
    expect(tick(at(9, 59), water).fire, isEmpty);
    final result = tick(at(10), water);
    expect(result.fire, [water]);
    expect(result.reschedule['water'], at(10, 55));
  });

  test('a disabled reminder never fires', () {
    final off = reminder(ReminderKind.water, due: at(10), enabled: false);
    final result = tick(at(10), off);
    expect(result.fire, isEmpty);
    expect(result.reschedule, isEmpty);
  });

  test('after the laptop sleeps, old reminders start over', () {
    final water = reminder(ReminderKind.water, every: 55, due: at(10));
    final result = tick(at(13), water);
    expect(result.fire, isEmpty);
    expect(result.reschedule['water'], at(13, 55));
  });

  test('stays quiet while the user is away, if they want that', () {
    final water = reminder(ReminderKind.water, due: at(10));
    expect(tick(at(10), water, away: true).fire, isEmpty);
    const always = AppSettings(skipWhenAway: false);
    expect(tick(at(10), water, away: true, settings: always).fire, [water]);
  });

  test('muting waits for the end of the mute', () {
    final water = reminder(ReminderKind.water, every: 55, due: at(10));
    final muted = AppSettings(mutedUntil: at(10, 30));
    final result = tick(at(10), water, settings: muted);
    expect(result.fire, isEmpty);
    expect(result.reschedule['water'], at(11, 25));
  });

  group('working hours', () {
    test('a cycle that would end after work moves to the next morning', () {
      final water = reminder(ReminderKind.water, every: 55);
      expect(scheduler.nextDue(water, settings, at(17)), at(9, 25, 6));
    });

    test('Friday evening moves to Monday', () {
      final water = reminder(ReminderKind.water, every: 55);
      expect(scheduler.nextDue(water, settings, at(17, 0, 9)), at(9, 25, 12));
    });

    test('before work starts, the first one is one interval into the day', () {
      final water = reminder(ReminderKind.water, every: 55);
      expect(scheduler.nextDue(water, settings, at(7)), at(9, 25));
    });

    test('nothing fires outside them', () {
      final water = reminder(ReminderKind.water, due: at(20));
      expect(tick(at(20), water).fire, isEmpty);
    });

    test('no working days does not loop forever', () {
      const never = AppSettings(workDaysMask: 0);
      final water = reminder(ReminderKind.water);
      expect(
        scheduler.nextDue(water, never, at(10)).isAfter(at(10, 0, 11)),
        isTrue,
      );
    });
  });

  group('standing', () {
    final stand = reminder(ReminderKind.stand);

    test('every 60 min with 30 standing means 30 sitting', () {
      expect(scheduler.nextDue(stand, settings, at(10)), at(10, 30));
      expect(
        scheduler.nextDue(stand, settings, at(10, 30), standing: true),
        at(11),
      );
    });

    test('the day can end standing, but it does not go on tomorrow', () {
      expect(
        scheduler.nextDue(stand, settings, at(17, 10), standing: true),
        at(17, 30),
      );
      expect(scheduler.nextDue(stand, settings, at(17, 10)), at(9, 0, 6));
    });

    test('a fixed desk uses the whole interval', () {
      const fixed = AppSettings(adjustableDesk: false);
      expect(scheduler.nextDue(stand, fixed, at(10)), at(11));
    });

    test('never asks to sit for less than 10 minutes', () {
      const long = AppSettings(standMinutes: 60);
      expect(scheduler.nextDue(stand, long, at(10)), at(10, 10));
    });

    test('plans the rest of the day', () {
      final next = reminder(ReminderKind.stand, due: at(16));
      List<(DateTime, DateTime)> plan({required bool standing}) =>
          scheduler.plannedStands(
            now: at(15, 45),
            stand: next,
            settings: settings,
            standing: standing,
          );
      expect(plan(standing: false), [
        (at(16), at(16, 30)),
        (at(17), at(17, 30)),
      ]);
      expect(plan(standing: true), [
        (at(15, 45), at(16)),
        (at(16, 30), at(17)),
      ]);
    });
  });
}
