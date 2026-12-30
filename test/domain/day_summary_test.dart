import 'package:aupa/domain/day_summary.dart';
import 'package:aupa/domain/health_event.dart';
import 'package:aupa/domain/reminder.dart';
import 'package:flutter_test/flutter_test.dart';

DateTime at(int hour, [int minute = 0]) => DateTime(2026, 1, 5, hour, minute);

HealthEvent event(ReminderKind kind, EventAction action, DateTime at) =>
    HealthEvent(id: '$at$kind', kind: kind, action: action, at: at);

void main() {
  const stand = ReminderKind.stand;

  test('an empty day has nothing in it', () {
    final day = DaySummary.of(const [], at(9));
    expect(day.segments, isEmpty);
    expect(day.postureSince, isNull);
    expect(day.standingTime, Duration.zero);
  });

  test('adds up standing time, including the current stretch', () {
    final day = DaySummary.of([
      event(stand, EventAction.sat, at(8, 30)),
      event(stand, EventAction.done, at(10)),
      event(stand, EventAction.sat, at(10, 30)),
      event(stand, EventAction.done, at(11)),
    ], at(11, 20));
    expect(day.standing, isTrue);
    expect(day.postureSince, at(11));
    expect(day.standingTime, const Duration(minutes: 50));
    expect(day.segments, hasLength(4));
  });

  test('skipping or saying the same twice does not change the posture', () {
    final day = DaySummary.of([
      event(stand, EventAction.sat, at(9)),
      event(stand, EventAction.skipped, at(10)),
      event(stand, EventAction.sat, at(10, 5)),
    ], at(11));
    expect(day.standing, isFalse);
    expect(day.postureSince, at(9));
  });

  test('counts only what was done', () {
    final day = DaySummary.of([
      event(ReminderKind.water, EventAction.done, at(9)),
      event(ReminderKind.water, EventAction.skipped, at(10)),
      event(ReminderKind.water, EventAction.done, at(11)),
    ], at(12));
    expect(day.count(ReminderKind.water), 2);
  });

  test('with a fixed desk, a finished stand reminder is a walk', () {
    final day = DaySummary.of(
      [event(stand, EventAction.done, at(9))],
      at(10),
      adjustableDesk: false,
    );
    expect(day.count(stand), 1);
    expect(day.segments, isEmpty);
  });
}
