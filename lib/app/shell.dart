import 'dart:async';
import 'dart:ui' show AppExitType;

import 'package:flutter/services.dart' show ServicesBinding;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/reminder.dart';
import '../platform/app_window.dart';
import '../platform/tray.dart';
import 'providers.dart';
import 'reminder_engine.dart';

final shellProvider = NotifierProvider<Shell, Surface>(Shell.new);

/// Decides what the window shows: the app, the tray panel or a notice.
class Shell extends Notifier<Surface> {
  /// Whether the main window was open before a notice borrowed the window.
  bool _mainWasVisible = false;

  AppWindow get _window => ref.read(appWindowProvider);
  ReminderEngine get _engine => ref.read(engineProvider.notifier);

  @override
  Surface build() => Surface.main;

  /// The native window starts hidden. It opens now, or with [hidden] only when
  /// the user asks for it.
  void start({bool hidden = false}) {
    _window.start(
      onBlur: _onBlur,
      onHidden: _onClosed,
      onReopen: () => unawaited(openMain()),
    );
    ref
        .read(trayProvider)
        .start(
          onClick: togglePanel,
          onOpen: openMain,
          onMute: toggleMute,
          onQuit: quit,
        );
    ref.listen(engineProvider, (before, after) {
      if (before?.current != after.current) unawaited(_onNotice(after.current));
      if ((before?.iconPending.isEmpty ?? true) != after.iconPending.isEmpty) {
        ref.read(trayProvider).setPending(after.iconPending.isNotEmpty);
      }
    });
    if (hidden) {
      _onClosed();
    } else {
      unawaited(openMain());
    }
    _engine.start();
  }

  void setTrayLabels(TrayLabels labels) =>
      ref.read(trayProvider).setLabels(labels);

  void toggleMute() {
    final muted =
        ref.read(settingsProvider).value?.isMuted(ref.read(nowProvider)) ??
        false;
    unawaited(muted ? _engine.unmute() : _engine.muteForAnHour());
  }

  Future<void> openMain() async {
    _mainWasVisible = true;
    if (state == Surface.screen) {
      // The app opens when the break is over.
      _window.isListed = true;
      return;
    }
    await _switchTo(Surface.main);
    _window.isListed = true;
    _window.show(focus: true);
  }

  Future<void> togglePanel() async {
    if (state == Surface.panel && _window.isVisible) return closePanel();
    if (ref.read(engineProvider).current != null) return;
    _rememberMain();
    await _switchTo(Surface.panel, trayIcon: ref.read(trayProvider).bounds);
    _window.show(focus: true);
  }

  Future<void> closePanel() async {
    if (state == Surface.panel) await _restoreMain();
  }

  Future<void> quit() =>
      ServicesBinding.instance.exitApplication(AppExitType.required);

  Future<void> _onNotice(Notice? notice) async {
    if (notice == null) {
      if (state == Surface.card || state == Surface.screen) {
        await _restoreMain();
      }
      return;
    }
    if (notice.level == NoticeLevel.fullscreen) {
      _rememberMain();
      await _switchTo(Surface.screen);
      _window.show(focus: true);
    } else if (state == Surface.main && _window.isFocused) {
      // The app is in front, so it shows the card inside its own window.
    } else {
      await _showCard();
    }
  }

  Future<void> _showCard() async {
    _rememberMain();
    // Hidden while it changes shape, so that it never flashes half resized.
    _window.hide();
    await _switchTo(Surface.card);
    _window.show(focus: false);
  }

  /// With the window closed, only the icon next to the clock is left.
  void _onClosed() {
    _mainWasVisible = false;
    _window.isListed = false;
  }

  void _onBlur() {
    if (state == Surface.panel) {
      unawaited(closePanel());
    } else if (state == Surface.main &&
        ref.read(engineProvider).current?.level == NoticeLevel.card) {
      unawaited(_showCard());
    }
  }

  void _rememberMain() {
    if (state == Surface.main) _mainWasVisible = _window.isVisible;
  }

  Future<void> _restoreMain() async {
    final focused = _window.isFocused && state == Surface.screen;
    _window.hide();
    await _switchTo(Surface.main);
    if (_mainWasVisible) _window.show(focus: focused);
  }

  /// Builds the new content first and reshapes the window afterwards.
  Future<void> _switchTo(Surface surface, {Rect? trayIcon}) async {
    state = surface;
    // Flutter draws no frames on its own while the window is hidden, so force
    // one, and never let a missing frame hold back a reminder.
    WidgetsBinding.instance.scheduleForcedFrame();
    await WidgetsBinding.instance.endOfFrame.timeout(
      const Duration(milliseconds: 120),
      onTimeout: () {},
    );
    _window.shape(surface, trayIcon: trayIcon);
  }
}
