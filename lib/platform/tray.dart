import 'dart:io';
import 'dart:ui' show Rect, Size, VoidCallback;

import 'package:nativeapi_flutter/nativeapi_flutter.dart'
    show RectangleToRect, SizeToNative;
import 'package:tray_manager/tray_manager.dart';

class TrayLabels {
  const TrayLabels({
    required this.open,
    required this.mute,
    required this.quit,
    required this.tooltip,
  });

  final String open;
  final String mute;
  final String quit;
  final String tooltip;
}

/// The menu bar icon on macOS and the notification area icon on Windows.
class Tray {
  // Both are kept alive on purpose: a collected wrapper removes the icon.
  TrayIcon? _icon;
  Menu? _menu;
  final _items = <MenuItem>[];

  void start({
    required VoidCallback onClick,
    required VoidCallback onOpen,
    required VoidCallback onMute,
    required VoidCallback onQuit,
  }) {
    final icon = TrayIcon.create();
    final menu = Menu.create();
    if (icon == null || menu == null) return;
    for (final action in [onOpen, onMute, onQuit]) {
      final item = MenuItem.createWithLabelAndType('', MenuItemType.normal)!;
      item.addListener((event) {
        if (event is MenuItemClickedEvent) action();
      });
      if (action == onQuit) menu.addSeparator();
      menu.addItem(item);
      _items.add(item);
    }
    icon.addListener((event) {
      if (event is TrayIconClickedEvent) onClick();
    });
    icon.setContextMenu(menu);
    icon.setContextMenuTrigger(ContextMenuTrigger.rightClicked);
    _icon = icon;
    _menu = menu;
    setPending(false);
    icon.setVisible(true);
  }

  Rect? get bounds => _icon?.getBounds().toRect();

  void setLabels(TrayLabels labels) {
    if (_menu == null) return;
    _items[0].label = labels.open;
    _items[1].label = labels.mute;
    _items[2].label = labels.quit;
    _icon!.setTooltip(labels.tooltip);
  }

  /// Shows a dot on the icon while something is waiting.
  void setPending(bool pending) {
    final icon = _icon;
    if (icon == null) return;
    final name = pending ? 'tray_pending' : 'tray';
    // macOS recolours a black template image to match the menu bar.
    final suffix = Platform.isMacOS ? 'mac' : 'win';
    icon.icon = ImageAsset.fromAsset('assets/${name}_$suffix.png');
    icon.isIconTemplate = Platform.isMacOS;
    if (Platform.isMacOS) icon.iconSize = const Size(18, 18).toNative();
  }
}
