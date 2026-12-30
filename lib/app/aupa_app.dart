import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:window_manager/window_manager.dart'
    show DragToMoveArea, WindowCaption;

import '../domain/app_settings.dart';
import '../domain/reminder.dart';
import '../features/eye_break/break_screen.dart';
import '../features/notice/notice_card.dart';
import '../features/panel/quick_panel.dart';
import '../features/reminders/reminders_screen.dart';
import '../features/today/today_screen.dart';
import '../features/welcome/welcome_screen.dart';
import '../l10n/app_localizations.dart';
import '../platform/app_window.dart';
import '../platform/tray.dart';
import '../ui/theme.dart';
import 'providers.dart';
import 'reminder_engine.dart';
import 'shell.dart';

class AupaApp extends ConsumerWidget {
  const AupaApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final code = ref.watch(settingsProvider.select((s) => s.value?.localeCode));
    return MaterialApp(
      title: 'Aupa',
      debugShowCheckedModeBanner: false,
      theme: aupaTheme(),
      locale: code == null ? null : Locale(code),
      supportedLocales: L10n.supportedLocales,
      localizationsDelegates: L10n.localizationsDelegates,
      // English for every language we do not speak yet.
      localeListResolutionCallback: (wanted, supported) {
        for (final w in wanted ?? const <Locale>[]) {
          for (final s in supported) {
            if (s.languageCode == w.languageCode) return s;
          }
        }
        return const Locale('en');
      },
      home: const _Root(),
    );
  }
}

class _Root extends ConsumerWidget {
  const _Root();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider).value;
    final reminders = ref.watch(remindersProvider).value;
    if (settings == null || reminders == null) {
      return const ColoredBox(color: AupaColors.ground);
    }
    final t = L10n.of(context);
    final muted = settings.isMuted(ref.watch(nowProvider));
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref
          .read(shellProvider.notifier)
          .setTrayLabels(
            TrayLabels(
              open: t.openApp,
              mute: muted ? t.unmute : t.muteHour,
              quit: t.quit,
              tooltip: t.appName,
            ),
          );
    });

    final notice = ref.watch(engineProvider).current;
    final surface = ref.watch(shellProvider);
    return switch (surface) {
      Surface.panel => QuickPanel(settings: settings, reminders: reminders),
      Surface.card when notice != null => NoticeCard(
        reminder: notice.reminder,
        settings: settings,
      ),
      Surface.screen when notice != null => BreakScreen(
        key: ValueKey(notice.reminder.id),
        reminder: notice.reminder,
        settings: settings,
      ),
      Surface.card || Surface.screen => const ColoredBox(color: Colors.white),
      Surface.main => MainView(
        settings: settings,
        reminders: reminders,
        notice: notice?.level == NoticeLevel.card ? notice : null,
      ),
    };
  }
}

/// The app itself: the first run, or the two tabs.
class MainView extends StatefulWidget {
  const MainView({
    super.key,
    required this.settings,
    required this.reminders,
    this.notice,
  });

  final AppSettings settings;
  final List<Reminder> reminders;

  /// A card that is due while the app is in front.
  final Notice? notice;

  @override
  State<MainView> createState() => _MainViewState();
}

class _MainViewState extends State<MainView> {
  // Kept for the whole run: notices replace this widget while they show.
  static bool _onReminders = false;

  @override
  Widget build(BuildContext context) {
    final s = widget.settings;
    final reminders = widget.reminders;
    final notice = widget.notice;
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: s.onboarded
                ? Column(
                    children: [
                      _Header(
                        onReminders: _onReminders,
                        onSelect: (v) => setState(() => _onReminders = v),
                        settings: s,
                      ),
                      Expanded(
                        child: _onReminders
                            ? RemindersScreen(settings: s, reminders: reminders)
                            : TodayScreen(settings: s, reminders: reminders),
                      ),
                    ],
                  )
                : WelcomeScreen(settings: s, reminders: reminders),
          ),
          if (!s.onboarded)
            const Positioned(
              left: 0,
              right: 0,
              top: 0,
              height: 32,
              child: _TitleBar(),
            ),
          if (notice != null)
            Positioned(
              right: 18,
              top: 64,
              child: Material(
                elevation: 14,
                borderRadius: BorderRadius.circular(16),
                clipBehavior: Clip.antiAlias,
                child: SizedBox.fromSize(
                  size: Size(
                    NativeAppWindow.cardSize.width.clamp(
                      0,
                      MediaQuery.sizeOf(context).width - 36,
                    ),
                    NativeAppWindow.cardSize.height,
                  ),
                  child: NoticeCard(reminder: notice.reminder, settings: s),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// The part of the window that moves it, with the buttons on Windows.
class _TitleBar extends StatelessWidget {
  const _TitleBar();

  @override
  Widget build(BuildContext context) => Platform.isWindows
      ? WindowCaption(backgroundColor: Colors.transparent)
      : DragToMoveArea(child: const SizedBox.expand());
}

class _Header extends ConsumerWidget {
  const _Header({
    required this.onReminders,
    required this.onSelect,
    required this.settings,
  });

  final bool onReminders;
  final ValueChanged<bool> onSelect;
  final AppSettings settings;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = L10n.of(context);
    final muted = settings.isMuted(ref.watch(nowProvider));
    final muteLabel = muted ? t.unmute : t.muteHour;
    final toggle = ref.read(shellProvider.notifier).toggleMute;
    final width = MediaQuery.sizeOf(context).width;
    final row = SizedBox(
      height: 60,
      child: Padding(
        // The traffic lights sit on the left of the header on macOS.
        padding: EdgeInsets.only(left: Platform.isMacOS ? 84 : 24, right: 24),
        child: Row(
          children: [
            if (width >= 620) ...[
              Text(t.appName, style: heading(20)),
              const SizedBox(width: 18),
            ],
            Expanded(
              child: Row(
                children: [
                  _Tab(t.today, !onReminders, () => onSelect(false)),
                  Flexible(
                    child: _Tab(t.reminders, onReminders, () => onSelect(true)),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            if (width >= 720)
              OutlinedButton(
                style: OutlinedButton.styleFrom(backgroundColor: Colors.white),
                onPressed: toggle,
                child: Text(muteLabel),
              )
            else
              IconButton(
                tooltip: muteLabel,
                onPressed: toggle,
                icon: Icon(
                  muted
                      ? Icons.notifications_active_outlined
                      : Icons.notifications_off_outlined,
                ),
              ),
          ],
        ),
      ),
    );
    return Column(
      children: [
        if (Platform.isWindows) const SizedBox(height: 32, child: _TitleBar()),
        Platform.isMacOS
            ? Stack(
                children: [
                  const Positioned.fill(child: _TitleBar()),
                  row,
                ],
              )
            : row,
      ],
    );
  }
}

class _Tab extends StatelessWidget {
  const _Tab(this.label, this.selected, this.onTap);

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    selected: selected,
    child: TextButton(
      style: TextButton.styleFrom(
        foregroundColor: selected ? AupaColors.ink : AupaColors.muted,
      ),
      onPressed: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 4),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              width: 3,
              color: selected ? AupaColors.cobalt : Colors.transparent,
            ),
          ),
        ),
        child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
      ),
    ),
  );
}
