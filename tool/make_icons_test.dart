// Draws the app and tray icons. Run it after changing them:
//   fvm flutter test tool/make_icons_test.dart
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';

const _cobalt = Color(0xFF2746D8);
const _sun = Color(0xFFFFC83D);

/// A desk with an arrow over it, in a 24 by 24 box.
void _desk(Canvas canvas, {required Color desk, required Color arrow}) {
  Paint stroke(Color color) => Paint()
    ..color = color
    ..style = PaintingStyle.stroke
    ..strokeWidth = 2.1
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round;
  canvas
    ..drawPath(
      Path()
        ..moveTo(6, 13.5)
        ..lineTo(6, 21)
        ..moveTo(18, 13.5)
        ..lineTo(18, 21),
      stroke(arrow),
    )
    ..drawLine(const Offset(3, 12.5), const Offset(21, 12.5), stroke(desk))
    ..drawPath(
      Path()
        ..moveTo(12, 9)
        ..lineTo(12, 3)
        ..moveTo(9, 6)
        ..lineTo(12, 3)
        ..lineTo(15, 6),
      stroke(arrow),
    );
}

Future<Uint8List> _png(int size, void Function(Canvas) draw) async {
  final recorder = PictureRecorder();
  draw(Canvas(recorder));
  final image = await recorder.endRecording().toImage(size, size);
  final data = await image.toByteData(format: ImageByteFormat.png);
  image.dispose();
  return data!.buffer.asUint8List();
}

Future<Uint8List> _app(int size, {required double margin}) =>
    _png(size, (canvas) {
      canvas.scale(size / 1024);
      final side = 1024 - margin * 2;
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(margin, margin, side, side),
          Radius.circular(side * .225),
        ),
        Paint()..color = _cobalt,
      );
      final scale = side * .62 / 24;
      canvas
        ..translate(512 - 12 * scale, 512 - 12 * scale)
        ..scale(scale);
      _desk(canvas, desk: _sun, arrow: const Color(0xFFFFFFFF));
    });

Future<Uint8List> _tray(int size, {required bool mac, required bool pending}) =>
    _png(size, (canvas) {
      canvas.scale(size / 24);
      if (mac) {
        const black = Color(0xFF000000);
        _desk(canvas, desk: black, arrow: black);
      } else {
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            const Rect.fromLTWH(0, 0, 24, 24),
            const Radius.circular(5),
          ),
          Paint()..color = _cobalt,
        );
        canvas
          ..save()
          ..translate(3, 3)
          ..scale(.75);
        _desk(canvas, desk: _sun, arrow: const Color(0xFFFFFFFF));
        canvas.restore();
      }
      if (!pending) return;
      canvas
        ..saveLayer(null, Paint()..blendMode = BlendMode.dstOut)
        ..drawCircle(const Offset(19.5, 4.5), 6, Paint())
        ..restore()
        ..drawCircle(
          const Offset(19.5, 4.5),
          4.3,
          Paint()..color = mac ? const Color(0xFF000000) : _sun,
        );
    });

/// An .ico file is a small index in front of ordinary PNG files.
Uint8List _ico(Map<int, Uint8List> images) {
  final header = BytesBuilder();
  void u16(int v) => header.add([v & 255, v >> 8 & 255]);
  void u32(int v) =>
      header.add([v & 255, v >> 8 & 255, v >> 16 & 255, v >> 24 & 255]);
  u16(0);
  u16(1);
  u16(images.length);
  var offset = 6 + 16 * images.length;
  images.forEach((size, png) {
    header.add([size & 255, size & 255, 0, 0]);
    u16(1);
    u16(32);
    u32(png.length);
    u32(offset);
    offset += png.length;
  });
  images.values.forEach(header.add);
  return header.toBytes();
}

void main() {
  testWidgets('draws the icons', (tester) async {
    await tester.runAsync(() async {
      const mac = 'macos/Runner/Assets.xcassets/AppIcon.appiconset';
      for (final size in [16, 32, 64, 128, 256, 512, 1024]) {
        final png = await _app(size, margin: 100);
        File('$mac/app_icon_$size.png').writeAsBytesSync(png);
      }
      File('windows/runner/resources/app_icon.ico').writeAsBytesSync(
        _ico({
          for (final size in [16, 24, 32, 48, 256])
            size: await _app(size, margin: 24),
        }),
      );
      for (final pending in [false, true]) {
        final name = pending ? 'tray_pending' : 'tray';
        File('assets/${name}_mac.png')
            .writeAsBytesSync(await _tray(54, mac: true, pending: pending));
        File('assets/${name}_win.png')
            .writeAsBytesSync(await _tray(48, mac: false, pending: pending));
      }
    });
  });
}
