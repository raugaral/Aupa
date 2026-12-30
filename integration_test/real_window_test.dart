import 'dart:io';
import 'dart:ui' as ui;

import 'package:aupa/app/aupa_app.dart';
import 'package:aupa/app/providers.dart';
import 'package:aupa/app/reminder_engine.dart';
import 'package:aupa/app/shell.dart';
import 'package:aupa/data/database.dart';
import 'package:aupa/domain/reminder.dart';
import 'package:aupa/features/eye_break/break_screen.dart';
import 'package:aupa/features/notice/notice_card.dart';
import 'package:aupa/features/panel/quick_panel.dart';
import 'package:aupa/platform/app_window.dart';
import 'package:aupa/platform/idle_time.dart';
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:window_manager/window_manager.dart';

/// Runs the whole app in its real window, with a database in memory:
///   fvm flutter test integration_test -d macos
void main() {
  // Frames come by themselves, as in the app. Pumping would wait forever while
  // the window is hidden.
  IntegrationTestWidgetsFlutterBinding.ensureInitialized().framePolicy =
      LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  // The native window starts hidden, and the test framework waits for a frame
  // before it begins.
  final window = WindowManager.instance.getCurrent()!;
  final startedHidden = !window.isVisible;
  window.show();

  testWidgets('first run, card, panel, eye break and close', (tester) async {
    final container = ProviderContainer(
      overrides: [
        databaseProvider.overrideWith((ref) {
          final db = AppDatabase(NativeDatabase.memory());
          ref.onDispose(db.close);
          return db;
        }),
        idleTimeProvider.overrideWithValue(const NeverIdle()),
      ],
    )..listen(shellProvider, (_, _) {});
    final engine = container.read(engineProvider.notifier);
    expect(startedHidden, isTrue, reason: 'Dart decides when to show it');
    window.hide();
    final shell = container.read(shellProvider.notifier)..start();
    final boundary = GlobalKey();
    await tester.pumpWidget(
      RepaintBoundary(
        key: boundary,
        child: UncontrolledProviderScope(
          container: container,
          child: const AupaApp(),
        ),
      ),
    );

    Future<void> settle([int ms = 700]) async {
      await Future<void>.delayed(Duration(milliseconds: ms));
    }

    Future<void> shot(String name) async {
      final box =
          boundary.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final image = await box.toImage(pixelRatio: 1.5);
      final png = await image.toByteData(format: ui.ImageByteFormat.png);
      final file = File('${Directory.systemTemp.path}/aupa_$name.png');
      await file.writeAsBytes(png!.buffer.asUint8List());
      debugPrint(
        'SHOT ${file.path} bounds=${window.bounds.toRect()} '
        'visible=${window.isVisible} focused=${window.isFocused}',
      );
    }

    Reminder reminder(ReminderKind kind) => container
        .read(remindersProvider)
        .requireValue
        .firstWhere((r) => r.kind == kind);
    Future<void> makeDue(ReminderKind kind) async {
      await container
          .read(reminderRepositoryProvider)
          .setNextDue(kind.name, DateTime.now());
      await settle(200);
      await engine.tick();
      await settle();
    }

    // The first run. Every day and hour is working time for this test.
    await settle(1500);
    await shot('1_welcome');
    await engine.applySettings(
      const SettingsCompanion(
        onboarded: Value(true),
        workStartMinute: Value(0),
        workEndMinute: Value(24 * 60),
        workDaysMask: Value(0x7F),
      ),
    );
    await settle();
    await engine.tick();
    await settle();
    await shot('2_today');
    window.center();
    await settle();
    final mainBounds = window.bounds.toRect();

    // A card while the app is hidden: small, in a corner, without focus.
    window.hide();
    if (Platform.isMacOS) {
      await Process.run('/usr/bin/open', ['-a', 'Finder']);
    }
    await settle(1500);
    await makeDue(ReminderKind.stand);
    await settle(1500);
    await shot('3_card');
    expect(reminder(ReminderKind.stand).nextDueAt, isNotNull);
    expect(container.read(shellProvider), Surface.card);
    expect(find.byType(NoticeCard), findsOneWidget);
    expect(window.isVisible, isTrue);
    expect(window.isFocused, isFalse);
    expect(window.isNonActivating, isTrue);
    expect(window.bounds.toRect().size, NativeAppWindow.cardSize);

    await engine.complete(reminder(ReminderKind.stand));
    await settle();
    expect(window.isVisible, isFalse, reason: 'it was hidden before');
    expect(container.read(summaryProvider).standing, isTrue);

    // The tray panel.
    await shell.togglePanel();
    await settle();
    await shot('4_panel');
    expect(find.byType(QuickPanel), findsOneWidget);
    expect(window.isVisible, isTrue);
    expect(window.bounds.toRect().size, NativeAppWindow.panelSize);
    await shell.closePanel();
    await settle();

    // Back to the app, exactly where it was.
    await shell.openMain();
    await settle();
    await shot('5_main_again');
    expect(window.isVisible, isTrue);
    expect(window.bounds.toRect(), mainBounds);
    expect(window.isAlwaysOnTop, isFalse);
    expect(window.isNonActivating, isFalse);

    // The eye break covers the display and leaves by itself.
    engine.openBreak(reminder(ReminderKind.eyes));
    await settle();
    await shot('6_break');
    expect(find.byType(BreakScreen), findsOneWidget);
    // On a small display the main window is already as wide as the screen.
    expect(window.bounds.toRect().height, greaterThan(mainBounds.height));
    await settle(24000);
    expect(container.read(summaryProvider).count(ReminderKind.eyes), 1);
    expect(container.read(shellProvider), Surface.main);
    await shot('7_after_break');
    expect(window.bounds.toRect(), mainBounds);

    // Closing the window hides it and keeps the app running.
    window.close();
    await settle();
    expect(window.isVisible, isFalse);
    await makeDue(ReminderKind.stretch);
    expect(window.isVisible, isTrue);
    expect(container.read(shellProvider), Surface.card);
    await engine.complete(reminder(ReminderKind.stretch));
    await settle(1500);
    expect(window.isVisible, isFalse);

    // Opening the app from the system brings the window back.
    if (Platform.isMacOS) {
      final app = File(Platform.resolvedExecutable).parent.parent.parent;
      await Process.run('/usr/bin/open', [app.path]);
      await settle(2000);
      expect(window.isVisible, isTrue);
      expect(container.read(shellProvider), Surface.main);
      // The Dock grows when the icon comes back, and on a small display that
      // takes a little height from the window.
      final bounds = window.bounds.toRect();
      expect(bounds.topLeft, mainBounds.topLeft);
      expect(bounds.width, mainBounds.width);
      expect(bounds.height, closeTo(mainBounds.height, 10));
    }

    container.dispose();
  });
}
