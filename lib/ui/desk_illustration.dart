import 'package:material_ui/material_ui.dart';

import 'theme.dart';

/// The desk that rises and sinks with the user's posture.
class DeskIllustration extends StatelessWidget {
  const DeskIllustration({
    super.key,
    required this.raised,
    this.adjustable = true,
  });

  final bool raised;
  final bool adjustable;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(end: raised ? 1 : 0),
    duration: MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 900),
    curve: Curves.easeInOutCubic,
    builder: (context, lift, _) => ExcludeSemantics(
      child: AspectRatio(
        aspectRatio: _DeskPainter.view.width / _DeskPainter.view.height,
        child: CustomPaint(painter: _DeskPainter(lift, adjustable)),
      ),
    ),
  );
}

class _DeskPainter extends CustomPainter {
  _DeskPainter(this.lift, this.adjustable);

  static const view = Rect.fromLTWH(30, -14, 300, 258);

  final double lift;
  final bool adjustable;

  @override
  void paint(Canvas canvas, Size size) {
    canvas
      ..scale(size.width / view.width)
      ..translate(-view.left, -view.top);
    final part = Paint()..color = AupaColors.deskPart;
    final white = Paint()..color = Colors.white;
    void box(double x, double y, double w, double h, double r, Paint p) =>
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(x, y, w, h),
            Radius.circular(r),
          ),
          p,
        );

    canvas
      ..drawLine(
        const Offset(30, 241),
        const Offset(330, 241),
        Paint()
          ..color = const Color(0xFF8FA2F2)
          ..strokeWidth = 1.5,
      )
      ..save()
      ..translate(0, -60 * lift);
    box(98, 152, 8, 84, 0, part);
    box(254, 152, 8, 84, 0, part);
    box(188, 118, 12, 22, 0, part);
    box(174, 136, 40, 4, 2, part);
    box(140, 56, 108, 66, 6, Paint()..color = AupaColors.ink);
    box(146, 62, 96, 54, 2, Paint()..color = AupaColors.onCobalt);
    final text = Paint()
      ..color = AupaColors.cobalt
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    for (final (y, w) in const [(76.0, 42.0), (86.0, 62.0), (96.0, 30.0)]) {
      canvas.drawLine(Offset(156, y), Offset(156 + w, y), text);
    }
    canvas
      ..drawPath(
        Path()..addPolygon(const [
          Offset(272, 116),
          Offset(292, 116),
          Offset(289, 140),
          Offset(275, 140),
        ], true),
        Paint()..color = const Color(0x59FFFFFF),
      )
      ..drawPath(
        Path()..addPolygon(const [
          Offset(273.2, 126),
          Offset(290.8, 126),
          Offset(289, 140),
          Offset(275, 140),
        ], true),
        white,
      );
    box(56, 140, 248, 12, 4, Paint()..color = AupaColors.sun);
    canvas.restore();
    final top = adjustable ? 170.0 : 152.0;
    box(94, top, 16, 236 - top, 2, white);
    box(250, top, 16, 236 - top, 2, white);
    box(76, 234, 52, 6, 3, white);
    box(232, 234, 52, 6, 3, white);
  }

  @override
  bool shouldRepaint(_DeskPainter old) =>
      old.lift != lift || old.adjustable != adjustable;
}
