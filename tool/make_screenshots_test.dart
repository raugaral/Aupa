// Draws the pictures of the README, in English and with made-up data. Run it
// after changing a screen:
//   fvm flutter test tool/make_screenshots_test.dart
import 'dart:io';
import 'dart:ui' as ui;

import 'package:aupa/app/aupa_app.dart';
import 'package:aupa/app/providers.dart';
import 'package:aupa/data/database.dart';
import 'package:aupa/domain/app_settings.dart';
import 'package:aupa/domain/health_event.dart';
import 'package:aupa/domain/reminder.dart';
import 'package:aupa/features/eye_break/break_screen.dart';
import 'package:aupa/features/notice/notice_card.dart';
import 'package:aupa/features/panel/quick_panel.dart';
import 'package:aupa/l10n/app_localizations.dart';
import 'package:aupa/platform/app_window.dart';
import 'package:aupa/platform/login_item.dart';
import 'package:aupa/ui/theme.dart';
import 'package:drift/native.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

DateTime _at(int h, int m) => DateTime(2026, 1, 5, h, m);

class _Now extends NowNotifier {
  @override
  DateTime build() => _at(11, 48);
}

class _LoginItem extends LoginItem {
  const _LoginItem();
  @override
  bool get isSupported => true;
  @override
  bool get isEnabled => true;
}

const _settings = AppSettings(onboarded: true);

Reminder _reminder(
  ReminderKind kind,
  int every,
  NoticeLevel level,
  DateTime? due,
) => Reminder(
  id: kind.name,
  kind: kind,
  intervalMinutes: every,
  level: level,
  enabled: due != null,
  sortOrder: kind.index,
  nextDueAt: due,
);

final _reminders = [
  _reminder(ReminderKind.stand, 60, NoticeLevel.card, _at(12, 0)),
  _reminder(ReminderKind.eyes, 20, NoticeLevel.fullscreen, _at(11, 50)),
  _reminder(ReminderKind.water, 55, NoticeLevel.icon, _at(12, 30)),
  _reminder(ReminderKind.stretch, 60, NoticeLevel.card, _at(12, 15)),
  _reminder(ReminderKind.posture, 40, NoticeLevel.icon, _at(12, 25)),
];

final _events = [
  for (final (kind, action, h, m) in const [
    (ReminderKind.stand, EventAction.sat, 8, 32),
    (ReminderKind.stand, EventAction.done, 9, 30),
    (ReminderKind.stand, EventAction.sat, 10, 0),
    (ReminderKind.stand, EventAction.done, 10, 30),
    (ReminderKind.stand, EventAction.sat, 11, 0),
    (ReminderKind.water, EventAction.done, 8, 45),
    (ReminderKind.water, EventAction.done, 9, 50),
    (ReminderKind.water, EventAction.done, 10, 40),
    (ReminderKind.water, EventAction.done, 11, 35),
    (ReminderKind.eyes, EventAction.done, 9, 10),
    (ReminderKind.eyes, EventAction.done, 9, 50),
    (ReminderKind.eyes, EventAction.done, 10, 10),
    (ReminderKind.eyes, EventAction.done, 11, 30),
    (ReminderKind.stretch, EventAction.done, 10, 15),
    (ReminderKind.stretch, EventAction.done, 11, 15),
  ])
    HealthEvent(id: '$kind$h$m', kind: kind, action: action, at: _at(h, m)),
];

/// The edge of the window and its buttons, which the system draws.
class _WindowFrame extends StatelessWidget {
  const _WindowFrame({required this.buttons, required this.child});

  final bool buttons;
  final Widget child;

  @override
  Widget build(BuildContext context) => Container(
    clipBehavior: Clip.antiAlias,
    decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),
    // White screens need an edge on a white page.
    foregroundDecoration: BoxDecoration(
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: const Color(0xFFC3CBDD)),
    ),
    child: Stack(
      textDirection: TextDirection.ltr,
      children: [
        child,
        if (buttons)
          for (final (i, color) in const [
            Color(0xFFFF5F57),
            Color(0xFFFEBC2E),
            Color(0xFF28C840),
          ].indexed)
            Positioned(
              left: 20.0 + i * 20,
              top: 24,
              child: Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              ),
            ),
      ],
    ),
  );
}

void main() {
  setUpAll(() async {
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

  Future<void> draw(
    WidgetTester tester,
    String name,
    Widget screen,
    Size size, {
    bool buttons = false,
    String? tab,
  }) async {
    tester.view
      ..physicalSize = size
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final key = GlobalKey();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWith((ref) {
            final db = AppDatabase(NativeDatabase.memory());
            ref.onDispose(db.close);
            return db;
          }),
          nowProvider.overrideWith(_Now.new),
          loginItemProvider.overrideWithValue(const _LoginItem()),
          settingsProvider.overrideWith((ref) => Stream.value(_settings)),
          remindersProvider.overrideWith((ref) => Stream.value(_reminders)),
          todayEventsProvider.overrideWith((ref) => Stream.value(_events)),
        ],
        child: RepaintBoundary(
          key: key,
          child: _WindowFrame(
            buttons: buttons,
            child: MaterialApp(
              debugShowCheckedModeBanner: false,
              theme: aupaTheme(),
              locale: const Locale('en'),
              supportedLocales: L10n.supportedLocales,
              localizationsDelegates: L10n.localizationsDelegates,
              home: screen,
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    if (tab != null) await tester.tap(find.text(tab));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    await tester.runAsync(() async {
      final box =
          key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final image = await box.toImage(pixelRatio: 2);
      final png = await image.toByteData(format: ui.ImageByteFormat.png);
      await File('docs/$name.png').writeAsBytes(png!.buffer.asUint8List());
    });
    await tester.pumpWidget(const SizedBox());
  }

  testWidgets('README pictures', (tester) async {
    final main = MainView(settings: _settings, reminders: _reminders);
    await draw(tester, 'today', main, const Size(1180, 760), buttons: true);
    await draw(
      tester,
      'reminders',
      main,
      const Size(1180, 900),
      buttons: true,
      tab: 'Reminders',
    );
    await draw(
      tester,
      'eye-break',
      BreakScreen(reminder: _reminders[1], settings: _settings),
      const Size(1180, 900),
    );
    await draw(
      tester,
      'card',
      NoticeCard(reminder: _reminders.first, settings: _settings),
      NativeAppWindow.cardSize,
    );
    await draw(
      tester,
      'panel',
      QuickPanel(settings: _settings, reminders: _reminders),
      NativeAppWindow.panelSize,
    );
  });
}
