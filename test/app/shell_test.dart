import 'dart:ui';

import 'package:aupa/app/providers.dart';
import 'package:aupa/app/reminder_engine.dart';
import 'package:aupa/app/shell.dart';
import 'package:aupa/data/database.dart';
import 'package:aupa/domain/reminder.dart';
import 'package:aupa/platform/app_window.dart';
import 'package:aupa/platform/idle_time.dart';
import 'package:aupa/platform/tray.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

/// Which windows and icons are there when the user closes and opens the app.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late _FakeWindow window;
  late ProviderContainer container;

  Shell shell() => container.read(shellProvider.notifier);
  ReminderEngine engine() => container.read(engineProvider.notifier);
  Future<void> settle() =>
      Future<void>.delayed(const Duration(milliseconds: 200));
  Reminder find(ReminderKind kind) => container
      .read(remindersProvider)
      .requireValue
      .firstWhere((r) => r.kind == kind);

  setUp(() async {
    window = _FakeWindow();
    container =
        ProviderContainer(
            overrides: [
              databaseProvider.overrideWith((ref) {
                final db = AppDatabase(NativeDatabase.memory());
                ref.onDispose(db.close);
                return db;
              }),
              idleTimeProvider.overrideWithValue(const NeverIdle()),
              appWindowProvider.overrideWithValue(window),
              trayProvider.overrideWithValue(_FakeTray()),
            ],
          )
          ..listen(shellProvider, (_, _) {})
          // Paused providers would never load.
          ..listen(engineProvider, (_, _) {});
    await container.read(remindersProvider.future);
    await container.read(settingsProvider.future);
    await container.read(todayEventsProvider.future);
  });
  tearDown(() => container.dispose());

  Future<void> open() async {
    shell().start();
    await settle();
    expect(window.isVisible, isTrue);
  }

  test('at login there is only the tray icon', () async {
    shell().start(hidden: true);
    await settle();
    expect(window.isVisible, isFalse);
    expect(window.isListed, isFalse);

    // Notices come and go without opening the app.
    engine().openBreak(find(ReminderKind.eyes));
    await settle();
    expect(window.isVisible, isTrue);
    await engine().complete(find(ReminderKind.eyes));
    await settle();
    expect(window.isVisible, isFalse);
    expect(window.isListed, isFalse);

    await shell().openMain();
    expect(window.isVisible, isTrue);
    expect(window.isListed, isTrue);
  });

  test('closing leaves only the tray icon, opening brings it back', () async {
    await open();
    expect(window.isListed, isTrue);
    window.close();
    expect(window.isListed, isFalse);
    await shell().openMain();
    expect(window.isListed, isTrue);
    expect(window.isVisible, isTrue);
  });

  test('the panel and a break do not bring the closed app back', () async {
    await open();
    window.close();
    await shell().togglePanel();
    expect(window.isVisible, isTrue);
    expect(window.isListed, isFalse);
    await shell().closePanel();
    expect(window.isVisible, isFalse);

    engine().openBreak(find(ReminderKind.eyes));
    await settle();
    expect(container.read(shellProvider), Surface.screen);
    expect(window.isListed, isFalse);
    await engine().complete(find(ReminderKind.eyes));
    await settle();
    expect(window.isVisible, isFalse);
    expect(window.isListed, isFalse);
  });

  test('opening the app again from the system shows the window', () async {
    await open();
    window.close();
    window.reopen();
    await settle();
    expect(window.isVisible, isTrue);
    expect(window.isListed, isTrue);
  });

  test('opening it during a break waits until the break is over', () async {
    await open();
    window.close();
    engine().openBreak(find(ReminderKind.eyes));
    await settle();
    window.reopen();
    await settle();
    expect(container.read(shellProvider), Surface.screen);
    await engine().complete(find(ReminderKind.eyes));
    await settle();
    expect(container.read(shellProvider), Surface.main);
    expect(window.isVisible, isTrue);
  });
}

class _FakeWindow implements AppWindow {
  late VoidCallback _onHidden;
  late VoidCallback reopen;

  @override
  bool isVisible = false;
  @override
  bool isFocused = false;
  @override
  bool isListed = true;

  void close() {
    hide();
    _onHidden();
  }

  @override
  void start({
    required VoidCallback onBlur,
    required VoidCallback onHidden,
    required VoidCallback onReopen,
  }) {
    _onHidden = onHidden;
    reopen = onReopen;
  }

  @override
  void shape(Surface surface, {Rect? trayIcon}) {}
  @override
  void show({required bool focus}) {
    isVisible = true;
    isFocused = focus;
  }

  @override
  void hide() => isVisible = isFocused = false;
}

class _FakeTray implements Tray {
  @override
  Rect? get bounds => null;
  @override
  void start({
    required VoidCallback onClick,
    required VoidCallback onOpen,
    required VoidCallback onMute,
    required VoidCallback onQuit,
  }) {}
  @override
  void setLabels(TrayLabels labels) {}
  @override
  void setPending(bool pending) {}
}
