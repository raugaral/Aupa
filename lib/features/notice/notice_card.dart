import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../app/reminder_engine.dart';
import '../../domain/app_settings.dart';
import '../../domain/reminder.dart';
import '../../l10n/app_localizations.dart';
import '../../ui/desk_illustration.dart';
import '../../ui/reminder_text.dart';
import '../../ui/theme.dart';
import 'notice_text.dart';

/// The small notice in the corner of the screen.
class NoticeCard extends ConsumerWidget {
  const NoticeCard({super.key, required this.reminder, required this.settings});

  final Reminder reminder;
  final AppSettings settings;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = L10n.of(context);
    final engine = ref.read(engineProvider.notifier);
    final summary = ref.watch(summaryProvider);
    final r = reminder;
    final text = NoticeText.of(
      r,
      t,
      settings: settings,
      summary: summary,
      now: ref.watch(nowProvider),
    );
    final desk = r.kind == ReminderKind.stand && settings.adjustableDesk;
    return Semantics(
      liveRegion: true,
      container: true,
      child: Material(
        color: Colors.white,
        child: Column(
          children: [
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    width: 116,
                    color: AupaColors.cobalt,
                    alignment: Alignment.center,
                    padding: const EdgeInsets.all(10),
                    // The picture shows where to go, not where the user is.
                    child: desk
                        ? DeskIllustration(raised: !summary.standing)
                        : Icon(
                            r.icon(settings),
                            size: 54,
                            color: AupaColors.sun,
                          ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 14, 16, 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            text.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: heading(22),
                          ),
                          const SizedBox(height: 6),
                          Flexible(
                            child: Text(
                              text.body,
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 14,
                                height: 1.35,
                                color: AupaColors.muted,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
              child: Row(
                children: [
                  Expanded(
                    child: FilledButton(
                      style: sunButton.copyWith(padding: _tight),
                      onPressed: () => r.kind == ReminderKind.eyes
                          ? engine.openBreak(r)
                          : engine.complete(r),
                      // Long labels shrink a little instead of being cut.
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(text.done),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  FilledButton(
                    style: softButton.copyWith(padding: _tight),
                    onPressed: () => engine.snooze(r),
                    child: Text(t.actSnooze),
                  ),
                  TextButton(
                    style: TextButton.styleFrom(
                      foregroundColor: AupaColors.muted,
                    ).copyWith(padding: _tight),
                    onPressed: () => engine.skip(r),
                    child: Text(t.actSkip),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static const _tight = WidgetStatePropertyAll<EdgeInsetsGeometry>(
    EdgeInsets.symmetric(horizontal: 13),
  );
}
