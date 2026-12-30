# Aupa

Friendly desktop reminders to drink, stand up, stretch and rest your eyes, for
macOS and Windows. In English, Spanish and German.

## Run it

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
texts run `fvm flutter gen-l10n`. The icons are drawn by
`fvm flutter test tool/make_icons_test.dart`.

## Not done yet

- Staying quiet during calls (camera or microphone in use), while sharing the
  screen, and in the system's focus mode.
- Windows has the code but has not been built or tried.
- Signing, notarising and automatic updates.

## Licence

[PolyForm Noncommercial 1.0.0](LICENSE): you may use, change and share Aupa for
any noncommercial purpose. The fonts in `assets/fonts` keep their own licence,
the SIL Open Font License.
