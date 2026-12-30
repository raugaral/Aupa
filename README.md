# Aupa

Friendly desktop reminders to drink, stand up, stretch and rest your eyes, for
macOS and Windows. In English, Spanish and German.

![The Today screen: when to stand up next, what you have done so far, and your day drawn at desk height](docs/today.png)

| Choose what to be reminded of, and how | Rest your eyes for 20 seconds |
| --- | --- |
| ![The Reminders screen, with how often each one comes and how it shows](docs/reminders.png) | ![The full-screen eye break, counting down](docs/eye-break.png) |

| A card that never takes the keyboard | Everything at hand next to the clock |
| --- | --- |
| ![A small card that says it is time to stand up](docs/card.png) | <img src="docs/panel.png" width="320" alt="The tray panel, with the next reminders and quick actions"> |

## Install it

Get the latest version from the
[releases](https://github.com/raugaral/Aupa/releases/latest). It is not signed
yet, so the first time the system asks whether you trust it:

- **macOS 12 or later:** open the `.dmg` and drag Aupa to Applications. Open it, then go
  to System Settings → Privacy & Security and choose *Open Anyway*.
- **Windows 10 or 11:** open the setup file. If Windows protects your PC, choose
  *More info* → *Run anyway*.

## Run it from the code

The Flutter version is pinned with [FVM](https://fvm.app).

```sh
fvm install
fvm flutter run -d macos     # or: -d windows
```

The first build compiles a native library and takes a few minutes.

## Tests

```sh
fvm flutter test                             # logic, and every screen in every size and language
fvm flutter test integration_test -d macos   # the real window; it opens and moves by itself
AUPA_SHOTS=/tmp/shots fvm flutter test test/ui   # saves a picture of every screen
```

## How it is organised

| Folder | What is in it |
| --- | --- |
| `lib/domain` | Rules in plain Dart: `Scheduler` decides when reminders fire, `DaySummary` turns the event log into totals and the day line |
| `lib/data` | The SQLite database (Drift) and its repositories |
| `lib/platform` | Everything that talks to the system: window, tray, idle time, login item |
| `lib/app` | `ReminderEngine` connects the rules, the database and the user's answers; `Shell` decides what the window shows |
| `lib/features` | One folder per screen |
| `lib/l10n` | The texts. English is the template and the fallback |

- **One window.** Flutter's multi-window API is still experimental, so the main
  window becomes the card, the panel or the full-screen break, and then goes back.
- **Closed means only the tray icon.** Closing the window hides the app from the
  Dock and the taskbar. Opening it again brings both back.
  When the system opens the app at login, it starts like that.
- **Due times, not countdowns.** They are stored as dates, so sleep and restarts
  do not break them.
- **Totals are never stored.** They come from the `events` table.

After changing the tables run `fvm dart run build_runner build`, and raise
`schemaVersion` with a migration once the app has users. After changing the
texts run `fvm flutter gen-l10n`. The icons and the pictures above are drawn by
`tool/make_icons_test.dart` and `tool/make_screenshots_test.dart`; run them with
`fvm flutter test`.

## Not done yet

- Staying quiet during calls (camera or microphone in use), while sharing the
  screen, and in the system's focus mode.
- Signing, notarising and automatic updates.

## Releases

Raise `version` in `pubspec.yaml` and push a tag such as `v0.1.0`. GitHub tests
the app on macOS and Windows, builds the installers and makes a draft release.

## Licence

[PolyForm Noncommercial 1.0.0](LICENSE): you may use, change and share Aupa for
any noncommercial purpose. The fonts in `assets/fonts` keep their own licence,
the SIL Open Font License.
