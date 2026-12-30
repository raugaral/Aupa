import '../../domain/app_settings.dart';
import '../../domain/day_summary.dart';
import '../../domain/reminder.dart';
import '../../l10n/app_localizations.dart';
import '../../ui/reminder_text.dart';

/// The words of a notice: what to do, why, and the button that says it is done.
class NoticeText {
  const NoticeText(this.title, this.body, this.done);

  factory NoticeText.of(
    Reminder r,
    L10n t, {
    required AppSettings settings,
    required DaySummary summary,
    required DateTime now,
  }) {
    switch (r.kind) {
      case ReminderKind.stand:
        if (!settings.adjustableDesk) {
          return NoticeText(t.headWalkNow, t.bodyWalk, t.actWalked);
        }
        final minutes = now.difference(summary.postureSince ?? now).inMinutes;
        return summary.standing
            ? NoticeText(
                t.headSitNow,
                t.noticeSitBody(minutes, settings.sittingCm),
                t.actSitting,
              )
            : NoticeText(
                t.headStandNow,
                t.noticeStandBody(minutes, settings.standingCm),
                t.actStanding,
              );
      case ReminderKind.eyes:
        return NoticeText(t.noticeEyesTitle, t.eyeBody, t.restNow);
      case ReminderKind.water:
        return NoticeText(
          t.noticeWaterTitle,
          t.noticeWaterBody(
            summary.count(ReminderKind.water),
            settings.waterGoal,
          ),
          t.addGlass,
        );
      case ReminderKind.stretch:
        return NoticeText(
          t.noticeStretchTitle,
          t.noticeStretchBody,
          t.stretched,
        );
      case ReminderKind.posture:
        return NoticeText(t.noticePostureTitle, t.notePosture, t.actDone);
      case ReminderKind.custom:
        return NoticeText(r.name(t, settings), t.noteCustom, t.actDone);
    }
  }

  final String title;
  final String body;
  final String done;
}
