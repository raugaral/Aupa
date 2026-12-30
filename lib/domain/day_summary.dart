import 'health_event.dart';
import 'reminder.dart';

class PostureSegment {
  const PostureSegment(this.start, this.end, {required this.standing});

  final DateTime start;
  final DateTime end;
  final bool standing;

  Duration get length => end.difference(start);
}

/// Everything the Today screen shows, computed from the event log.
class DaySummary {
  const DaySummary({
    required this.segments,
    required this.standing,
    required this.postureSince,
    required this.marks,
  });

  /// With a fixed desk ([adjustableDesk] false) a finished stand reminder is a
  /// walk, which is a mark like any other instead of a change of posture.
  factory DaySummary.of(
    Iterable<HealthEvent> events,
    DateTime now, {
    bool adjustableDesk = true,
  }) {
    final sorted = [...events]..sort((a, b) => a.at.compareTo(b.at));
    final segments = <PostureSegment>[];
    final marks = <ReminderKind, List<DateTime>>{};
    var standing = false;
    DateTime? since;

    for (final e in sorted) {
      final isPosture =
          adjustableDesk &&
          e.kind == ReminderKind.stand &&
          (e.action == EventAction.done || e.action == EventAction.sat);
      if (isPosture) {
        final nowStanding = e.action == EventAction.done;
        if (since != null && nowStanding == standing) continue;
        if (since != null) {
          segments.add(PostureSegment(since, e.at, standing: standing));
        }
        standing = nowStanding;
        since = e.at;
      } else if (e.action == EventAction.done) {
        (marks[e.kind] ??= []).add(e.at);
      }
    }
    if (since != null && now.isAfter(since)) {
      segments.add(PostureSegment(since, now, standing: standing));
    }
    return DaySummary(
      segments: segments,
      standing: standing,
      postureSince: since,
      marks: marks,
    );
  }

  final List<PostureSegment> segments;
  final bool standing;

  /// When the current posture started, or `null` if nothing is logged today.
  final DateTime? postureSince;
  final Map<ReminderKind, List<DateTime>> marks;

  int count(ReminderKind kind) => marks[kind]?.length ?? 0;

  Duration get standingTime => segments
      .where((s) => s.standing)
      .fold(Duration.zero, (sum, s) => sum + s.length);
}
