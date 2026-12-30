import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:path_provider/path_provider.dart';

import '../domain/app_settings.dart';
import '../domain/health_event.dart';
import '../domain/reminder.dart';

part 'database.g.dart';

// Ids are UUIDs and rows carry `updatedAt`, so that syncing between computers
// can be added later without rebuilding the database.

@UseRowClass(Reminder)
class Reminders extends Table {
  TextColumn get id => text()();
  TextColumn get kind => textEnum<ReminderKind>()();
  TextColumn get customName => text().nullable()();
  IntColumn get intervalMinutes => integer()();
  TextColumn get level => textEnum<NoticeLevel>()();
  BoolColumn get enabled => boolean()();
  IntColumn get sortOrder => integer()();
  DateTimeColumn get nextDueAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@UseRowClass(HealthEvent)
@TableIndex(name: 'events_at', columns: {#at})
class Events extends Table {
  TextColumn get id => text()();
  TextColumn get reminderId => text().nullable()();
  TextColumn get kind => textEnum<ReminderKind>()();
  TextColumn get action => textEnum<EventAction>()();
  DateTimeColumn get at => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

/// A single row, id 1.
@UseRowClass(AppSettings)
class Settings extends Table {
  IntColumn get id => integer().withDefault(const Constant(1))();
  BoolColumn get onboarded => boolean().withDefault(const Constant(false))();
  BoolColumn get adjustableDesk =>
      boolean().withDefault(const Constant(true))();
  IntColumn get sittingCm => integer().withDefault(const Constant(74))();
  IntColumn get standingCm => integer().withDefault(const Constant(112))();
  IntColumn get standMinutes => integer().withDefault(const Constant(30))();
  IntColumn get waterGoal => integer().withDefault(const Constant(8))();
  IntColumn get workStartMinute => integer().withDefault(const Constant(510))();
  IntColumn get workEndMinute => integer().withDefault(const Constant(1050))();
  IntColumn get workDaysMask => integer().withDefault(const Constant(0x1F))();
  BoolColumn get skipWhenAway => boolean().withDefault(const Constant(true))();
  TextColumn get localeCode => text().nullable()();
  DateTimeColumn get mutedUntil => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(tables: [Reminders, Events, Settings])
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  AppDatabase.onDisk()
    : super(
        driftDatabase(
          name: 'aupa',
          native: const DriftNativeOptions(
            databaseDirectory: getApplicationSupportDirectory,
          ),
        ),
      );

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await into(settings).insert(const SettingsCompanion());
      final now = DateTime.now();
      await batch((b) => b.insertAll(reminders, _defaults(now)));
    },
  );

  static List<RemindersCompanion> _defaults(DateTime now) {
    RemindersCompanion row(
      int order,
      ReminderKind kind,
      int minutes,
      NoticeLevel level, {
      bool enabled = true,
    }) => RemindersCompanion.insert(
      id: kind.name,
      kind: kind,
      intervalMinutes: minutes,
      level: level,
      enabled: enabled,
      sortOrder: order,
      updatedAt: now,
    );
    return [
      row(0, ReminderKind.stand, 60, NoticeLevel.card),
      row(1, ReminderKind.eyes, 20, NoticeLevel.fullscreen),
      row(2, ReminderKind.water, 55, NoticeLevel.icon),
      row(3, ReminderKind.stretch, 60, NoticeLevel.card),
      row(4, ReminderKind.posture, 40, NoticeLevel.icon, enabled: false),
    ];
  }
}
