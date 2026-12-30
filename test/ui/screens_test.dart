import 'dart:io';
import 'dart:ui' as ui;

import 'package:aupa/app/aupa_app.dart';
import 'package:aupa/app/providers.dart';
import 'package:aupa/app/reminder_engine.dart';
import 'package:aupa/data/database.dart';
import 'package:aupa/domain/app_settings.dart';
import 'package:aupa/domain/health_event.dart';
import 'package:aupa/domain/reminder.dart';
import 'package:aupa/features/eye_break/break_screen.dart';
import 'package:aupa/features/notice/notice_card.dart';
import 'package:aupa/features/panel/quick_panel.dart';
import 'package:aupa/features/reminders/reminders_screen.dart';
import 'package:aupa/l10n/app_localizations.dart';
import 'package:aupa/platform/app_window.dart';
import 'package:aupa/platform/login_item.dart';
import 'package:aupa/ui/theme.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

// Every screen, in every language, from the smallest window to a 4K display.
// A widget that overflows throws, so these fail when something does not fit.
//
// To look at the screens, save them as pictures:
//   AUPA_SHOTS=/tmp/shots fvm flutter test test/ui/screens_test.dart

final _shots = Platform.environment['AUPA_SHOTS'];

class _FakeLoginItem extends LoginItem {
  const _FakeLoginItem();
  @override
  bool get isSupported => true;
  @override
  bool get isEnabled => false;
}

class _FixedNow extends NowNotifier {
  @override
  DateTime build() => _now;
}

final _now = DateTime(2026, 1, 5, 11, 48);
DateTime _at(int h, int m) => DateTime(2026, 1, 5, h, m);

Reminder _r(ReminderKind k, int every, NoticeLevel level, DateTime? due) =>
    Reminder(
      id: k.name,
      kind: k,
      intervalMinutes: every,
      level: level,
      enabled: due != null,
      sortOrder: k.index,
      nextDueAt: due,
      customName: k == ReminderKind.custom
          ? 'Call grandmother about the weekend and the train tickets'
          : null,
    );

final _reminders = [
  _r(ReminderKind.stand, 60, NoticeLevel.card, _at(12, 0)),
  _r(ReminderKind.eyes, 20, NoticeLevel.fullscreen, _at(11, 50)),
  _r(ReminderKind.water, 55, NoticeLevel.icon, _at(12, 30)),
  _r(ReminderKind.stretch, 60, NoticeLevel.card, _at(12, 15)),
  _r(ReminderKind.posture, 40, NoticeLevel.icon, null),
  _r(ReminderKind.custom, 60, NoticeLevel.card, _at(12, 45)),
];

HealthEvent _e(
  ReminderKind k,
  int h,
  int m, [
  EventAction a = EventAction.done,
]) => HealthEvent(id: '$k$h$m', kind: k, action: a, at: _at(h, m));

final _events = [
  _e(ReminderKind.stand, 8, 32, EventAction.sat),
  _e(ReminderKind.stand, 10, 0),
  _e(ReminderKind.stand, 10, 30, EventAction.sat),
  _e(ReminderKind.stand, 11, 0),
  _e(ReminderKind.stand, 11, 30, EventAction.sat),
  for (final (h, m) in const [(8, 45), (9, 50), (10, 40), (11, 35)])
    _e(ReminderKind.water, h, m),
  for (final (h, m) in const [(8, 50), (9, 10), (9, 50), (10, 10), (11, 30)])
    _e(ReminderKind.eyes, h, m),
  _e(ReminderKind.stretch, 10, 15),
  _e(ReminderKind.stretch, 11, 15),
];

const _adjustable = AppSettings(onboarded: true);
const _fixed = AppSettings(onboarded: true, adjustableDesk: false);

void main() {
  // Tests draw every letter as a wide box unless the real fonts are loaded, and
  // a box says nothing about what fits.
  setUpAll(() async {
    // Each screen gets a fresh database of its own.
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    Future<void> load(String family, String path) =>
        (FontLoader(family)..addFont(
              File(path).readAsBytes().then((b) => ByteData.sublistView(b)),
            ))
            .load();
    await load(headingFamily, 'assets/fonts/BricolageGrotesque.ttf');
    await load(bodyFamily, 'assets/fonts/InstrumentSans.ttf');
    await load(
      'MaterialIcons',
      '${Platform.environment['FLUTTER_ROOT']}'
          '/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
    );
  });

  Future<void> check(
    WidgetTester tester,
    String name,
    Widget child, {
    required Size size,
    required String language,
    AppSettings settings = _adjustable,
    double textScale = 1,
  }) async {
    tester.view
      ..physicalSize = size
      ..devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = textScale;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearAllTestValues);
    final key = GlobalKey();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWith((ref) {
            final db = AppDatabase(NativeDatabase.memory());
            ref.onDispose(db.close);
            return db;
          }),
          nowProvider.overrideWith(_FixedNow.new),
          loginItemProvider.overrideWithValue(const _FakeLoginItem()),
          settingsProvider.overrideWith((ref) => Stream.value(settings)),
          remindersProvider.overrideWith((ref) => Stream.value(_reminders)),
          todayEventsProvider.overrideWith((ref) => Stream.value(_events)),
        ],
        child: RepaintBoundary(
          key: key,
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: aupaTheme(),
            locale: Locale(language),
            supportedLocales: L10n.supportedLocales,
            localizationsDelegates: L10n.localizationsDelegates,
            home: child,
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    if (_shots case final folder?) {
      await tester.runAsync(() async {
        final box =
            key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
        final image = await box.toImage();
        final png = await image.toByteData(format: ui.ImageByteFormat.png);
        final file = '${name}_${language}_${size.width.round()}';
        await Directory(folder).create(recursive: true);
        await File('$folder/$file.png').writeAsBytes(png!.buffer.asUint8List());
      });
    }
    expect(tester.takeException(), isNull);
    // Stops the timers of the eye break.
    await tester.pumpWidget(const SizedBox());
  }

  const windows = [
    NativeAppWindow.minSize,
    Size(760, 700),
    Size(1180, 800),
    Size(3840, 2160),
  ];

  for (final language in ['en', 'es', 'de']) {
    group(language, () {
      for (final size in windows) {
        final at = '${size.width.round()} x ${size.height.round()}';

        testWidgets('welcome at $at', (tester) async {
          const settings = AppSettings();
          await check(
            tester,
            'welcome',
            MainView(settings: settings, reminders: _reminders),
            size: size,
            language: language,
            settings: settings,
          );
        });

        testWidgets('today at $at', (tester) async {
          for (final (name, s) in [('today', _adjustable), ('fixed', _fixed)]) {
            await check(
              tester,
              name,
              MainView(settings: s, reminders: _reminders),
              size: size,
              language: language,
              settings: s,
            );
          }
        });

        testWidgets('reminders at $at', (tester) async {
          await check(
            tester,
            'reminders',
            Scaffold(
              body: RemindersScreen(
                settings: _adjustable,
                reminders: _reminders,
              ),
            ),
            size: size,
            language: language,
          );
        });

        testWidgets('full-screen break at $at', (tester) async {
          for (final r in _reminders) {
            await check(
              tester,
              'break_${r.id}',
              BreakScreen(reminder: r, settings: _adjustable),
              size: size,
              language: language,
            );
          }
        });
      }

      testWidgets('card', (tester) async {
        for (final r in _reminders) {
          await check(
            tester,
            'card_${r.id}',
            NoticeCard(reminder: r, settings: _adjustable),
            size: NativeAppWindow.cardSize,
            language: language,
          );
        }
      });

      testWidgets('card inside the app', (tester) async {
        for (final size in [NativeAppWindow.minSize, const Size(1180, 800)]) {
          await check(
            tester,
            'inline',
            MainView(
              settings: _adjustable,
              reminders: _reminders,
              notice: Notice(_reminders.first, NoticeLevel.card),
            ),
            size: size,
            language: language,
          );
        }
      });

      testWidgets('panel', (tester) async {
        await check(
          tester,
          'panel',
          QuickPanel(settings: _adjustable, reminders: _reminders),
          size: NativeAppWindow.panelSize,
          language: language,
        );
      });

      testWidgets('larger text', (tester) async {
        for (final size in [NativeAppWindow.minSize, const Size(1180, 800)]) {
          await check(
            tester,
            'large_text',
            MainView(settings: _adjustable, reminders: _reminders),
            size: size,
            language: language,
            textScale: 1.3,
          );
        }
      });
    });
  }
}
