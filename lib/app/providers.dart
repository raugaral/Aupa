import 'package:clock/clock.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/database.dart';
import '../data/repositories.dart';
import '../domain/app_settings.dart';
import '../domain/day_summary.dart';
import '../domain/health_event.dart';
import '../domain/reminder.dart';
import '../platform/app_window.dart';
import '../platform/idle_time.dart';
import '../platform/login_item.dart';
import '../platform/tray.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase.onDisk();
  ref.onDispose(db.close);
  return db;
});

final reminderRepositoryProvider = Provider(
  (ref) => ReminderRepository(ref.watch(databaseProvider)),
);
final eventRepositoryProvider = Provider(
  (ref) => EventRepository(ref.watch(databaseProvider)),
);
final settingsRepositoryProvider = Provider(
  (ref) => SettingsRepository(ref.watch(databaseProvider)),
);

final idleTimeProvider = Provider<IdleTime>((ref) => IdleTime.system());
final loginItemProvider = Provider((ref) => const LoginItem());
final appWindowProvider = Provider<AppWindow>((ref) => NativeAppWindow());
final trayProvider = Provider((ref) => Tray());

final remindersProvider = StreamProvider<List<Reminder>>(
  (ref) => ref.watch(reminderRepositoryProvider).watchAll(),
);
final settingsProvider = StreamProvider<AppSettings>(
  (ref) => ref.watch(settingsRepositoryProvider).watch(),
);

/// The time the UI shows. The engine moves it on every tick.
final nowProvider = NotifierProvider<NowNotifier, DateTime>(NowNotifier.new);

class NowNotifier extends Notifier<DateTime> {
  @override
  DateTime build() => clock.now();

  void refresh() => state = clock.now();
}

final _todayProvider = Provider((ref) {
  final now = ref.watch(nowProvider);
  return DateTime(now.year, now.month, now.day);
});

final todayEventsProvider = StreamProvider<List<HealthEvent>>(
  (ref) =>
      ref.watch(eventRepositoryProvider).watchDay(ref.watch(_todayProvider)),
);

final summaryProvider = Provider<DaySummary>(
  (ref) => DaySummary.of(
    ref.watch(todayEventsProvider).value ?? const [],
    ref.watch(nowProvider),
    adjustableDesk: ref.watch(settingsProvider).value?.adjustableDesk ?? true,
  ),
);
