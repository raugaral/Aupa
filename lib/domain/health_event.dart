import 'reminder.dart';

enum EventAction {
  /// The healthy thing happened. For [ReminderKind.stand]: the user stood up.
  done,

  /// Only for [ReminderKind.stand]: the user sat down.
  sat,
  skipped,
  snoozed,
}

/// One entry of the append-only log. Totals and the day line are always
/// derived from these, never stored.
class HealthEvent {
  const HealthEvent({
    required this.id,
    required this.kind,
    required this.action,
    required this.at,
    this.reminderId,
  });

  final String id;
  final String? reminderId;
  final ReminderKind kind;
  final EventAction action;
  final DateTime at;
}
