import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../app/reminder_engine.dart';
import '../../domain/app_settings.dart';
import '../../domain/day_summary.dart';
import '../../domain/reminder.dart';
import '../../l10n/app_localizations.dart';
import '../../ui/desk_illustration.dart';
import '../../ui/panel_box.dart';
import '../../ui/reminder_text.dart';
import '../../ui/theme.dart';
import 'day_line.dart';

class TodayScreen extends ConsumerWidget {
  const TodayScreen({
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
    final summary = ref.watch(summaryProvider);
    final stand = reminders.firstWhere((r) => r.kind == ReminderKind.stand);
    return PageBody(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TwoColumns(
            stretch: true,
            main: _NextMove(
              stand: stand,
              settings: settings,
              summary: summary,
              now: now,
            ),
            side: _SoFar(
              reminders: reminders,
              settings: settings,
              summary: summary,
            ),
          ),
          const SizedBox(height: 20),
          PanelBox(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 24,
                  runSpacing: 6,
                  children: [
                    SectionTitle(t.dayTitle),
                    if (settings.adjustableDesk) const _Legend(),
                  ],
                ),
                const SizedBox(height: 6),
                DayLine(
                  summary: summary,
                  settings: settings,
                  now: now,
                  planned: ReminderEngine.scheduler.plannedStands(
                    now: now,
                    stand: stand,
                    settings: settings,
                    standing: summary.standing,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NextMove extends ConsumerWidget {
  const _NextMove({
    required this.stand,
    required this.settings,
    required this.summary,
    required this.now,
  });

  final Reminder stand;
  final AppSettings settings;
  final DaySummary summary;
  final DateTime now;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = L10n.of(context);
    final engine = ref.read(engineProvider.notifier);
    final desk = settings.adjustableDesk;
    final standing = summary.standing;
    final due = stand.nextDueAt;
    final minutes = due == null
        ? stand.intervalMinutes
        : minutesUntil(due, now);

    final String title;
    final String body;
    var canAct = false;
    if (settings.isMuted(now)) {
      title = t.headMuted;
      body = t.bodyOffHours(clockTime(context, settings.mutedUntil!));
    } else if (!settings.isWorkTime(now)) {
      title = t.headOffHours;
      body = t.bodyOffHours(clockTime(context, settings.workStart(now)));
    } else if (!stand.enabled) {
      title = t.headStandOff;
      body = t.bodyStandOff;
    } else if (due != null && !DateUtils.isSameDay(due, now)) {
      canAct = true;
      title = t.headNoMoreToday;
      body = desk ? t.bodyStand(settings.standingCm) : t.bodyWalk;
    } else {
      canAct = true;
      title = switch ((desk, standing, minutes)) {
        (false, _, 0) => t.headWalkNow,
        (false, _, _) => t.headWalkIn(minutes),
        (true, true, 0) => t.headSitNow,
        (true, true, _) => t.headSitIn(minutes),
        (true, false, 0) => t.headStandNow,
        (true, false, _) => t.headStandIn(minutes),
      };
      body = !desk
          ? t.bodyWalk
          : standing
          ? t.bodySit
          : t.bodyStand(settings.standingCm);
    }

    final since = summary.postureSince;
    final status = !desk
        ? t.statusFixed
        : since == null
        ? null
        : standing
        ? t.statusStanding(clockTime(context, since), settings.standingCm)
        : t.statusSitting(clockTime(context, since), settings.sittingCm);

    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (status != null) ...[
          Text(
            status,
            style: const TextStyle(fontSize: 16, color: AupaColors.onCobalt),
          ),
          const SizedBox(height: 12),
        ],
        Semantics(
          header: true,
          child: Text(title, style: heading(46, color: Colors.white)),
        ),
        const SizedBox(height: 14),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 360),
          child: Text(
            body,
            style: const TextStyle(fontSize: 16, color: AupaColors.onCobalt),
          ),
        ),
        if (canAct) ...[
          const SizedBox(height: 24),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              FilledButton(
                style: sunButton,
                onPressed: () => engine.complete(stand),
                child: Text(
                  !desk
                      ? t.actWalked
                      : standing
                      ? t.actSitting
                      : t.actStanding,
                ),
              ),
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white,
                  side: const BorderSide(color: Color(0xFF8FA2F2)),
                ),
                onPressed: () => engine.snooze(stand),
                child: Text('+ ${t.durationMin(5)}'),
              ),
            ],
          ),
        ],
      ],
    );
    final picture = DeskIllustration(
      raised: desk && standing,
      adjustable: desk,
    );

    return PanelBox(
      color: AupaColors.cobalt,
      padding: const EdgeInsets.fromLTRB(32, 30, 32, 28),
      child: MediaQuery.sizeOf(context).width < 640
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                text,
                const SizedBox(height: 20),
                Center(child: SizedBox(width: 260, child: picture)),
              ],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  flex: 6,
                  child: Align(alignment: Alignment.topLeft, child: text),
                ),
                const SizedBox(width: 16),
                Expanded(flex: 5, child: picture),
              ],
            ),
    );
  }
}

class _SoFar extends ConsumerWidget {
  const _SoFar({
    required this.reminders,
    required this.settings,
    required this.summary,
  });

  final List<Reminder> reminders;
  final AppSettings settings;
  final DaySummary summary;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = L10n.of(context);
    final engine = ref.read(engineProvider.notifier);
    Reminder of(ReminderKind kind) =>
        reminders.firstWhere((r) => r.kind == kind);
    final water = of(ReminderKind.water);
    final eyes = of(ReminderKind.eyes);
    final stretch = of(ReminderKind.stretch);
    final stand = of(ReminderKind.stand);
    return PanelBox(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SectionTitle(t.soFar),
          _Habit(
            icon: water.icon(settings),
            name: t.water,
            value: t.glassesOf(
              summary.count(ReminderKind.water),
              settings.waterGoal,
            ),
            action: t.addGlass,
            onAction: () => engine.complete(water),
          ),
          _Habit(
            icon: eyes.icon(settings),
            name: t.eyes,
            value: t.eyeBreaks(summary.count(ReminderKind.eyes)),
            action: t.restNow,
            onAction: () => engine.openBreak(eyes),
          ),
          _Habit(
            icon: stretch.icon(settings),
            name: t.stretching,
            value: t.timesCount(summary.count(ReminderKind.stretch)),
            action: t.stretched,
            onAction: () => engine.complete(stretch),
          ),
          _Habit(
            icon: stand.icon(settings),
            name: settings.adjustableDesk ? t.standingLabel : t.walks,
            value: settings.adjustableDesk
                ? durationText(t, summary.standingTime)
                : t.timesCount(summary.count(ReminderKind.stand)),
          ),
        ],
      ),
    );
  }
}

class _Habit extends StatelessWidget {
  const _Habit({
    required this.icon,
    required this.name,
    required this.value,
    this.action,
    this.onAction,
  });

  final IconData icon;
  final String name;
  final String value;
  final String? action;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) => Container(
    constraints: const BoxConstraints(minHeight: 76),
    padding: const EdgeInsets.symmetric(vertical: 8),
    decoration: BoxDecoration(
      border: action == null
          ? null
          : const Border(bottom: BorderSide(color: AupaColors.line)),
    ),
    child: Row(
      children: [
        Icon(icon, size: 26, color: AupaColors.cobalt),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                name,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(value, style: const TextStyle(color: AupaColors.muted)),
            ],
          ),
        ),
        if (action case final action?) ...[
          const SizedBox(width: 10),
          FilledButton(
            style: softButton,
            onPressed: onAction,
            child: Text(action),
          ),
        ],
      ],
    ),
  );
}

class _Legend extends StatelessWidget {
  const _Legend();

  @override
  Widget build(BuildContext context) {
    final t = L10n.of(context);
    Widget item(String label, double height, BoxDecoration look) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(width: 12, height: height, decoration: look),
        const SizedBox(width: 7),
        Text(
          label,
          style: const TextStyle(fontSize: 14, color: AupaColors.muted),
        ),
      ],
    );
    BoxDecoration filled(Color c) =>
        BoxDecoration(color: c, borderRadius: BorderRadius.circular(3));
    return Wrap(
      spacing: 18,
      runSpacing: 4,
      children: [
        item(t.standingLabel, 16, filled(AupaColors.sun)),
        item(t.sittingLabel, 9, filled(AupaColors.sitting)),
        item(
          t.plannedLabel,
          14,
          BoxDecoration(
            borderRadius: BorderRadius.circular(3),
            border: Border.all(color: AupaColors.outline, width: 1.5),
          ),
        ),
      ],
    );
  }
}
