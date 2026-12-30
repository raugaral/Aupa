import 'package:aupa/app/providers.dart';
import 'package:aupa/app/reminder_engine.dart';
import 'package:aupa/data/database.dart';
import 'package:aupa/domain/health_event.dart';
import 'package:aupa/domain/reminder.dart';
import 'package:aupa/platform/idle_time.dart';
import 'package:clock/clock.dart';
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

/// The engine with a real database in memory and a clock we move by hand.
void main() {
  late ProviderContainer container;
  late DateTime now;

  ReminderEngine engine() => container.read(engineProvider.notifier);
  EngineState state() => container.read(engineProvider);

  Reminder find(ReminderKind kind) => container
      .read(remindersProvider)
      .requireValue
      .firstWhere((r) => r.kind == kind);

  /// Lets the database streams deliver.
  Future<void> settle() =>
      Future<void>.delayed(const Duration(milliseconds: 40));

  Future<void> moveTo(int hour, int minute) async {
    now = DateTime(2026, 1, 5, hour, minute);
    await withClock(Clock(() => now), engine().tick);
    await settle();
  }

  Future<void> act(Future<void> Function() body) async {
    await withClock(Clock(() => now), body);
    await settle();
  }

  setUp(() async {
    now = DateTime(2026, 1, 5, 9);
    container = ProviderContainer(
      overrides: [
        databaseProvider.overrideWith((ref) {
          final db = AppDatabase(NativeDatabase.memory());
          ref.onDispose(db.close);
          return db;
        }),
        idleTimeProvider.overrideWithValue(const NeverIdle()),
      ],
    );
    withClock(Clock(() => now), () => container.read(nowProvider));
    container.listen(engineProvider, (_, _) {});
    await container.read(remindersProvider.future);
    await container.read(settingsProvider.future);
    await container.read(todayEventsProvider.future);
  });
  tearDown(() => container.dispose());

  Future<void> onboard() => act(
    () =>
        engine().applySettings(const SettingsCompanion(onboarded: Value(true))),
  );

  test('does nothing before the first run is finished', () async {
    await moveTo(9, 0);
    expect(find(ReminderKind.water).nextDueAt, isNull);
  });

  test('a day: sit, get a card, stand, get asked to sit', () async {
    await onboard();
    await moveTo(9, 0);
    expect(find(ReminderKind.stand).nextDueAt, DateTime(2026, 1, 5, 9, 30));
    expect(container.read(summaryProvider).standing, isFalse);

    await moveTo(9, 20);
    expect(state().current!.level, NoticeLevel.fullscreen);
    await act(() => engine().complete(state().current!.reminder));
    expect(state().current, isNull);

    await moveTo(9, 30);
    expect(state().current!.reminder.kind, ReminderKind.stand);
    await act(() => engine().complete(state().current!.reminder));
    expect(container.read(summaryProvider).standing, isTrue);
    expect(find(ReminderKind.stand).nextDueAt, DateTime(2026, 1, 5, 10));
  });

  test('water only marks the icon, and drinking clears it', () async {
    await onboard();
    await moveTo(9, 0);
    await moveTo(9, 55);
    expect(state().iconPending, {'water'});
    await act(() => engine().complete(find(ReminderKind.water)));
    expect(state().iconPending, isEmpty);
    expect(container.read(summaryProvider).count(ReminderKind.water), 1);
    expect(find(ReminderKind.water).nextDueAt, DateTime(2026, 1, 5, 10, 50));
  });

  test('snooze comes back in 5 minutes, skip in a whole cycle', () async {
    await onboard();
    await moveTo(9, 0);
    await moveTo(9, 30);
    final stand = state().queue
        .firstWhere((n) => n.reminder.kind == ReminderKind.stand)
        .reminder;
    await act(() => engine().snooze(stand));
    expect(find(ReminderKind.stand).nextDueAt, DateTime(2026, 1, 5, 9, 35));
    await act(() => engine().skip(stand));
    expect(find(ReminderKind.stand).nextDueAt, DateTime(2026, 1, 5, 10));
    final events = container.read(todayEventsProvider).requireValue;
    expect(events.map((e) => e.action), [
      EventAction.sat,
      EventAction.snoozed,
      EventAction.skipped,
    ]);
  });

  test('adding 5 minutes early counts from the due time', () async {
    await onboard();
    await moveTo(9, 0);
    await act(() => engine().snooze(find(ReminderKind.stand)));
    expect(find(ReminderKind.stand).nextDueAt, DateTime(2026, 1, 5, 9, 35));
  });

  test('muting clears what is waiting and stays quiet for an hour', () async {
    await onboard();
    await moveTo(9, 0);
    await moveTo(9, 20);
    await act(engine().muteForAnHour);
    expect(state().current, isNull);
    await moveTo(9, 50);
    expect(state().current, isNull);
    expect(find(ReminderKind.eyes).nextDueAt, DateTime(2026, 1, 5, 10, 40));
  });

  test('changing the frequency starts the cycle again', () async {
    await onboard();
    await moveTo(9, 0);
    await moveTo(9, 10);
    await act(
      () => container
          .read(reminderRepositoryProvider)
          .configure('water', intervalMinutes: 30),
    );
    await moveTo(9, 11);
    expect(find(ReminderKind.water).nextDueAt, DateTime(2026, 1, 5, 9, 41));
  });
}
