import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../app/reminder_engine.dart';
import '../../data/database.dart';
import '../../domain/app_settings.dart';
import '../../domain/reminder.dart';
import '../../l10n/app_localizations.dart';
import '../../ui/desk_illustration.dart';
import '../../ui/height_field.dart';
import '../../ui/panel_box.dart';
import '../../ui/reminder_text.dart';
import '../../ui/theme.dart';
import '../reminders/settings_column.dart' show LanguageField;

/// The first run. Every answer is saved as it is given.
class WelcomeScreen extends ConsumerWidget {
  const WelcomeScreen({
    super.key,
    required this.settings,
    required this.reminders,
  });

  final AppSettings settings;
  final List<Reminder> reminders;

  @override
  Widget build(BuildContext context, WidgetRef ref) => LayoutBuilder(
    builder: (context, box) {
      final wide = box.maxWidth >= 900;
      final intro = _Intro(settings: settings, tall: wide);
      final form = _Form(settings: settings, reminders: reminders);
      if (!wide) {
        return SingleChildScrollView(child: Column(children: [intro, form]));
      }
      return Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(flex: 43, child: intro),
          Expanded(
            flex: 57,
            child: ColoredBox(
              color: Colors.white,
              child: Center(child: SingleChildScrollView(child: form)),
            ),
          ),
        ],
      );
    },
  );
}

class _Intro extends StatelessWidget {
  const _Intro({required this.settings, required this.tall});

  final AppSettings settings;
  final bool tall;

  @override
  Widget build(BuildContext context) {
    final t = L10n.of(context);
    final picture = DeskIllustration(
      raised: settings.adjustableDesk,
      adjustable: settings.adjustableDesk,
    );
    return Container(
      width: double.infinity,
      color: AupaColors.cobalt,
      padding: EdgeInsets.fromLTRB(40, tall ? 84 : 60, 40, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            header: true,
            child: Text(
              t.welcomeTitle,
              style: heading(tall ? 50 : 38, color: Colors.white),
            ),
          ),
          const SizedBox(height: 18),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Text(
              t.welcomeBody,
              style: const TextStyle(fontSize: 18, color: AupaColors.onCobalt),
            ),
          ),
          const SizedBox(height: 28),
          if (tall)
            Expanded(
              child: Align(alignment: Alignment.bottomCenter, child: picture),
            )
          else
            Center(child: SizedBox(width: 260, child: picture)),
        ],
      ),
    );
  }
}

class _Form extends ConsumerWidget {
  const _Form({required this.settings, required this.reminders});

  final AppSettings settings;
  final List<Reminder> reminders;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = L10n.of(context);
    final s = settings;
    final repository = ref.read(settingsRepositoryProvider);
    void save(SettingsCompanion change) => repository.update(change);

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(40, 40, 40, 36),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Align(
            alignment: Alignment.centerRight,
            child: SizedBox(
              width: 220,
              child: LanguageField(
                value: s.localeCode,
                onChanged: (code) =>
                    save(SettingsCompanion(localeCode: Value(code))),
              ),
            ),
          ),
          const SizedBox(height: 20),
          SectionTitle(t.deskQuestion, size: 27),
          const SizedBox(height: 14),
          _Pair(
            first: _Choice(
              title: t.deskAdjustable,
              note: t.deskAdjustableNote,
              selected: s.adjustableDesk,
              onTap: () =>
                  save(const SettingsCompanion(adjustableDesk: Value(true))),
            ),
            second: _Choice(
              title: t.deskFixed,
              note: t.deskFixedNote,
              selected: !s.adjustableDesk,
              onTap: () =>
                  save(const SettingsCompanion(adjustableDesk: Value(false))),
            ),
          ),
          if (s.adjustableDesk) ...[
            const SizedBox(height: 18),
            _Pair(
              first: HeightField(
                label: t.sittingHeight,
                value: s.sittingCm,
                onChanged: (cm) =>
                    save(SettingsCompanion(sittingCm: Value(cm))),
              ),
              second: HeightField(
                label: t.standingHeight,
                value: s.standingCm,
                onChanged: (cm) =>
                    save(SettingsCompanion(standingCm: Value(cm))),
              ),
            ),
          ],
          const SizedBox(height: 32),
          SectionTitle(t.habitsQuestion, size: 27),
          const SizedBox(height: 14),
          LayoutBuilder(
            builder: (context, box) {
              final width = box.maxWidth < 440
                  ? box.maxWidth
                  : (box.maxWidth - 10) / 2;
              return Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  for (final r in reminders)
                    SizedBox(
                      width: width,
                      child: Material(
                        color: const Color(0xFFEEF1FA),
                        borderRadius: BorderRadius.circular(12),
                        clipBehavior: Clip.antiAlias,
                        child: CheckboxListTile(
                          value: r.enabled,
                          controlAffinity: ListTileControlAffinity.leading,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 8,
                          ),
                          horizontalTitleGap: 6,
                          title: Text(
                            r.name(t, s),
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          onChanged: (on) => ref
                              .read(reminderRepositoryProvider)
                              .configure(r.id, enabled: on),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
          const SizedBox(height: 32),
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 24,
            runSpacing: 16,
            children: [
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 300),
                child: Text(
                  t.changeLater,
                  style: const TextStyle(color: AupaColors.muted),
                ),
              ),
              FilledButton(
                style: sunButton.copyWith(
                  minimumSize: const WidgetStatePropertyAll(Size(0, 54)),
                  padding: const WidgetStatePropertyAll(
                    EdgeInsets.symmetric(horizontal: 30),
                  ),
                ),
                onPressed: () => ref
                    .read(engineProvider.notifier)
                    .applySettings(
                      const SettingsCompanion(onboarded: Value(true)),
                    ),
                child: Text(t.start, style: const TextStyle(fontSize: 17)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Side by side with equal heights, or stacked in a narrow window.
class _Pair extends StatelessWidget {
  const _Pair({required this.first, required this.second});

  final Widget first;
  final Widget second;

  @override
  Widget build(BuildContext context) {
    // Measured from the window: this sits inside an IntrinsicHeight.
    final window = MediaQuery.sizeOf(context).width;
    final form = window >= 900 ? window * .57 : window;
    if (form < 520) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [first, const SizedBox(height: 12), second],
      );
    }
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(child: first),
          const SizedBox(width: 12),
          Expanded(child: second),
        ],
      ),
    );
  }
}

class _Choice extends StatelessWidget {
  const _Choice({
    required this.title,
    required this.note,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final String note;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    inMutuallyExclusiveGroup: true,
    selected: selected,
    button: true,
    child: Material(
      color: selected ? const Color(0xFFE8EDFE) : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(
          width: 2,
          color: selected ? AupaColors.cobalt : const Color(0xFFC3CBDD),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(note, style: const TextStyle(color: AupaColors.muted)),
            ],
          ),
        ),
      ),
    ),
  );
}
