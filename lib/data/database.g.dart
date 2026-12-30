// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $RemindersTable extends Reminders
    with TableInfo<$RemindersTable, Reminder> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RemindersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<ReminderKind, String> kind =
      GeneratedColumn<String>(
        'kind',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<ReminderKind>($RemindersTable.$converterkind);
  static const VerificationMeta _customNameMeta = const VerificationMeta(
    'customName',
  );
  @override
  late final GeneratedColumn<String> customName = GeneratedColumn<String>(
    'custom_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _intervalMinutesMeta = const VerificationMeta(
    'intervalMinutes',
  );
  @override
  late final GeneratedColumn<int> intervalMinutes = GeneratedColumn<int>(
    'interval_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<NoticeLevel, String> level =
      GeneratedColumn<String>(
        'level',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<NoticeLevel>($RemindersTable.$converterlevel);
  static const VerificationMeta _enabledMeta = const VerificationMeta(
    'enabled',
  );
  @override
  late final GeneratedColumn<bool> enabled = GeneratedColumn<bool>(
    'enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("enabled" IN (0, 1))',
    ),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nextDueAtMeta = const VerificationMeta(
    'nextDueAt',
  );
  @override
  late final GeneratedColumn<DateTime> nextDueAt = GeneratedColumn<DateTime>(
    'next_due_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    kind,
    customName,
    intervalMinutes,
    level,
    enabled,
    sortOrder,
    nextDueAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reminders';
  @override
  VerificationContext validateIntegrity(
    Insertable<Reminder> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('custom_name')) {
      context.handle(
        _customNameMeta,
        customName.isAcceptableOrUnknown(data['custom_name']!, _customNameMeta),
      );
    }
    if (data.containsKey('interval_minutes')) {
      context.handle(
        _intervalMinutesMeta,
        intervalMinutes.isAcceptableOrUnknown(
          data['interval_minutes']!,
          _intervalMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_intervalMinutesMeta);
    }
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
      );
    } else if (isInserting) {
      context.missing(_enabledMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_sortOrderMeta);
    }
    if (data.containsKey('next_due_at')) {
      context.handle(
        _nextDueAtMeta,
        nextDueAt.isAcceptableOrUnknown(data['next_due_at']!, _nextDueAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Reminder map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Reminder(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      kind: $RemindersTable.$converterkind.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}kind'],
        )!,
      ),
      intervalMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}interval_minutes'],
      )!,
      level: $RemindersTable.$converterlevel.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}level'],
        )!,
      ),
      enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enabled'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      customName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}custom_name'],
      ),
      nextDueAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}next_due_at'],
      ),
    );
  }

  @override
  $RemindersTable createAlias(String alias) {
    return $RemindersTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<ReminderKind, String, String> $converterkind =
      const EnumNameConverter<ReminderKind>(ReminderKind.values);
  static JsonTypeConverter2<NoticeLevel, String, String> $converterlevel =
      const EnumNameConverter<NoticeLevel>(NoticeLevel.values);
}

class RemindersCompanion extends UpdateCompanion<Reminder> {
  final Value<String> id;
  final Value<ReminderKind> kind;
  final Value<String?> customName;
  final Value<int> intervalMinutes;
  final Value<NoticeLevel> level;
  final Value<bool> enabled;
  final Value<int> sortOrder;
  final Value<DateTime?> nextDueAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const RemindersCompanion({
    this.id = const Value.absent(),
    this.kind = const Value.absent(),
    this.customName = const Value.absent(),
    this.intervalMinutes = const Value.absent(),
    this.level = const Value.absent(),
    this.enabled = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.nextDueAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RemindersCompanion.insert({
    required String id,
    required ReminderKind kind,
    this.customName = const Value.absent(),
    required int intervalMinutes,
    required NoticeLevel level,
    required bool enabled,
    required int sortOrder,
    this.nextDueAt = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       kind = Value(kind),
       intervalMinutes = Value(intervalMinutes),
       level = Value(level),
       enabled = Value(enabled),
       sortOrder = Value(sortOrder),
       updatedAt = Value(updatedAt);
  static Insertable<Reminder> custom({
    Expression<String>? id,
    Expression<String>? kind,
    Expression<String>? customName,
    Expression<int>? intervalMinutes,
    Expression<String>? level,
    Expression<bool>? enabled,
    Expression<int>? sortOrder,
    Expression<DateTime>? nextDueAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (kind != null) 'kind': kind,
      if (customName != null) 'custom_name': customName,
      if (intervalMinutes != null) 'interval_minutes': intervalMinutes,
      if (level != null) 'level': level,
      if (enabled != null) 'enabled': enabled,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (nextDueAt != null) 'next_due_at': nextDueAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RemindersCompanion copyWith({
    Value<String>? id,
    Value<ReminderKind>? kind,
    Value<String?>? customName,
    Value<int>? intervalMinutes,
    Value<NoticeLevel>? level,
    Value<bool>? enabled,
    Value<int>? sortOrder,
    Value<DateTime?>? nextDueAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return RemindersCompanion(
      id: id ?? this.id,
      kind: kind ?? this.kind,
      customName: customName ?? this.customName,
      intervalMinutes: intervalMinutes ?? this.intervalMinutes,
      level: level ?? this.level,
      enabled: enabled ?? this.enabled,
      sortOrder: sortOrder ?? this.sortOrder,
      nextDueAt: nextDueAt ?? this.nextDueAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(
        $RemindersTable.$converterkind.toSql(kind.value),
      );
    }
    if (customName.present) {
      map['custom_name'] = Variable<String>(customName.value);
    }
    if (intervalMinutes.present) {
      map['interval_minutes'] = Variable<int>(intervalMinutes.value);
    }
    if (level.present) {
      map['level'] = Variable<String>(
        $RemindersTable.$converterlevel.toSql(level.value),
      );
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (nextDueAt.present) {
      map['next_due_at'] = Variable<DateTime>(nextDueAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RemindersCompanion(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('customName: $customName, ')
          ..write('intervalMinutes: $intervalMinutes, ')
          ..write('level: $level, ')
          ..write('enabled: $enabled, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('nextDueAt: $nextDueAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EventsTable extends Events with TableInfo<$EventsTable, HealthEvent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reminderIdMeta = const VerificationMeta(
    'reminderId',
  );
  @override
  late final GeneratedColumn<String> reminderId = GeneratedColumn<String>(
    'reminder_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<ReminderKind, String> kind =
      GeneratedColumn<String>(
        'kind',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<ReminderKind>($EventsTable.$converterkind);
  @override
  late final GeneratedColumnWithTypeConverter<EventAction, String> action =
      GeneratedColumn<String>(
        'action',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<EventAction>($EventsTable.$converteraction);
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, reminderId, kind, action, at];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'events';
  @override
  VerificationContext validateIntegrity(
    Insertable<HealthEvent> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('reminder_id')) {
      context.handle(
        _reminderIdMeta,
        reminderId.isAcceptableOrUnknown(data['reminder_id']!, _reminderIdMeta),
      );
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HealthEvent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HealthEvent(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      kind: $EventsTable.$converterkind.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}kind'],
        )!,
      ),
      action: $EventsTable.$converteraction.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}action'],
        )!,
      ),
      at: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}at'],
      )!,
      reminderId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reminder_id'],
      ),
    );
  }

  @override
  $EventsTable createAlias(String alias) {
    return $EventsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<ReminderKind, String, String> $converterkind =
      const EnumNameConverter<ReminderKind>(ReminderKind.values);
  static JsonTypeConverter2<EventAction, String, String> $converteraction =
      const EnumNameConverter<EventAction>(EventAction.values);
}

class EventsCompanion extends UpdateCompanion<HealthEvent> {
  final Value<String> id;
  final Value<String?> reminderId;
  final Value<ReminderKind> kind;
  final Value<EventAction> action;
  final Value<DateTime> at;
  final Value<int> rowid;
  const EventsCompanion({
    this.id = const Value.absent(),
    this.reminderId = const Value.absent(),
    this.kind = const Value.absent(),
    this.action = const Value.absent(),
    this.at = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EventsCompanion.insert({
    required String id,
    this.reminderId = const Value.absent(),
    required ReminderKind kind,
    required EventAction action,
    required DateTime at,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       kind = Value(kind),
       action = Value(action),
       at = Value(at);
  static Insertable<HealthEvent> custom({
    Expression<String>? id,
    Expression<String>? reminderId,
    Expression<String>? kind,
    Expression<String>? action,
    Expression<DateTime>? at,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (reminderId != null) 'reminder_id': reminderId,
      if (kind != null) 'kind': kind,
      if (action != null) 'action': action,
      if (at != null) 'at': at,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EventsCompanion copyWith({
    Value<String>? id,
    Value<String?>? reminderId,
    Value<ReminderKind>? kind,
    Value<EventAction>? action,
    Value<DateTime>? at,
    Value<int>? rowid,
  }) {
    return EventsCompanion(
      id: id ?? this.id,
      reminderId: reminderId ?? this.reminderId,
      kind: kind ?? this.kind,
      action: action ?? this.action,
      at: at ?? this.at,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (reminderId.present) {
      map['reminder_id'] = Variable<String>(reminderId.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(
        $EventsTable.$converterkind.toSql(kind.value),
      );
    }
    if (action.present) {
      map['action'] = Variable<String>(
        $EventsTable.$converteraction.toSql(action.value),
      );
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EventsCompanion(')
          ..write('id: $id, ')
          ..write('reminderId: $reminderId, ')
          ..write('kind: $kind, ')
          ..write('action: $action, ')
          ..write('at: $at, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SettingsTable extends Settings
    with TableInfo<$SettingsTable, AppSettings> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _onboardedMeta = const VerificationMeta(
    'onboarded',
  );
  @override
  late final GeneratedColumn<bool> onboarded = GeneratedColumn<bool>(
    'onboarded',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("onboarded" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _adjustableDeskMeta = const VerificationMeta(
    'adjustableDesk',
  );
  @override
  late final GeneratedColumn<bool> adjustableDesk = GeneratedColumn<bool>(
    'adjustable_desk',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("adjustable_desk" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _sittingCmMeta = const VerificationMeta(
    'sittingCm',
  );
  @override
  late final GeneratedColumn<int> sittingCm = GeneratedColumn<int>(
    'sitting_cm',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(74),
  );
  static const VerificationMeta _standingCmMeta = const VerificationMeta(
    'standingCm',
  );
  @override
  late final GeneratedColumn<int> standingCm = GeneratedColumn<int>(
    'standing_cm',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(112),
  );
  static const VerificationMeta _standMinutesMeta = const VerificationMeta(
    'standMinutes',
  );
  @override
  late final GeneratedColumn<int> standMinutes = GeneratedColumn<int>(
    'stand_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(30),
  );
  static const VerificationMeta _waterGoalMeta = const VerificationMeta(
    'waterGoal',
  );
  @override
  late final GeneratedColumn<int> waterGoal = GeneratedColumn<int>(
    'water_goal',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(8),
  );
  static const VerificationMeta _workStartMinuteMeta = const VerificationMeta(
    'workStartMinute',
  );
  @override
  late final GeneratedColumn<int> workStartMinute = GeneratedColumn<int>(
    'work_start_minute',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(510),
  );
  static const VerificationMeta _workEndMinuteMeta = const VerificationMeta(
    'workEndMinute',
  );
  @override
  late final GeneratedColumn<int> workEndMinute = GeneratedColumn<int>(
    'work_end_minute',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1050),
  );
  static const VerificationMeta _workDaysMaskMeta = const VerificationMeta(
    'workDaysMask',
  );
  @override
  late final GeneratedColumn<int> workDaysMask = GeneratedColumn<int>(
    'work_days_mask',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0x1F),
  );
  static const VerificationMeta _skipWhenAwayMeta = const VerificationMeta(
    'skipWhenAway',
  );
  @override
  late final GeneratedColumn<bool> skipWhenAway = GeneratedColumn<bool>(
    'skip_when_away',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("skip_when_away" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _localeCodeMeta = const VerificationMeta(
    'localeCode',
  );
  @override
  late final GeneratedColumn<String> localeCode = GeneratedColumn<String>(
    'locale_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _mutedUntilMeta = const VerificationMeta(
    'mutedUntil',
  );
  @override
  late final GeneratedColumn<DateTime> mutedUntil = GeneratedColumn<DateTime>(
    'muted_until',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    onboarded,
    adjustableDesk,
    sittingCm,
    standingCm,
    standMinutes,
    waterGoal,
    workStartMinute,
    workEndMinute,
    workDaysMask,
    skipWhenAway,
    localeCode,
    mutedUntil,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppSettings> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('onboarded')) {
      context.handle(
        _onboardedMeta,
        onboarded.isAcceptableOrUnknown(data['onboarded']!, _onboardedMeta),
      );
    }
    if (data.containsKey('adjustable_desk')) {
      context.handle(
        _adjustableDeskMeta,
        adjustableDesk.isAcceptableOrUnknown(
          data['adjustable_desk']!,
          _adjustableDeskMeta,
        ),
      );
    }
    if (data.containsKey('sitting_cm')) {
      context.handle(
        _sittingCmMeta,
        sittingCm.isAcceptableOrUnknown(data['sitting_cm']!, _sittingCmMeta),
      );
    }
    if (data.containsKey('standing_cm')) {
      context.handle(
        _standingCmMeta,
        standingCm.isAcceptableOrUnknown(data['standing_cm']!, _standingCmMeta),
      );
    }
    if (data.containsKey('stand_minutes')) {
      context.handle(
        _standMinutesMeta,
        standMinutes.isAcceptableOrUnknown(
          data['stand_minutes']!,
          _standMinutesMeta,
        ),
      );
    }
    if (data.containsKey('water_goal')) {
      context.handle(
        _waterGoalMeta,
        waterGoal.isAcceptableOrUnknown(data['water_goal']!, _waterGoalMeta),
      );
    }
    if (data.containsKey('work_start_minute')) {
      context.handle(
        _workStartMinuteMeta,
        workStartMinute.isAcceptableOrUnknown(
          data['work_start_minute']!,
          _workStartMinuteMeta,
        ),
      );
    }
    if (data.containsKey('work_end_minute')) {
      context.handle(
        _workEndMinuteMeta,
        workEndMinute.isAcceptableOrUnknown(
          data['work_end_minute']!,
          _workEndMinuteMeta,
        ),
      );
    }
    if (data.containsKey('work_days_mask')) {
      context.handle(
        _workDaysMaskMeta,
        workDaysMask.isAcceptableOrUnknown(
          data['work_days_mask']!,
          _workDaysMaskMeta,
        ),
      );
    }
    if (data.containsKey('skip_when_away')) {
      context.handle(
        _skipWhenAwayMeta,
        skipWhenAway.isAcceptableOrUnknown(
          data['skip_when_away']!,
          _skipWhenAwayMeta,
        ),
      );
    }
    if (data.containsKey('locale_code')) {
      context.handle(
        _localeCodeMeta,
        localeCode.isAcceptableOrUnknown(data['locale_code']!, _localeCodeMeta),
      );
    }
    if (data.containsKey('muted_until')) {
      context.handle(
        _mutedUntilMeta,
        mutedUntil.isAcceptableOrUnknown(data['muted_until']!, _mutedUntilMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppSettings map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSettings(
      onboarded: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}onboarded'],
      )!,
      adjustableDesk: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}adjustable_desk'],
      )!,
      sittingCm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sitting_cm'],
      )!,
      standingCm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}standing_cm'],
      )!,
      standMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}stand_minutes'],
      )!,
      waterGoal: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}water_goal'],
      )!,
      workStartMinute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}work_start_minute'],
      )!,
      workEndMinute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}work_end_minute'],
      )!,
      workDaysMask: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}work_days_mask'],
      )!,
      skipWhenAway: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}skip_when_away'],
      )!,
      localeCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}locale_code'],
      ),
      mutedUntil: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}muted_until'],
      ),
    );
  }

  @override
  $SettingsTable createAlias(String alias) {
    return $SettingsTable(attachedDatabase, alias);
  }
}

class SettingsCompanion extends UpdateCompanion<AppSettings> {
  final Value<int> id;
  final Value<bool> onboarded;
  final Value<bool> adjustableDesk;
  final Value<int> sittingCm;
  final Value<int> standingCm;
  final Value<int> standMinutes;
  final Value<int> waterGoal;
  final Value<int> workStartMinute;
  final Value<int> workEndMinute;
  final Value<int> workDaysMask;
  final Value<bool> skipWhenAway;
  final Value<String?> localeCode;
  final Value<DateTime?> mutedUntil;
  const SettingsCompanion({
    this.id = const Value.absent(),
    this.onboarded = const Value.absent(),
    this.adjustableDesk = const Value.absent(),
    this.sittingCm = const Value.absent(),
    this.standingCm = const Value.absent(),
    this.standMinutes = const Value.absent(),
    this.waterGoal = const Value.absent(),
    this.workStartMinute = const Value.absent(),
    this.workEndMinute = const Value.absent(),
    this.workDaysMask = const Value.absent(),
    this.skipWhenAway = const Value.absent(),
    this.localeCode = const Value.absent(),
    this.mutedUntil = const Value.absent(),
  });
  SettingsCompanion.insert({
    this.id = const Value.absent(),
    this.onboarded = const Value.absent(),
    this.adjustableDesk = const Value.absent(),
    this.sittingCm = const Value.absent(),
    this.standingCm = const Value.absent(),
    this.standMinutes = const Value.absent(),
    this.waterGoal = const Value.absent(),
    this.workStartMinute = const Value.absent(),
    this.workEndMinute = const Value.absent(),
    this.workDaysMask = const Value.absent(),
    this.skipWhenAway = const Value.absent(),
    this.localeCode = const Value.absent(),
    this.mutedUntil = const Value.absent(),
  });
  static Insertable<AppSettings> custom({
    Expression<int>? id,
    Expression<bool>? onboarded,
    Expression<bool>? adjustableDesk,
    Expression<int>? sittingCm,
    Expression<int>? standingCm,
    Expression<int>? standMinutes,
    Expression<int>? waterGoal,
    Expression<int>? workStartMinute,
    Expression<int>? workEndMinute,
    Expression<int>? workDaysMask,
    Expression<bool>? skipWhenAway,
    Expression<String>? localeCode,
    Expression<DateTime>? mutedUntil,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (onboarded != null) 'onboarded': onboarded,
      if (adjustableDesk != null) 'adjustable_desk': adjustableDesk,
      if (sittingCm != null) 'sitting_cm': sittingCm,
      if (standingCm != null) 'standing_cm': standingCm,
      if (standMinutes != null) 'stand_minutes': standMinutes,
      if (waterGoal != null) 'water_goal': waterGoal,
      if (workStartMinute != null) 'work_start_minute': workStartMinute,
      if (workEndMinute != null) 'work_end_minute': workEndMinute,
      if (workDaysMask != null) 'work_days_mask': workDaysMask,
      if (skipWhenAway != null) 'skip_when_away': skipWhenAway,
      if (localeCode != null) 'locale_code': localeCode,
      if (mutedUntil != null) 'muted_until': mutedUntil,
    });
  }

  SettingsCompanion copyWith({
    Value<int>? id,
    Value<bool>? onboarded,
    Value<bool>? adjustableDesk,
    Value<int>? sittingCm,
    Value<int>? standingCm,
    Value<int>? standMinutes,
    Value<int>? waterGoal,
    Value<int>? workStartMinute,
    Value<int>? workEndMinute,
    Value<int>? workDaysMask,
    Value<bool>? skipWhenAway,
    Value<String?>? localeCode,
    Value<DateTime?>? mutedUntil,
  }) {
    return SettingsCompanion(
      id: id ?? this.id,
      onboarded: onboarded ?? this.onboarded,
      adjustableDesk: adjustableDesk ?? this.adjustableDesk,
      sittingCm: sittingCm ?? this.sittingCm,
      standingCm: standingCm ?? this.standingCm,
      standMinutes: standMinutes ?? this.standMinutes,
      waterGoal: waterGoal ?? this.waterGoal,
      workStartMinute: workStartMinute ?? this.workStartMinute,
      workEndMinute: workEndMinute ?? this.workEndMinute,
      workDaysMask: workDaysMask ?? this.workDaysMask,
      skipWhenAway: skipWhenAway ?? this.skipWhenAway,
      localeCode: localeCode ?? this.localeCode,
      mutedUntil: mutedUntil ?? this.mutedUntil,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (onboarded.present) {
      map['onboarded'] = Variable<bool>(onboarded.value);
    }
    if (adjustableDesk.present) {
      map['adjustable_desk'] = Variable<bool>(adjustableDesk.value);
    }
    if (sittingCm.present) {
      map['sitting_cm'] = Variable<int>(sittingCm.value);
    }
    if (standingCm.present) {
      map['standing_cm'] = Variable<int>(standingCm.value);
    }
    if (standMinutes.present) {
      map['stand_minutes'] = Variable<int>(standMinutes.value);
    }
    if (waterGoal.present) {
      map['water_goal'] = Variable<int>(waterGoal.value);
    }
    if (workStartMinute.present) {
      map['work_start_minute'] = Variable<int>(workStartMinute.value);
    }
    if (workEndMinute.present) {
      map['work_end_minute'] = Variable<int>(workEndMinute.value);
    }
    if (workDaysMask.present) {
      map['work_days_mask'] = Variable<int>(workDaysMask.value);
    }
    if (skipWhenAway.present) {
      map['skip_when_away'] = Variable<bool>(skipWhenAway.value);
    }
    if (localeCode.present) {
      map['locale_code'] = Variable<String>(localeCode.value);
    }
    if (mutedUntil.present) {
      map['muted_until'] = Variable<DateTime>(mutedUntil.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SettingsCompanion(')
          ..write('id: $id, ')
          ..write('onboarded: $onboarded, ')
          ..write('adjustableDesk: $adjustableDesk, ')
          ..write('sittingCm: $sittingCm, ')
          ..write('standingCm: $standingCm, ')
          ..write('standMinutes: $standMinutes, ')
          ..write('waterGoal: $waterGoal, ')
          ..write('workStartMinute: $workStartMinute, ')
          ..write('workEndMinute: $workEndMinute, ')
          ..write('workDaysMask: $workDaysMask, ')
          ..write('skipWhenAway: $skipWhenAway, ')
          ..write('localeCode: $localeCode, ')
          ..write('mutedUntil: $mutedUntil')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $RemindersTable reminders = $RemindersTable(this);
  late final $EventsTable events = $EventsTable(this);
  late final $SettingsTable settings = $SettingsTable(this);
  late final Index eventsAt = Index(
    'events_at',
    'CREATE INDEX events_at ON events (at)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    reminders,
    events,
    settings,
    eventsAt,
  ];
}

typedef $$RemindersTableCreateCompanionBuilder = RemindersCompanion Function({
  required String id,
  required ReminderKind kind,
  Value<String?> customName,
  required int intervalMinutes,
  required NoticeLevel level,
  required bool enabled,
  required int sortOrder,
  Value<DateTime?> nextDueAt,
  required DateTime updatedAt,
  Value<int> rowid,
});
typedef $$RemindersTableUpdateCompanionBuilder = RemindersCompanion Function({
  Value<String> id,
  Value<ReminderKind> kind,
  Value<String?> customName,
  Value<int> intervalMinutes,
  Value<NoticeLevel> level,
  Value<bool> enabled,
  Value<int> sortOrder,
  Value<DateTime?> nextDueAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

class $$RemindersTableFilterComposer
    extends Composer<_$AppDatabase, $RemindersTable> {
  $$RemindersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<ReminderKind, ReminderKind, String> get kind =>
      $composableBuilder(
        column: $table.kind,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get customName => $composableBuilder(
    column: $table.customName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get intervalMinutes => $composableBuilder(
    column: $table.intervalMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<NoticeLevel, NoticeLevel, String> get level =>
      $composableBuilder(
        column: $table.level,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get nextDueAt => $composableBuilder(
    column: $table.nextDueAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RemindersTableOrderingComposer
    extends Composer<_$AppDatabase, $RemindersTable> {
  $$RemindersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customName => $composableBuilder(
    column: $table.customName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get intervalMinutes => $composableBuilder(
    column: $table.intervalMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get nextDueAt => $composableBuilder(
    column: $table.nextDueAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RemindersTableAnnotationComposer
    extends Composer<_$AppDatabase, $RemindersTable> {
  $$RemindersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ReminderKind, String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get customName => $composableBuilder(
    column: $table.customName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get intervalMinutes => $composableBuilder(
    column: $table.intervalMinutes,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<NoticeLevel, String> get level =>
      $composableBuilder(column: $table.level, builder: (column) => column);

  GeneratedColumn<bool> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<DateTime> get nextDueAt =>
      $composableBuilder(column: $table.nextDueAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$RemindersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RemindersTable,
          Reminder,
          $$RemindersTableFilterComposer,
          $$RemindersTableOrderingComposer,
          $$RemindersTableAnnotationComposer,
          $$RemindersTableCreateCompanionBuilder,
          $$RemindersTableUpdateCompanionBuilder,
          (Reminder, BaseReferences<_$AppDatabase, $RemindersTable, Reminder>),
          Reminder,
          PrefetchHooks Function()
        > {
  $$RemindersTableTableManager(_$AppDatabase db, $RemindersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RemindersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RemindersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RemindersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<ReminderKind> kind = const Value.absent(),
                Value<String?> customName = const Value.absent(),
                Value<int> intervalMinutes = const Value.absent(),
                Value<NoticeLevel> level = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<DateTime?> nextDueAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RemindersCompanion(
                id: id,
                kind: kind,
                customName: customName,
                intervalMinutes: intervalMinutes,
                level: level,
                enabled: enabled,
                sortOrder: sortOrder,
                nextDueAt: nextDueAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required ReminderKind kind,
                Value<String?> customName = const Value.absent(),
                required int intervalMinutes,
                required NoticeLevel level,
                required bool enabled,
                required int sortOrder,
                Value<DateTime?> nextDueAt = const Value.absent(),
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => RemindersCompanion.insert(
                id: id,
                kind: kind,
                customName: customName,
                intervalMinutes: intervalMinutes,
                level: level,
                enabled: enabled,
                sortOrder: sortOrder,
                nextDueAt: nextDueAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RemindersTable, Reminder>(table),
                  BaseReferences<_$AppDatabase, $RemindersTable, Reminder>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RemindersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RemindersTable,
      Reminder,
      $$RemindersTableFilterComposer,
      $$RemindersTableOrderingComposer,
      $$RemindersTableAnnotationComposer,
      $$RemindersTableCreateCompanionBuilder,
      $$RemindersTableUpdateCompanionBuilder,
      (Reminder, BaseReferences<_$AppDatabase, $RemindersTable, Reminder>),
      Reminder,
      PrefetchHooks Function()
    >;
typedef $$EventsTableCreateCompanionBuilder = EventsCompanion Function({
  required String id,
  Value<String?> reminderId,
  required ReminderKind kind,
  required EventAction action,
  required DateTime at,
  Value<int> rowid,
});
typedef $$EventsTableUpdateCompanionBuilder = EventsCompanion Function({
  Value<String> id,
  Value<String?> reminderId,
  Value<ReminderKind> kind,
  Value<EventAction> action,
  Value<DateTime> at,
  Value<int> rowid,
});

class $$EventsTableFilterComposer
    extends Composer<_$AppDatabase, $EventsTable> {
  $$EventsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reminderId => $composableBuilder(
    column: $table.reminderId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<ReminderKind, ReminderKind, String> get kind =>
      $composableBuilder(
        column: $table.kind,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<EventAction, EventAction, String> get action =>
      $composableBuilder(
        column: $table.action,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnFilters(column),
  );
}

class $$EventsTableOrderingComposer
    extends Composer<_$AppDatabase, $EventsTable> {
  $$EventsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reminderId => $composableBuilder(
    column: $table.reminderId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get action => $composableBuilder(
    column: $table.action,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EventsTableAnnotationComposer
    extends Composer<_$AppDatabase, $EventsTable> {
  $$EventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get reminderId => $composableBuilder(
    column: $table.reminderId,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<ReminderKind, String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumnWithTypeConverter<EventAction, String> get action =>
      $composableBuilder(column: $table.action, builder: (column) => column);

  GeneratedColumn<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => column);
}

class $$EventsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EventsTable,
          HealthEvent,
          $$EventsTableFilterComposer,
          $$EventsTableOrderingComposer,
          $$EventsTableAnnotationComposer,
          $$EventsTableCreateCompanionBuilder,
          $$EventsTableUpdateCompanionBuilder,
          (
            HealthEvent,
            BaseReferences<_$AppDatabase, $EventsTable, HealthEvent>,
          ),
          HealthEvent,
          PrefetchHooks Function()
        > {
  $$EventsTableTableManager(_$AppDatabase db, $EventsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> reminderId = const Value.absent(),
                Value<ReminderKind> kind = const Value.absent(),
                Value<EventAction> action = const Value.absent(),
                Value<DateTime> at = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EventsCompanion(
                id: id,
                reminderId: reminderId,
                kind: kind,
                action: action,
                at: at,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> reminderId = const Value.absent(),
                required ReminderKind kind,
                required EventAction action,
                required DateTime at,
                Value<int> rowid = const Value.absent(),
              }) => EventsCompanion.insert(
                id: id,
                reminderId: reminderId,
                kind: kind,
                action: action,
                at: at,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$EventsTable, HealthEvent>(table),
                  BaseReferences<_$AppDatabase, $EventsTable, HealthEvent>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$EventsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EventsTable,
      HealthEvent,
      $$EventsTableFilterComposer,
      $$EventsTableOrderingComposer,
      $$EventsTableAnnotationComposer,
      $$EventsTableCreateCompanionBuilder,
      $$EventsTableUpdateCompanionBuilder,
      (HealthEvent, BaseReferences<_$AppDatabase, $EventsTable, HealthEvent>),
      HealthEvent,
      PrefetchHooks Function()
    >;
typedef $$SettingsTableCreateCompanionBuilder = SettingsCompanion Function({
  Value<int> id,
  Value<bool> onboarded,
  Value<bool> adjustableDesk,
  Value<int> sittingCm,
  Value<int> standingCm,
  Value<int> standMinutes,
  Value<int> waterGoal,
  Value<int> workStartMinute,
  Value<int> workEndMinute,
  Value<int> workDaysMask,
  Value<bool> skipWhenAway,
  Value<String?> localeCode,
  Value<DateTime?> mutedUntil,
});
typedef $$SettingsTableUpdateCompanionBuilder = SettingsCompanion Function({
  Value<int> id,
  Value<bool> onboarded,
  Value<bool> adjustableDesk,
  Value<int> sittingCm,
  Value<int> standingCm,
  Value<int> standMinutes,
  Value<int> waterGoal,
  Value<int> workStartMinute,
  Value<int> workEndMinute,
  Value<int> workDaysMask,
  Value<bool> skipWhenAway,
  Value<String?> localeCode,
  Value<DateTime?> mutedUntil,
});

class $$SettingsTableFilterComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get onboarded => $composableBuilder(
    column: $table.onboarded,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get adjustableDesk => $composableBuilder(
    column: $table.adjustableDesk,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sittingCm => $composableBuilder(
    column: $table.sittingCm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get standingCm => $composableBuilder(
    column: $table.standingCm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get standMinutes => $composableBuilder(
    column: $table.standMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get waterGoal => $composableBuilder(
    column: $table.waterGoal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get workStartMinute => $composableBuilder(
    column: $table.workStartMinute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get workEndMinute => $composableBuilder(
    column: $table.workEndMinute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get workDaysMask => $composableBuilder(
    column: $table.workDaysMask,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get skipWhenAway => $composableBuilder(
    column: $table.skipWhenAway,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localeCode => $composableBuilder(
    column: $table.localeCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get mutedUntil => $composableBuilder(
    column: $table.mutedUntil,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get onboarded => $composableBuilder(
    column: $table.onboarded,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get adjustableDesk => $composableBuilder(
    column: $table.adjustableDesk,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sittingCm => $composableBuilder(
    column: $table.sittingCm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get standingCm => $composableBuilder(
    column: $table.standingCm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get standMinutes => $composableBuilder(
    column: $table.standMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get waterGoal => $composableBuilder(
    column: $table.waterGoal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get workStartMinute => $composableBuilder(
    column: $table.workStartMinute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get workEndMinute => $composableBuilder(
    column: $table.workEndMinute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get workDaysMask => $composableBuilder(
    column: $table.workDaysMask,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get skipWhenAway => $composableBuilder(
    column: $table.skipWhenAway,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localeCode => $composableBuilder(
    column: $table.localeCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get mutedUntil => $composableBuilder(
    column: $table.mutedUntil,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<bool> get onboarded =>
      $composableBuilder(column: $table.onboarded, builder: (column) => column);

  GeneratedColumn<bool> get adjustableDesk => $composableBuilder(
    column: $table.adjustableDesk,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sittingCm =>
      $composableBuilder(column: $table.sittingCm, builder: (column) => column);

  GeneratedColumn<int> get standingCm => $composableBuilder(
    column: $table.standingCm,
    builder: (column) => column,
  );

  GeneratedColumn<int> get standMinutes => $composableBuilder(
    column: $table.standMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get waterGoal =>
      $composableBuilder(column: $table.waterGoal, builder: (column) => column);

  GeneratedColumn<int> get workStartMinute => $composableBuilder(
    column: $table.workStartMinute,
    builder: (column) => column,
  );

  GeneratedColumn<int> get workEndMinute => $composableBuilder(
    column: $table.workEndMinute,
    builder: (column) => column,
  );

  GeneratedColumn<int> get workDaysMask => $composableBuilder(
    column: $table.workDaysMask,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get skipWhenAway => $composableBuilder(
    column: $table.skipWhenAway,
    builder: (column) => column,
  );

  GeneratedColumn<String> get localeCode => $composableBuilder(
    column: $table.localeCode,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get mutedUntil => $composableBuilder(
    column: $table.mutedUntil,
    builder: (column) => column,
  );
}

class $$SettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SettingsTable,
          AppSettings,
          $$SettingsTableFilterComposer,
          $$SettingsTableOrderingComposer,
          $$SettingsTableAnnotationComposer,
          $$SettingsTableCreateCompanionBuilder,
          $$SettingsTableUpdateCompanionBuilder,
          (
            AppSettings,
            BaseReferences<_$AppDatabase, $SettingsTable, AppSettings>,
          ),
          AppSettings,
          PrefetchHooks Function()
        > {
  $$SettingsTableTableManager(_$AppDatabase db, $SettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<bool> onboarded = const Value.absent(),
                Value<bool> adjustableDesk = const Value.absent(),
                Value<int> sittingCm = const Value.absent(),
                Value<int> standingCm = const Value.absent(),
                Value<int> standMinutes = const Value.absent(),
                Value<int> waterGoal = const Value.absent(),
                Value<int> workStartMinute = const Value.absent(),
                Value<int> workEndMinute = const Value.absent(),
                Value<int> workDaysMask = const Value.absent(),
                Value<bool> skipWhenAway = const Value.absent(),
                Value<String?> localeCode = const Value.absent(),
                Value<DateTime?> mutedUntil = const Value.absent(),
              }) => SettingsCompanion(
                id: id,
                onboarded: onboarded,
                adjustableDesk: adjustableDesk,
                sittingCm: sittingCm,
                standingCm: standingCm,
                standMinutes: standMinutes,
                waterGoal: waterGoal,
                workStartMinute: workStartMinute,
                workEndMinute: workEndMinute,
                workDaysMask: workDaysMask,
                skipWhenAway: skipWhenAway,
                localeCode: localeCode,
                mutedUntil: mutedUntil,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<bool> onboarded = const Value.absent(),
                Value<bool> adjustableDesk = const Value.absent(),
                Value<int> sittingCm = const Value.absent(),
                Value<int> standingCm = const Value.absent(),
                Value<int> standMinutes = const Value.absent(),
                Value<int> waterGoal = const Value.absent(),
                Value<int> workStartMinute = const Value.absent(),
                Value<int> workEndMinute = const Value.absent(),
                Value<int> workDaysMask = const Value.absent(),
                Value<bool> skipWhenAway = const Value.absent(),
                Value<String?> localeCode = const Value.absent(),
                Value<DateTime?> mutedUntil = const Value.absent(),
              }) => SettingsCompanion.insert(
                id: id,
                onboarded: onboarded,
                adjustableDesk: adjustableDesk,
                sittingCm: sittingCm,
                standingCm: standingCm,
                standMinutes: standMinutes,
                waterGoal: waterGoal,
                workStartMinute: workStartMinute,
                workEndMinute: workEndMinute,
                workDaysMask: workDaysMask,
                skipWhenAway: skipWhenAway,
                localeCode: localeCode,
                mutedUntil: mutedUntil,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SettingsTable, AppSettings>(table),
                  BaseReferences<_$AppDatabase, $SettingsTable, AppSettings>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SettingsTable,
      AppSettings,
      $$SettingsTableFilterComposer,
      $$SettingsTableOrderingComposer,
      $$SettingsTableAnnotationComposer,
      $$SettingsTableCreateCompanionBuilder,
      $$SettingsTableUpdateCompanionBuilder,
      (AppSettings, BaseReferences<_$AppDatabase, $SettingsTable, AppSettings>),
      AppSettings,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$RemindersTableTableManager get reminders =>
      $$RemindersTableTableManager(_db, _db.reminders);
  $$EventsTableTableManager get events =>
      $$EventsTableTableManager(_db, _db.events);
  $$SettingsTableTableManager get settings =>
      $$SettingsTableTableManager(_db, _db.settings);
}
