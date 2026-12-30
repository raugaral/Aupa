import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../app/reminder_engine.dart';
import '../../domain/app_settings.dart';
import '../../domain/reminder.dart';
import '../../l10n/app_localizations.dart';
import '../../ui/reminder_text.dart';
import '../../ui/theme.dart';
import '../notice/notice_text.dart';

/// Covers the whole display. Eye breaks count down 20 seconds; any other
/// reminder waits for an answer. Escape always gets out.
class BreakScreen extends ConsumerStatefulWidget {
  const BreakScreen({
    super.key,
    required this.reminder,
    required this.settings,
  });

  final Reminder reminder;
  final AppSettings settings;

  @override
  ConsumerState<BreakScreen> createState() => _BreakScreenState();
}

class _BreakScreenState extends ConsumerState<BreakScreen> {
  static const _seconds = 20;
  static const _goodbye = Duration(milliseconds: 1600);

  Timer? _timer;
  int _left = _seconds;

  bool get _isEyes => widget.reminder.kind == ReminderKind.eyes;
  bool get _finished => _isEyes && _left == 0;
  ReminderEngine get _engine => ref.read(engineProvider.notifier);

  @override
  void initState() {
    super.initState();
    if (_isEyes) {
      _timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _tick() {
    setState(() => _left--);
    if (_left > 0) return;
    _timer?.cancel();
    // Closes by itself: the user is looking out of the window.
    _timer = Timer(_goodbye, _done);
  }

  void _done() => unawaited(_engine.complete(widget.reminder));

  void _leave() =>
      _finished ? _done() : unawaited(_engine.skip(widget.reminder));

  @override
  Widget build(BuildContext context) {
    final t = L10n.of(context);
    final text = NoticeText.of(
      widget.reminder,
      t,
      settings: widget.settings,
      summary: ref.watch(summaryProvider),
      now: ref.watch(nowProvider),
    );
    final title = !_isEyes
        ? text.title
        : _finished
        ? t.eyeDoneTitle
        : t.eyeTitle;
    return CallbackShortcuts(
      bindings: {const SingleActivator(LogicalKeyboardKey.escape): _leave},
      child: Focus(
        autofocus: true,
        child: Material(
          color: AupaColors.night,
          child: CustomPaint(
            painter: const _HorizonPainter(),
            child: LayoutBuilder(
              builder: (context, box) => SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: box.maxHeight),
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Semantics(
                          header: true,
                          child: Text(
                            title,
                            textAlign: TextAlign.center,
                            style: heading(
                              box.maxWidth < 700 ? 38 : 58,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 480),
                          child: Text(
                            text.body,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 18,
                              color: Color(0xFFCFD8FF),
                            ),
                          ),
                        ),
                        const SizedBox(height: 36),
                        if (_isEyes)
                          _Countdown(left: _left, total: _seconds)
                        else
                          Icon(
                            widget.reminder.icon(widget.settings),
                            size: 130,
                            color: AupaColors.sun,
                          ),
                        const SizedBox(height: 44),
                        Wrap(
                          alignment: WrapAlignment.center,
                          spacing: 12,
                          runSpacing: 12,
                          children: [
                            if (!_isEyes)
                              FilledButton(
                                style: sunButton,
                                onPressed: _done,
                                child: Text(text.done),
                              ),
                            if (!_finished)
                              FilledButton(
                                style: softButton,
                                onPressed: () =>
                                    _engine.snooze(widget.reminder),
                                child: Text(t.actSnooze),
                              ),
                            FilledButton(
                              style: FilledButton.styleFrom(
                                backgroundColor: AupaColors.night,
                                foregroundColor: Colors.white,
                              ),
                              onPressed: _leave,
                              child: Text(t.backToWork),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Countdown extends StatelessWidget {
  const _Countdown({required this.left, required this.total});

  final int left;
  final int total;

  @override
  Widget build(BuildContext context) {
    final t = L10n.of(context);
    return Semantics(
      label: t.secondsLeft(left),
      child: ExcludeSemantics(
        child: SizedBox.square(
          dimension: 220,
          child: Stack(
            fit: StackFit.expand,
            children: [
              const DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AupaColors.night,
                ),
              ),
              CircularProgressIndicator(
                value: left / total,
                strokeWidth: 8,
                color: AupaColors.sun,
                backgroundColor: const Color(0xFF3A4A94),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('$left', style: heading(88, color: Colors.white)),
                  Text(
                    t.seconds,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Color(0xFFCFD8FF),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Three rows of hills: something far away to look at.
class _HorizonPainter extends CustomPainter {
  const _HorizonPainter();

  @override
  void paint(Canvas canvas, Size size) {
    void hills(List<(double, double)> points, Color color) {
      Offset at((double, double) p) =>
          Offset(p.$1 * size.width, size.height * (.5 + p.$2 * .5));
      final path = Path()..moveTo(0, at(points.first).dy);
      for (final p in points.skip(1)) {
        final to = at(p);
        path.lineTo(to.dx, to.dy);
      }
      path
        ..lineTo(size.width, size.height)
        ..lineTo(0, size.height)
        ..close();
      canvas.drawPath(path, Paint()..color = color);
    }

    hills(const [
      (0, .38), (.12, .24), (.23, .36), (.37, .15), (.5, .32), //
      (.63, .21), (.77, .37), (.88, .23), (1, .35),
    ], const Color(0xFF1C2A66));
    hills(const [
      (0, .58), (.15, .42), (.3, .56), (.44, .44), (.59, .59), //
      (.75, .45), (.88, .57), (1, .48),
    ], const Color(0xFF22379A));
    hills(const [
      (0, .8),
      (.2, .74),
      (.45, .81),
      (.7, .73),
      (1, .79),
    ], AupaColors.cobalt);
  }

  @override
  bool shouldRepaint(_HorizonPainter old) => false;
}
