import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'app/aupa_app.dart';
import 'app/shell.dart';
import 'platform/app_window.dart';
import 'platform/login_item.dart';

void main(List<String> arguments) {
  WidgetsFlutterBinding.ensureInitialized();
  if (!isFirstInstance()) exit(0);
  // Riverpod pauses providers nobody listens to. This listener keeps the
  // reminders running whatever the window shows.
  final container = ProviderContainer()..listen(shellProvider, (_, _) {});
  container
      .read(shellProvider.notifier)
      .start(hidden: LoginItem.openedTheApp(arguments));
  runApp(
    UncontrolledProviderScope(container: container, child: const AupaApp()),
  );
}
