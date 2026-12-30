import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../domain/app_settings.dart';
import '../../domain/reminder.dart';
import '../../l10n/app_localizations.dart';
import '../../ui/panel_box.dart';
import '../../ui/reminder_text.dart';
import '../../ui/theme.dart';
import 'settings_column.dart';

class RemindersScreen extends ConsumerWidget {
  const RemindersScreen({
    super.key,
    required this.settings,
    required this.reminders,
  });

  final AppSettings settings;
  final List<Reminder> reminders;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = L10n.of(context);
    return PageBody(
      child: TwoColumns(
        breakpoint: 1000,
        sideWidth: 300,
        main: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 20,
              runSpacing: 10,
              children: [
                SectionTitle(t.remindTitle, size: 34),
                FilledButton(
                  onPressed: () => _add(context, ref),
                  child: Text(t.addReminder),
                ),
              ],
            ),
            const SizedBox(height: 18),
            PanelBox(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 6),
              child: Column(
                children: [
                  for (final (i, r) in reminders.indexed) ...[
                    if (i > 0) const Divider(height: 1, color: AupaColors.line),
                    _ReminderRow(
                      key: ValueKey(r.id),
                      reminder: r,
                      settings: settings,
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 16),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: Text(
                t.levelHelp,
                style: const TextStyle(color: AupaColors.muted),
              ),
            ),
          ],
        ),
        side: SettingsColumn(settings: settings),
      ),
    );
  }

  Future<void> _add(BuildContext context, WidgetRef ref) async {
    final name = await showDialog<String>(
      context: context,
      builder: (context) => const _AddDialog(),
    );
    if (name == null) return;
    await ref
        .read(reminderRepositoryProvider)
        .addCustom(name, sortOrder: reminders.last.sortOrder + 1);
  }
}

class _AddDialog extends StatefulWidget {
  const _AddDialog();

  @override
  State<_AddDialog> createState() => _AddDialogState();
}

class _AddDialogState extends State<_AddDialog> {
  final _name = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _submit() {
    final name = _name.text.trim();
    if (name.isNotEmpty) Navigator.pop(context, name);
  }

  @override
  Widget build(BuildContext context) {
    final t = L10n.of(context);
    return AlertDialog(
      title: Text(t.newReminder, style: heading(24)),
      content: SizedBox(
        width: 360,
        child: TextField(
          controller: _name,
          autofocus: true,
          maxLength: 60,
          decoration: InputDecoration(labelText: t.reminderName),
          onSubmitted: (_) => _submit(),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(t.cancel),
        ),
        ListenableBuilder(
          listenable: _name,
          builder: (context, _) => FilledButton(
            onPressed: _name.text.trim().isEmpty ? null : _submit,
            child: Text(t.add),
          ),
        ),
      ],
    );
  }
}

class _ReminderRow extends ConsumerWidget {
  const _ReminderRow({
    super.key,
    required this.reminder,
    required this.settings,
  });

  static const _choices = {
    ReminderKind.stand: [45, 60, 90, 120],
    ReminderKind.eyes: [20, 30, 40, 60],
    ReminderKind.water: [30, 55, 90, 120],
    ReminderKind.stretch: [30, 60, 90, 120],
    ReminderKind.posture: [20, 40, 60, 90],
    ReminderKind.custom: [15, 30, 60, 120, 240],
  };

  final Reminder reminder;
  final AppSettings settings;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = L10n.of(context);
    final r = reminder;
    final repository = ref.read(reminderRepositoryProvider);
    final name = r.name(t, settings);
    final minutes = {..._choices[r.kind]!, r.intervalMinutes}.toList()..sort();

    final title = Row(
      children: [
        Icon(
          r.icon(settings),
          size: 28,
          color: r.enabled ? AupaColors.cobalt : AupaColors.outline,
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                r.note(t, settings),
                style: const TextStyle(color: AupaColors.muted),
              ),
            ],
          ),
        ),
        if (r.kind == ReminderKind.custom)
          IconButton(
            tooltip: t.delete(name),
            onPressed: () => repository.remove(r.id),
            icon: const Icon(Icons.delete_outline, color: AupaColors.muted),
          ),
      ],
    );
    final toggle = Semantics(
      label: name,
      child: Switch(
        value: r.enabled,
        onChanged: (on) => repository.configure(r.id, enabled: on),
      ),
    );
    final frequency = Semantics(
      label: t.frequencyOf(name),
      child: Container(
        height: 44,
        padding: const EdgeInsets.only(left: 12, right: 6),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AupaColors.outline),
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<int>(
            value: r.intervalMinutes,
            borderRadius: BorderRadius.circular(10),
            style: TextStyle(
              fontFamily: bodyFamily,
              fontSize: 15,
              color: AupaColors.ink,
            ),
            onChanged: (m) => repository.configure(r.id, intervalMinutes: m),
            items: [
              for (final m in minutes)
                DropdownMenuItem(value: m, child: Text(t.everyMinutes(m))),
            ],
          ),
        ),
      ),
    );
    final level = SegmentedButton<NoticeLevel>(
      showSelectedIcon: false,
      style: SegmentedButton.styleFrom(
        minimumSize: const Size(0, 44),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        side: BorderSide.none,
        backgroundColor: const Color(0xFFE8ECF6),
        foregroundColor: AupaColors.muted,
        selectedBackgroundColor: AupaColors.cobalt,
        selectedForegroundColor: Colors.white,
        textStyle: TextStyle(
          fontFamily: bodyFamily,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
      segments: [
        ButtonSegment(value: NoticeLevel.icon, label: Text(t.levelIcon)),
        ButtonSegment(value: NoticeLevel.card, label: Text(t.levelCard)),
        ButtonSegment(
          value: NoticeLevel.fullscreen,
          label: Text(t.levelScreen),
        ),
      ],
      selected: {r.level},
      onSelectionChanged: (v) => repository.configure(r.id, level: v.single),
    );

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 18),
      child: LayoutBuilder(
        builder: (context, box) =>
            box.maxWidth >= MediaQuery.textScalerOf(context).scale(740)
            ? Row(
                children: [
                  Expanded(child: title),
                  const SizedBox(width: 16),
                  frequency,
                  const SizedBox(width: 14),
                  level,
                  const SizedBox(width: 14),
                  toggle,
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(child: title),
                      const SizedBox(width: 12),
                      toggle,
                    ],
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 12,
                    runSpacing: 10,
                    children: [frequency, level],
                  ),
                ],
              ),
      ),
    );
  }
}
