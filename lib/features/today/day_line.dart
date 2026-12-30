import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../../domain/app_settings.dart';
import '../../domain/day_summary.dart';
import '../../domain/reminder.dart';
import '../../l10n/app_localizations.dart';
import '../../ui/reminder_text.dart';
import '../../ui/theme.dart';

/// The day drawn at desk height: low while sitting, high while standing.
class DayLine extends StatelessWidget {
  const DayLine({
    super.key,
    required this.summary,
    required this.planned,
    required this.settings,
    required this.now,
  });

  final DaySummary summary;
  final List<(DateTime, DateTime)> planned;
  final AppSettings settings;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final t = L10n.of(context);
    var from = settings.workStart(now);
    var to = settings.workEnd(now);
    for (final s in summary.segments) {
      if (s.start.isBefore(from)) from = s.start;
    }
    for (final at in summary.marks.values.expand((m) => m)) {
      if (at.isBefore(from)) from = at;
    }
    if (now.isAfter(to)) to = now;
    if (now.isBefore(from)) from = now;
    final range = _Range(from, to);

    Widget lane(String label, double height, CustomPainter painter) => Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        crossAxisAlignment: height > 40
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: 76,
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 14, color: AupaColors.muted),
            ),
          ),
          Expanded(
            child: SizedBox(
              height: height,
              child: CustomPaint(painter: painter),
            ),
          ),
        ],
      ),
    );
    Widget marks(String label, ReminderKind kind) => lane(
      label,
      20,
      _MarksPainter(summary.marks[kind] ?? const [], range, kind),
    );

    return Semantics(
      container: true,
      label: t.dayLineLabel(durationText(t, summary.standingTime)),
      child: ExcludeSemantics(
        child: Column(
          children: [
            if (settings.adjustableDesk)
              lane(
                t.deskLabel,
                104,
                _PosturePainter(
                  segments: summary.segments,
                  planned: planned,
                  now: now,
                  nowLabel: clockTime(context, now),
                  range: range,
                ),
              )
            else
              marks(t.walks, ReminderKind.stand),
            marks(t.water, ReminderKind.water),
            marks(t.eyes, ReminderKind.eyes),
            marks(t.stretching, ReminderKind.stretch),
            Padding(
              padding: const EdgeInsets.only(left: 76, top: 6),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  for (final part in const [0.0, 0.5, 1.0])
                    Text(
                      clockTime(context, range.at(part)),
                      style: const TextStyle(
                        fontSize: 13,
                        color: AupaColors.muted,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Range {
  _Range(this.from, this.to);
  final DateTime from;
  final DateTime to;

  int get _seconds => max(1, to.difference(from).inSeconds);

  double x(DateTime at, double width) =>
      (at.difference(from).inSeconds / _seconds).clamp(0.0, 1.0) * width;

  DateTime at(double part) =>
      from.add(Duration(seconds: (_seconds * part).round()));

  @override
  bool operator ==(Object other) =>
      other is _Range && other.from == from && other.to == to;

  @override
  int get hashCode => Object.hash(from, to);
}

class _PosturePainter extends CustomPainter {
  _PosturePainter({
    required this.segments,
    required this.planned,
    required this.now,
    required this.nowLabel,
    required this.range,
  });

  static const _standHeight = 80.0;
  static const _sitHeight = 38.0;

  final List<PostureSegment> segments;
  final List<(DateTime, DateTime)> planned;
  final DateTime now;
  final String nowLabel;
  final _Range range;

  @override
  void paint(Canvas canvas, Size size) {
    void block(DateTime from, DateTime to, double height, Paint paint) {
      final left = range.x(from, size.width);
      final right = range.x(to, size.width);
      canvas.drawRRect(
        RRect.fromRectAndCorners(
          Rect.fromLTRB(
            left,
            size.height - height,
            max(left + 1, right - 1.5),
            size.height,
          ),
          topLeft: const Radius.circular(3),
          topRight: const Radius.circular(3),
        ),
        paint,
      );
    }

    for (final s in segments) {
      block(
        s.start,
        s.end,
        s.standing ? _standHeight : _sitHeight,
        Paint()..color = s.standing ? AupaColors.sun : AupaColors.sitting,
      );
    }
    final outline = Paint()
      ..color = AupaColors.outline
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    for (final (start, end) in planned) {
      final rect = Rect.fromLTRB(
        range.x(start, size.width) + 1,
        size.height - _standHeight,
        range.x(end, size.width) - 1,
        size.height,
      );
      _dashed(canvas, rect, outline);
    }
    canvas.drawLine(
      Offset(0, size.height - 0.5),
      Offset(size.width, size.height - 0.5),
      Paint()..color = const Color(0xFFC3CBDD),
    );

    final x = range.x(now, size.width);
    canvas.drawLine(
      Offset(x, 0),
      Offset(x, size.height),
      Paint()
        ..color = AupaColors.ink
        ..strokeWidth = 2,
    );
    final label = TextPainter(
      text: TextSpan(
        text: nowLabel,
        style: TextStyle(
          fontFamily: bodyFamily,
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: AupaColors.ink,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    final fits = x + 8 + label.width <= size.width;
    label.paint(canvas, Offset(fits ? x + 8 : x - 8 - label.width, 0));
    label.dispose();
  }

  void _dashed(Canvas canvas, Rect r, Paint paint) {
    if (r.width <= 0) return;
    const dash = 4.0;
    for (final (a, b) in [
      (r.bottomLeft, r.topLeft),
      (r.topLeft, r.topRight),
      (r.topRight, r.bottomRight),
    ]) {
      final length = (b - a).distance;
      final step = (b - a) / length;
      for (var d = 0.0; d < length; d += dash * 2) {
        canvas.drawLine(a + step * d, a + step * min(d + dash, length), paint);
      }
    }
  }

  @override
  bool shouldRepaint(_PosturePainter old) =>
      old.now != now ||
      old.segments != segments ||
      old.planned != planned ||
      old.nowLabel != nowLabel ||
      old.range != range;
}

class _MarksPainter extends CustomPainter {
  _MarksPainter(this.marks, this.range, this.kind);

  final List<DateTime> marks;
  final _Range range;
  final ReminderKind kind;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = AupaColors.cobalt;
    final y = size.height / 2;
    canvas.drawLine(
      Offset(0, y),
      Offset(size.width, y),
      Paint()..color = AupaColors.line,
    );
    for (final at in marks) {
      final c = Offset(range.x(at, size.width), y);
      switch (kind) {
        case ReminderKind.eyes:
          canvas.drawRRect(
            RRect.fromRectAndRadius(
              Rect.fromCenter(center: c, width: 4, height: 14),
              const Radius.circular(2),
            ),
            paint,
          );
        case ReminderKind.stretch:
          canvas.drawPath(
            Path()..addPolygon([
              c.translate(0, -6.5),
              c.translate(6.5, 0),
              c.translate(0, 6.5),
              c.translate(-6.5, 0),
            ], true),
            paint,
          );
        default:
          canvas.drawCircle(c, 5, paint);
      }
    }
  }

  @override
  bool shouldRepaint(_MarksPainter old) =>
      old.marks != marks || old.range != range || old.kind != kind;
}
