import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../app/reminder_engine.dart';
import '../../data/database.dart';
import '../../domain/app_settings.dart';
import '../../l10n/app_localizations.dart';
import '../../ui/height_field.dart';
import '../../ui/panel_box.dart';
import '../../ui/theme.dart';

class SettingsColumn extends ConsumerWidget {
  const SettingsColumn({super.key, required this.settings});

  final AppSettings settings;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = L10n.of(context);
    final s = settings;
    final engine = ref.read(engineProvider.notifier);
    final repository = ref.read(settingsRepositoryProvider);
    const gap = SizedBox(height: 14);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PanelBox(
          color: AupaColors.aside,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SectionTitle(t.whenTitle, size: 23),
              const SizedBox(height: 8),
              _Check(
                label: t.whenAway,
                value: s.skipWhenAway,
                onChanged: (on) => repository.update(
                  SettingsCompanion(skipWhenAway: Value(on)),
                ),
              ),
              const Divider(height: 28, color: Color(0xFFB5C2EE)),
              Text(t.workHours, style: _label),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: _TimeButton(
                      label: t.from,
                      minute: s.workStartMinute,
                      onPicked: (m) {
                        if (m < s.workEndMinute) {
                          engine.applySettings(
                            SettingsCompanion(workStartMinute: Value(m)),
                          );
                        }
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _TimeButton(
                      label: t.to,
                      minute: s.workEndMinute,
                      onPicked: (m) {
                        if (m > s.workStartMinute) {
                          engine.applySettings(
                            SettingsCompanion(workEndMinute: Value(m)),
                          );
                        }
                      },
                    ),
                  ),
                ],
              ),
              gap,
              _WorkDays(
                mask: s.workDaysMask,
                onChanged: (mask) => engine.applySettings(
                  SettingsCompanion(workDaysMask: Value(mask)),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        PanelBox(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SectionTitle(t.deskTitle),
              const SizedBox(height: 4),
              _Check(
                label: t.deskAdjustable,
                value: s.adjustableDesk,
                onChanged: (on) => engine.applySettings(
                  SettingsCompanion(adjustableDesk: Value(on)),
                ),
              ),
              if (s.adjustableDesk) ...[
                const SizedBox(height: 8),
                HeightField(
                  label: t.sittingHeight,
                  value: s.sittingCm,
                  onChanged: (cm) => repository.update(
                    SettingsCompanion(sittingCm: Value(cm)),
                  ),
                ),
                gap,
                HeightField(
                  label: t.standingHeight,
                  value: s.standingCm,
                  onChanged: (cm) => repository.update(
                    SettingsCompanion(standingCm: Value(cm)),
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 20),
        PanelBox(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SectionTitle(t.generalTitle),
              const SizedBox(height: 14),
              LanguageField(
                value: s.localeCode,
                onChanged: (code) => repository.update(
                  SettingsCompanion(localeCode: Value(code)),
                ),
              ),
              const _LoginItemCheck(),
            ],
          ),
        ),
      ],
    );
  }

  static const _label = TextStyle(fontSize: 16, fontWeight: FontWeight.w600);
}

class LanguageField extends StatelessWidget {
  const LanguageField({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final String? value;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    final t = L10n.of(context);
    return DropdownButtonFormField<String?>(
      // The field keeps its own value, so it is rebuilt when ours changes.
      key: ValueKey(value),
      initialValue: value,
      isExpanded: true,
      decoration: InputDecoration(labelText: t.language),
      onChanged: onChanged,
      items: [
        DropdownMenuItem(value: null, child: Text(t.systemLanguage)),
        const DropdownMenuItem(value: 'en', child: Text('English')),
        const DropdownMenuItem(value: 'es', child: Text('Español')),
        const DropdownMenuItem(value: 'de', child: Text('Deutsch')),
      ],
    );
  }
}

class _LoginItemCheck extends ConsumerStatefulWidget {
  const _LoginItemCheck();

  @override
  ConsumerState<_LoginItemCheck> createState() => _LoginItemCheckState();
}

class _LoginItemCheckState extends ConsumerState<_LoginItemCheck> {
  late final _item = ref.read(loginItemProvider);
  late bool _on = _item.isEnabled;

  @override
  Widget build(BuildContext context) => _item.isSupported
      ? Padding(
          padding: const EdgeInsets.only(top: 8),
          child: _Check(
            label: L10n.of(context).launchAtLogin,
            value: _on,
            onChanged: (on) {
              _item.setEnabled(on);
              // The system may refuse, so show what it really did.
              setState(() => _on = _item.isEnabled);
            },
          ),
        )
      : const SizedBox.shrink();
}

class _Check extends StatelessWidget {
  const _Check({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) => CheckboxListTile(
    value: value,
    onChanged: (on) => onChanged(on ?? false),
    title: Text(label, style: const TextStyle(fontSize: 15)),
    controlAffinity: ListTileControlAffinity.leading,
    contentPadding: EdgeInsets.zero,
    horizontalTitleGap: 8,
  );
}

class _TimeButton extends StatelessWidget {
  const _TimeButton({
    required this.label,
    required this.minute,
    required this.onPicked,
  });

  final String label;
  final int minute;
  final ValueChanged<int> onPicked;

  @override
  Widget build(BuildContext context) {
    final time = TimeOfDay(hour: minute ~/ 60, minute: minute % 60);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ExcludeSemantics(child: Text(label)),
        const SizedBox(height: 5),
        OutlinedButton(
          style: OutlinedButton.styleFrom(
            backgroundColor: Colors.white,
            side: const BorderSide(color: Color(0xFF7D8BB8)),
          ),
          onPressed: () async {
            final picked = await showTimePicker(
              context: context,
              initialTime: time,
              initialEntryMode: TimePickerEntryMode.input,
            );
            if (picked != null) onPicked(picked.hour * 60 + picked.minute);
          },
          child: Text(
            time.format(context),
            semanticsLabel: '$label ${time.format(context)}',
          ),
        ),
      ],
    );
  }
}

class _WorkDays extends StatelessWidget {
  const _WorkDays({required this.mask, required this.onChanged});

  final int mask;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).languageCode;
    // 1 January 2024 was a Monday.
    String name(String pattern, int i) =>
        DateFormat(pattern, locale).format(DateTime(2024, 1, 1 + i));
    return Semantics(
      label: L10n.of(context).workDays,
      container: true,
      child: Row(
        children: [
          for (var i = 0; i < 7; i++) ...[
            if (i > 0) const SizedBox(width: 5),
            Expanded(
              child: Semantics(
                selected: mask & (1 << i) != 0,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    padding: EdgeInsets.zero,
                    backgroundColor: mask & (1 << i) != 0
                        ? AupaColors.cobalt
                        : Colors.white,
                    foregroundColor: mask & (1 << i) != 0
                        ? Colors.white
                        : AupaColors.muted,
                  ),
                  onPressed: () => onChanged(mask ^ (1 << i)),
                  child: Text(
                    name('ccccc', i),
                    semanticsLabel: name('cccc', i),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
