import 'dart:io';
import 'dart:ui';

import 'package:nativeapi_flutter/nativeapi_flutter.dart'
    show Application, ApplicationReopenedEvent, ApplicationSecondInstanceEvent;
import 'package:screen_retriever/screen_retriever.dart';
import 'package:window_manager/window_manager.dart';

/// What the one native window is showing. Flutter's multi-window API is still
/// experimental, so a single window changes shape instead.
enum Surface { main, panel, card, screen }

abstract interface class AppWindow {
  void start({
    required VoidCallback onBlur,
    required VoidCallback onHidden,
    required VoidCallback onReopen,
  });

  bool get isVisible;
  bool get isFocused;

  /// Whether the app has an icon in the Dock or a button in the taskbar.
  /// Turning it on brings the app to the front on macOS.
  set isListed(bool value);

  /// Reshapes the window. It must not take focus for [Surface.card].
  void shape(Surface surface, {Rect? trayIcon});
  void show({required bool focus});
  void hide();
}

/// Windows starts a second copy when the user opens the app again. That copy
/// has to stop here, after telling the first one to show itself. macOS never
/// starts a second copy.
bool isFirstInstance() =>
    !Platform.isWindows ||
    Application.instance.requestSingleInstanceLock('app.aupa', const []);

class NativeAppWindow implements AppWindow {
  static const minSize = Size(420, 560);
  static const _mainSize = Size(1180, 800);
  static const cardSize = Size(420, 196);
  static const panelSize = Size(384, 470);
  static const _margin = 14.0;

  late final Window _window;
  Rect? _mainBounds;
  Surface _surface = Surface.main;

  @override
  void start({
    required VoidCallback onBlur,
    required VoidCallback onHidden,
    required VoidCallback onReopen,
  }) {
    _window = WindowManager.instance.getCurrent()!;
    _window.title = 'Aupa';
    _applyMainChrome();
    final area = _display().workArea.toRect();
    _window.bounds = Rect.fromCenter(
      center: area.center,
      width: _mainSize.width.clamp(minSize.width, area.width),
      height: _mainSize.height.clamp(minSize.height, area.height),
    ).toNative();
    Application.instance.addListener((event) {
      // Opening the app again while it runs: from Spotlight or the Finder on
      // macOS, from the Start menu on Windows.
      if (event is ApplicationReopenedEvent ||
          event is ApplicationSecondInstanceEvent) {
        onReopen();
      }
    });
    _window.addListener((event) {
      switch (event) {
        case WindowBlurredEvent():
          onBlur();
        case WindowCloseRequestedEvent():
          // Closing only puts the app away; reminders keep running. Quit is in
          // the tray menu.
          event.request.cancel();
          _window.hide();
          onHidden();
        default:
      }
    });
  }

  @override
  bool get isVisible => _window.isVisible;

  @override
  bool get isFocused => _window.isFocused;

  @override
  set isListed(bool value) => Platform.isMacOS
      ? Application.instance.setDockIconVisible(value)
      : _window.isVisibleInTaskbar = value;

  @override
  void shape(Surface surface, {Rect? trayIcon}) {
    if (_surface == Surface.main && surface != Surface.main) {
      _mainBounds = _window.bounds.toRect();
    }
    final wasMain = _surface == Surface.main;
    _surface = surface;
    if (surface == Surface.main) {
      if (wasMain) return;
      _window.isNonActivating = false;
      _window.isAlwaysOnTop = false;
      _window.isVisibleOnAllWorkspaces = false;
      if (Platform.isMacOS) _window.setVisibleOnFullScreen(false);
      _window.setFrameless(false);
      _applyMainChrome();
      final bounds = _mainBounds;
      if (bounds != null) _window.bounds = bounds.toNative();
      return;
    }

    _window.minimumSize = const Size(1, 1).toNative();
    _window.setFrameless(true);
    _window.isResizable = false;
    _window.isAlwaysOnTop = true;
    _window.isVisibleOnAllWorkspaces = true;
    if (Platform.isMacOS) _window.setVisibleOnFullScreen(true);
    _window.isNonActivating = surface == Surface.card;
    _window.bounds = _boundsFor(surface, trayIcon).toNative();
  }

  @override
  void show({required bool focus}) {
    if (focus) {
      _window.show();
      _window.focus();
    } else {
      _window.showInactive();
    }
  }

  @override
  void hide() => _window.hide();

  void _applyMainChrome() {
    if (Platform.isMacOS) {
      // Keeps the real traffic lights over our own header.
      _window.titleBarStyle = TitleBarStyle.normal;
      _window.setContentUnderTitleBar(true);
    } else {
      _window.titleBarStyle = TitleBarStyle.hidden;
    }
    _window.isResizable = true;
    _window.minimumSize = minSize.toNative();
  }

  Rect _boundsFor(Surface surface, Rect? trayIcon) {
    final display = _display();
    final area = display.workArea.toRect();
    switch (surface) {
      case Surface.screen:
        final at = display.position.toOffset();
        return at & display.size.toSize();
      case Surface.card:
        return Platform.isMacOS
            ? Rect.fromLTWH(
                area.right - cardSize.width - _margin,
                area.top + _margin,
                cardSize.width,
                cardSize.height,
              )
            : _bottomRight(area, cardSize);
      case Surface.panel:
        if (!Platform.isMacOS || trayIcon == null || trayIcon.isEmpty) {
          return Platform.isMacOS
              ? Rect.fromLTWH(
                  area.right - panelSize.width - _margin,
                  area.top + 6,
                  panelSize.width,
                  panelSize.height,
                )
              : _bottomRight(area, panelSize);
        }
        final left = (trayIcon.center.dx - panelSize.width / 2).clamp(
          area.left + _margin,
          area.right - panelSize.width - _margin,
        );
        return Offset(left, area.top + 6) & panelSize;
      case Surface.main:
        return _mainBounds ?? _window.bounds.toRect();
    }
  }

  Rect _bottomRight(Rect area, Size size) => Rect.fromLTWH(
    area.right - size.width - _margin,
    area.bottom - size.height - _margin,
    size.width,
    size.height,
  );

  /// The display the user is working on: the one with the cursor.
  Display _display() {
    final manager = DisplayManager.instance;
    final cursor = manager.getCursorPosition().toOffset();
    for (final d in manager.getAll()) {
      if ((d.position.toOffset() & d.size.toSize()).contains(cursor)) return d;
    }
    return manager.getPrimary()!;
  }
}
