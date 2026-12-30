import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../app/reminder_engine.dart';
import '../../app/shell.dart';
import '../../domain/app_settings.dart';
import '../../domain/reminder.dart';
import '../../l10n/app_localizations.dart';
import '../../ui/reminder_text.dart';
import '../../ui/theme.dart';

/// Opens from the menu bar or tray icon: what is next, and quick actions.
class QuickPanel extends ConsumerWidget {
  const QuickPanel({
    super.key,
    required this.settings,
    required this.reminders,
  });

  final AppSettings settings;
  final List<Reminder> reminders;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = L10n.of(context);
    final now = ref.watch(nowProvider);
    final pending = ref.watch(engineProvider).iconPending;
    final engine = ref.read(engineProvider.notifier);
    final shell = ref.read(shellProvider.notifier);
    final muted = settings.isMuted(now);
    final glasses = ref.watch(summaryProvider).count(ReminderKind.water);

    final waiting = reminders.where((r) => pending.contains(r.id)).toList();
    final upcoming =
        reminders
            .where(
              (r) =>
                  r.enabled &&
                  r.nextDueAt != null &&
                  !pending.contains(r.id) &&
                  DateUtils.isSameDay(r.nextDueAt, now),
            )
            .toList()
          ..sort((a, b) => a.nextDueAt!.compareTo(b.nextDueAt!));
    final first = waiting.isNotEmpty
        ? waiting.first
        : upcoming.isEmpty
        ? null
        : upcoming.first;

    final String above;
    final String title;
    if (muted) {
      above = t.mutedUntil(clockTime(context, settings.mutedUntil!));
      title = t.headMuted;
    } else if (first == null) {
      above = t.appName;
      title = t.nothingNext;
    } else {
      above = waiting.isNotEmpty
          ? t.nextNow
          : t.nextUp(minutesUntil(first.nextDueAt!, now));
      title = first.name(t, settings);
    }

    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.escape): shell.closePanel,
      },
      child: Focus(
        autofocus: true,
        child: Material(
          color: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                color: AupaColors.cobalt,
                padding: const EdgeInsets.fromLTRB(22, 20, 22, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      above,
                      style: const TextStyle(color: AupaColors.onCobalt),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: heading(27, color: Colors.white),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 22,
                    vertical: 6,
                  ),
                  children: [
                    for (final r in waiting)
                      _Line(
                        lead: t.nextNow,
                        name: r.name(t, settings),
                        trailing: TextButton(
                          onPressed: () => r.kind == ReminderKind.eyes
                              ? engine.openBreak(r)
                              : engine.complete(r),
                          child: Text(t.actDone),
                        ),
                      ),
                    for (final r in upcoming)
                      _Line(
                        lead: clockTime(context, r.nextDueAt!),
                        name: r.name(t, settings),
                        trailing: Text(
                          t.inMinutes(minutesUntil(r.nextDueAt!, now)),
                          style: const TextStyle(
                            fontSize: 14,
                            color: AupaColors.muted,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                child: Row(
                  children: [
                    Expanded(
                      child: FilledButton(
                        style: sunButton.copyWith(padding: _tight),
                        onPressed: () => engine.complete(
                          reminders.firstWhere(
                            (r) => r.kind == ReminderKind.water,
                          ),
                        ),
                        child: Text(
                          t.addGlassCount(glasses, settings.waterGoal),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: FilledButton(
                        style: softButton.copyWith(padding: _tight),
                        onPressed: shell.toggleMute,
                        child: Text(
                          muted ? t.unmute : t.muteHour,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: TextButton(
                        onPressed: shell.openMain,
                        child: Text(t.openApp),
                      ),
                    ),
                    Flexible(
                      child: TextButton(
                        style: TextButton.styleFrom(
                          foregroundColor: AupaColors.muted,
                        ),
                        onPressed: shell.quit,
                        child: Text(t.quit),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static const _tight = WidgetStatePropertyAll<EdgeInsetsGeometry>(
    EdgeInsets.symmetric(horizontal: 10),
  );
}

class _Line extends StatelessWidget {
  const _Line({required this.lead, required this.name, required this.trailing});

  final String lead;
  final String name;
  final Widget trailing;

  @override
  Widget build(BuildContext context) => Container(
    constraints: const BoxConstraints(minHeight: 48),
    decoration: const BoxDecoration(
      border: Border(bottom: BorderSide(color: AupaColors.line)),
    ),
    child: Row(
      children: [
        ConstrainedBox(
          constraints: const BoxConstraints(minWidth: 62),
          child: Text(
            lead,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontFeatures: [FontFeature.tabularFigures()],
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(name, maxLines: 1, overflow: TextOverflow.ellipsis),
        ),
        const SizedBox(width: 10),
        trailing,
      ],
    ),
  );
}
