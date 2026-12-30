import 'dart:async';

import 'package:clock/clock.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/database.dart';
import '../data/repositories.dart';
import '../domain/app_settings.dart';
import '../domain/health_event.dart';
import '../domain/reminder.dart';
import '../domain/scheduler.dart';
import 'providers.dart';

/// A reminder that is on screen, or waiting for its turn.
class Notice {
  const Notice(this.reminder, this.level);

  final Reminder reminder;
  final NoticeLevel level;
}

class EngineState {
  const EngineState({this.queue = const [], this.iconPending = const {}});

  /// Cards and screens, one at a time. The first one is showing.
  final List<Notice> queue;

  /// Reminders that only mark the tray icon.
  final Set<String> iconPending;

  Notice? get current => queue.isEmpty ? null : queue.first;
}

final engineProvider = NotifierProvider<ReminderEngine, EngineState>(
  ReminderEngine.new,
);

/// Connects the pure [Scheduler] with the clock, the database and the user's
/// answers.
class ReminderEngine extends Notifier<EngineState> {
  static const scheduler = Scheduler();
  static const _period = Duration(seconds: 5);
  static const _awayAfter = Duration(minutes: 3);

  Timer? _timer;
  bool _busy = false;

  @override
  EngineState build() {
    // Keeps the streams alive while every screen is closed.
    ref.listen(remindersProvider, (_, _) {});
    ref.listen(settingsProvider, (_, _) {});
    ref.listen(todayEventsProvider, (_, _) {});
    ref.onDispose(() => _timer?.cancel());
    return const EngineState();
  }

  void start() {
    _timer ??= Timer.periodic(_period, (_) => tick());
    unawaited(tick());
  }

  Future<void> tick() async {
    ref.read(nowProvider.notifier).refresh();
    final settings = ref.read(settingsProvider).value;
    final reminders = ref.read(remindersProvider).value;
    final events = ref.read(todayEventsProvider).value;
    if (_busy || settings == null || reminders == null || events == null) {
      return;
    }
    if (!settings.onboarded) return;
    _busy = true;
    try {
      final now = clock.now();
      await _startPosture(settings, now);
      final result = scheduler.tick(
        now: now,
        reminders: reminders,
        settings: settings,
        standing: ref.read(summaryProvider).standing,
        away: ref.read(idleTimeProvider).read() >= _awayAfter,
      );
      for (final MapEntry(:key, :value) in result.reschedule.entries) {
        await _reminders.setNextDue(key, value);
      }
      result.fire.forEach(_present);
    } finally {
      _busy = false;
    }
  }

  /// Marks a reminder as done, whether or not it was showing.
  Future<void> complete(Reminder r) async {
    final settings = ref.read(settingsProvider).requireValue;
    final standing = ref.read(summaryProvider).standing;
    final changesPosture =
        r.kind == ReminderKind.stand && settings.adjustableDesk;
    final standsNow = changesPosture && !standing;
    _dismiss(r);
    await _events.log(
      r.kind,
      changesPosture && standing ? EventAction.sat : EventAction.done,
      reminderId: r.id,
    );
    await _reschedule(r, settings, standing: standsNow);
  }

  Future<void> skip(Reminder r) async {
    _dismiss(r);
    await _events.log(r.kind, EventAction.skipped, reminderId: r.id);
    await _reschedule(
      r,
      ref.read(settingsProvider).requireValue,
      standing: ref.read(summaryProvider).standing,
    );
  }

  /// Five more minutes, counted from now or from a due time still to come.
  Future<void> snooze(Reminder r) async {
    final showing =
        state.queue.any((n) => n.reminder.id == r.id) ||
        state.iconPending.contains(r.id);
    _dismiss(r);
    final now = clock.now();
    final due = r.nextDueAt;
    final from = !showing && due != null && due.isAfter(now) ? due : now;
    await _events.log(r.kind, EventAction.snoozed, reminderId: r.id);
    await _reminders.setNextDue(r.id, from.add(Scheduler.snooze));
  }

  /// Opens the full-screen break on demand.
  void openBreak(Reminder r) {
    _dismiss(r);
    state = EngineState(
      queue: [Notice(r, NoticeLevel.fullscreen), ...state.queue],
      iconPending: state.iconPending,
    );
  }

  Future<void> muteForAnHour() async {
    state = const EngineState();
    await ref
        .read(settingsRepositoryProvider)
        .update(
          SettingsCompanion(
            mutedUntil: Value(clock.now().add(const Duration(hours: 1))),
          ),
        );
    await _restart();
  }

  Future<void> unmute() async {
    await ref
        .read(settingsRepositoryProvider)
        .update(const SettingsCompanion(mutedUntil: Value(null)));
    await _restart();
  }

  /// Saves settings that move the due times, and starts every cycle again.
  Future<void> applySettings(SettingsCompanion change) async {
    await ref.read(settingsRepositoryProvider).update(change);
    await _restart();
  }

  ReminderRepository get _reminders => ref.read(reminderRepositoryProvider);
  EventRepository get _events => ref.read(eventRepositoryProvider);

  Future<void> _restart() => _reminders.restartAll();

  /// The first posture of the day is sitting, from when the app first sees the
  /// user at work.
  Future<void> _startPosture(AppSettings settings, DateTime now) async {
    if (!settings.adjustableDesk || !settings.isWorkTime(now)) return;
    if (ref.read(summaryProvider).postureSince != null) return;
    await _events.log(ReminderKind.stand, EventAction.sat);
  }

  void _present(Reminder r) {
    if (r.level == NoticeLevel.icon) {
      state = EngineState(
        queue: state.queue,
        iconPending: {...state.iconPending, r.id},
      );
      return;
    }
    if (state.queue.any((n) => n.reminder.id == r.id)) return;
    state = EngineState(
      queue: [...state.queue, Notice(r, r.level)],
      iconPending: state.iconPending,
    );
  }

  void _dismiss(Reminder r) {
    state = EngineState(
      queue: [
        for (final n in state.queue)
          if (n.reminder.id != r.id) n,
      ],
      iconPending: {...state.iconPending}..remove(r.id),
    );
  }

  Future<void> _reschedule(
    Reminder r,
    AppSettings settings, {
    required bool standing,
  }) => _reminders.setNextDue(
    r.id,
    scheduler.nextDue(r, settings, clock.now(), standing: standing),
  );
}
