import 'dart:ffi';
import 'dart:io';

import 'package:ffi/ffi.dart';

/// How long ago the user last touched the keyboard or mouse, in any app.
/// Reads a system counter only: no permission is needed and no input is seen.
abstract interface class IdleTime {
  factory IdleTime.system() {
    if (Platform.isMacOS) return _MacIdleTime();
    if (Platform.isWindows) return _WindowsIdleTime();
    return const NeverIdle();
  }

  Duration read();
}

class NeverIdle implements IdleTime {
  const NeverIdle();

  @override
  Duration read() => Duration.zero;
}

class _MacIdleTime implements IdleTime {
  static const _hidSystemState = 1;
  static const _anyInput = 0xFFFFFFFF;

  final _secondsSince =
      DynamicLibrary.open(
        '/System/Library/Frameworks/CoreGraphics.framework/CoreGraphics',
      ).lookupFunction<
        Double Function(Int32, Uint32),
        double Function(int, int)
      >('CGEventSourceSecondsSinceLastEventType');

  @override
  Duration read() => Duration(
    milliseconds: (_secondsSince(_hidSystemState, _anyInput) * 1000).round(),
  );
}

final class _LastInputInfo extends Struct {
  @Uint32()
  external int size;
  @Uint32()
  external int tick;
}

class _WindowsIdleTime implements IdleTime {
  final _lastInput = DynamicLibrary.open('user32.dll')
      .lookupFunction<
        Int32 Function(Pointer<_LastInputInfo>),
        int Function(Pointer<_LastInputInfo>)
      >('GetLastInputInfo');
  final _tickCount = DynamicLibrary.open('kernel32.dll')
      .lookupFunction<Uint32 Function(), int Function()>('GetTickCount');

  @override
  Duration read() {
    final info = calloc<_LastInputInfo>();
    try {
      info.ref.size = sizeOf<_LastInputInfo>();
      if (_lastInput(info) == 0) return Duration.zero;
      // Both counters are 32 bits wide and wrap every 49.7 days.
      return Duration(
        milliseconds: (_tickCount() - info.ref.tick) & 0xFFFFFFFF,
      );
    } finally {
      calloc.free(info);
    }
  }
}
