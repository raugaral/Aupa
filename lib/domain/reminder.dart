/// What a reminder is about. The UI maps each kind to an icon and a
/// translated name; the domain never holds user-facing copy.
enum ReminderKind { stand, eyes, water, stretch, posture, custom }

/// How insistent a reminder is.
enum NoticeLevel {
  /// Only the tray icon changes.
  icon,

  /// A small card in the corner that never takes keyboard focus.
  card,

  /// Covers the screen until the user finishes or skips.
  fullscreen,
}

class Reminder {
  const Reminder({
    required this.id,
    required this.kind,
    required this.intervalMinutes,
    required this.level,
    required this.enabled,
    required this.sortOrder,
    this.customName,
    this.nextDueAt,
  });

  final String id;
  final ReminderKind kind;
  final String? customName;
  final int intervalMinutes;
  final NoticeLevel level;
  final bool enabled;
  final int sortOrder;

  /// An absolute time rather than a countdown, so that it survives the laptop
  /// going to sleep and the app restarting.
  final DateTime? nextDueAt;

  Duration get interval => Duration(minutes: intervalMinutes);

  Reminder copyWith({
    int? intervalMinutes,
    NoticeLevel? level,
    bool? enabled,
    String? customName,
    DateTime? nextDueAt,
  }) => Reminder(
    id: id,
    kind: kind,
    customName: customName ?? this.customName,
    intervalMinutes: intervalMinutes ?? this.intervalMinutes,
    level: level ?? this.level,
    enabled: enabled ?? this.enabled,
    sortOrder: sortOrder,
    nextDueAt: nextDueAt ?? this.nextDueAt,
  );
}
