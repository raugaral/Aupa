import 'dart:io';

import 'package:launch_at_startup/launch_at_startup.dart';

/// Whether the app opens when the user logs in. The system owns this setting,
/// so it is always read from there and never stored in the database.
class LoginItem {
  const LoginItem();

  bool get isSupported => LaunchAtLogin.isSupported();

  bool get isEnabled => _with((l) => l.isEnabled);

  bool setEnabled(bool on) => _with((l) => on ? l.enable() : l.disable());

  /// Whether the system opened this run of the app at login. On Windows the
  /// registered command carries the argument; on macOS the app delegate adds it.
  static bool openedTheApp(List<String> arguments) =>
      arguments.contains(_argument);

  static const _argument = '--at-login';

  bool _with(bool Function(LaunchAtLogin) use) {
    if (!isSupported) return false;
    final item = LaunchAtLogin.create();
    if (item == null) return false;
    try {
      if (Platform.isWindows) {
        item.setProgram(Platform.resolvedExecutable, const [_argument]);
      }
      return use(item);
    } finally {
      item.dispose();
    }
  }
}
