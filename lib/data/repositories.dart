import 'package:clock/clock.dart';
import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../domain/app_settings.dart';
import '../domain/health_event.dart';
import '../domain/reminder.dart';
import 'database.dart';

const _uuid = Uuid();

class ReminderRepository {
  ReminderRepository(this._db);
  final AppDatabase _db;

  Stream<List<Reminder>> watchAll() => (_db.select(
    _db.reminders,
  )..orderBy([(r) => OrderingTerm(expression: r.sortOrder)])).watch();

  Future<void> addCustom(String name, {required int sortOrder}) => _db
      .into(_db.reminders)
      .insert(
        RemindersCompanion.insert(
          id: _uuid.v4(),
          kind: ReminderKind.custom,
          customName: Value(name),
          intervalMinutes: 60,
          level: NoticeLevel.card,
          enabled: true,
          sortOrder: sortOrder,
          updatedAt: clock.now(),
        ),
      );

  Future<void> remove(String id) =>
      (_db.delete(_db.reminders)..where((r) => r.id.equals(id))).go();

  Future<void> setNextDue(String id, DateTime? at) =>
      _update(id, RemindersCompanion(nextDueAt: Value(at)));

  /// Changing how often a reminder runs, or switching it on, starts its cycle
  /// again: the engine fills in the empty due time on its next tick.
  Future<void> configure(
    String id, {
    int? intervalMinutes,
    NoticeLevel? level,
    bool? enabled,
  }) => _update(
    id,
    RemindersCompanion(
      intervalMinutes: Value.absentIfNull(intervalMinutes),
      level: Value.absentIfNull(level),
      enabled: Value.absentIfNull(enabled),
      nextDueAt: intervalMinutes != null || enabled != null
          ? const Value(null)
          : const Value.absent(),
    ),
  );

  Future<void> restartAll() => _db
      .update(_db.reminders)
      .write(const RemindersCompanion(nextDueAt: Value(null)));

  Future<void> _update(String id, RemindersCompanion change) =>
      (_db.update(_db.reminders)..where((r) => r.id.equals(id))).write(
        change.copyWith(updatedAt: Value(clock.now())),
      );
}

class EventRepository {
  EventRepository(this._db);
  final AppDatabase _db;

  Stream<List<HealthEvent>> watchDay(DateTime day) {
    final from = DateTime(day.year, day.month, day.day);
    final to = DateTime(day.year, day.month, day.day + 1);
    return (_db.select(_db.events)
          ..where(
            (e) =>
                e.at.isBiggerOrEqualValue(from) & e.at.isSmallerThanValue(to),
          )
          ..orderBy([(e) => OrderingTerm(expression: e.at)]))
        .watch();
  }

  Future<void> log(
    ReminderKind kind,
    EventAction action, {
    String? reminderId,
  }) => _db
      .into(_db.events)
      .insert(
        EventsCompanion.insert(
          id: _uuid.v4(),
          reminderId: Value(reminderId),
          kind: kind,
          action: action,
          at: clock.now(),
        ),
      );
}

class SettingsRepository {
  SettingsRepository(this._db);
  final AppDatabase _db;

  Stream<AppSettings> watch() => _db.select(_db.settings).watchSingle();

  Future<void> update(SettingsCompanion change) =>
      _db.update(_db.settings).write(change);
}
