// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class L10nDe extends L10n {
  L10nDe([String locale = 'de']) : super(locale);

  @override
  String get appName => 'Aupa';

  @override
  String get today => 'Heute';

  @override
  String get reminders => 'Erinnerungen';

  @override
  String get muteHour => '1 Stunde stumm';

  @override
  String get unmute => 'Wieder erinnern';

  @override
  String mutedUntil(String time) {
    return 'Stumm bis $time';
  }

  @override
  String get kindStand => 'Aufstehen';

  @override
  String get kindWalk => 'Aufstehen und gehen';

  @override
  String get kindEyes => 'Augen ausruhen';

  @override
  String get kindWater => 'Wasser trinken';

  @override
  String get kindStretch => 'Dehnen';

  @override
  String get kindPosture => 'Haltung prüfen';

  @override
  String noteStand(int minutes, int cm) {
    return '$minutes min im Stehen, Tisch auf $cm cm';
  }

  @override
  String get noteWalk => '2 Minuten Bewegung';

  @override
  String get noteEyes => '20 s in 6 Meter Entfernung schauen';

  @override
  String noteWater(int goal) {
    return '$goal Gläser am Tag';
  }

  @override
  String get noteStretch => 'Nacken, Schultern und Handgelenke';

  @override
  String get notePosture => 'Rücken angelehnt, Schultern locker';

  @override
  String get noteCustom => 'Deine eigene Erinnerung';

  @override
  String headStandIn(int minutes) {
    return 'In $minutes Min. aufstehen';
  }

  @override
  String get headStandNow => 'Zeit aufzustehen';

  @override
  String headSitIn(int minutes) {
    return 'Noch $minutes Min. stehen';
  }

  @override
  String get headSitNow => 'Zeit, dich zu setzen';

  @override
  String headWalkIn(int minutes) {
    return 'In $minutes Min. kurz gehen';
  }

  @override
  String get headWalkNow => 'Zeit für ein paar Schritte';

  @override
  String get headOffHours => 'Für jetzt ist Feierabend';

  @override
  String get headMuted => 'Eine Weile Ruhe';

  @override
  String get headStandOff => 'Steherinnerung ist aus';

  @override
  String bodyStand(int cm) {
    return 'Stell den Tisch auf $cm cm. Wichtig ist der Wechsel.';
  }

  @override
  String get bodySit =>
      'Verteile dein Gewicht auf beide Beine. Ich melde mich, wenn du dich setzen kannst.';

  @override
  String get bodyWalk => 'Zum Fenster, Wasser holen oder eine kurze Runde.';

  @override
  String bodyOffHours(String time) {
    return 'Die Erinnerungen starten wieder um $time.';
  }

  @override
  String get bodyStandOff =>
      'Schalte sie unter Erinnerungen ein, um zwischen Sitzen und Stehen zu wechseln.';

  @override
  String statusSitting(String time, int cm) {
    return 'Im Sitzen seit $time, Tisch auf $cm cm';
  }

  @override
  String statusStanding(String time, int cm) {
    return 'Im Stehen seit $time, Tisch auf $cm cm';
  }

  @override
  String get statusFixed => 'Fester Tisch';

  @override
  String get actStanding => 'Ich stehe schon';

  @override
  String get actSitting => 'Ich sitze wieder';

  @override
  String get actWalked => 'Ich bin gegangen';

  @override
  String get actSnooze => 'In 5 Min.';

  @override
  String get actSkip => 'Überspringen';

  @override
  String get actDone => 'Erledigt';

  @override
  String get soFar => 'Heute bisher';

  @override
  String get water => 'Wasser';

  @override
  String get eyes => 'Augen';

  @override
  String get stretching => 'Dehnen';

  @override
  String get standingLabel => 'Stehen';

  @override
  String get sittingLabel => 'Im Sitzen';

  @override
  String get walks => 'Gänge';

  @override
  String get plannedLabel => 'Geplant';

  @override
  String get deskLabel => 'Tisch';

  @override
  String glassesOf(int count, int goal) {
    return '$count von $goal Gläsern';
  }

  @override
  String eyeBreaks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Pausen von 20 s',
      one: '1 Pause von 20 s',
      zero: 'Noch keine Pause',
    );
    return '$_temp0';
  }

  @override
  String timesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-mal',
      one: '1-mal',
      zero: 'Noch nicht',
    );
    return '$_temp0';
  }

  @override
  String get addGlass => 'Glas dazu';

  @override
  String get restNow => 'Ausruhen';

  @override
  String get stretched => 'Gedehnt';

  @override
  String durationMin(int minutes) {
    return '$minutes Min.';
  }

  @override
  String durationHourMin(int hours, int minutes) {
    return '$hours Std. $minutes Min.';
  }

  @override
  String get dayTitle => 'Dein Tag auf Tischhöhe';

  @override
  String dayLineLabel(String duration) {
    return 'Heute $duration im Stehen';
  }

  @override
  String get remindTitle => 'Woran ich dich erinnere';

  @override
  String get addReminder => 'Erinnerung hinzufügen';

  @override
  String get newReminder => 'Neue Erinnerung';

  @override
  String get reminderName => 'Woran soll ich dich erinnern?';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get add => 'Hinzufügen';

  @override
  String delete(String name) {
    return '$name löschen';
  }

  @override
  String everyMinutes(int minutes) {
    return 'Alle $minutes Min.';
  }

  @override
  String frequencyOf(String name) {
    return 'Häufigkeit: $name';
  }

  @override
  String get levelIcon => 'Symbol';

  @override
  String get levelCard => 'Karte';

  @override
  String get levelScreen => 'Vollbild';

  @override
  String get levelHelp =>
      'Symbol ändert nur das Symbol in der Menüleiste oder im Infobereich. Karte erscheint in einer Ecke und nimmt dir nie die Tastatur weg. Vollbild bedeckt den Bildschirm, bis du fertig bist oder überspringst.';

  @override
  String get whenTitle => 'Wann ich dich in Ruhe lasse';

  @override
  String get whenAway => 'Wenn ich schon vom Computer weg bin';

  @override
  String get workHours => 'Arbeitszeit';

  @override
  String get from => 'Von';

  @override
  String get to => 'Bis';

  @override
  String get workDays => 'Arbeitstage';

  @override
  String get generalTitle => 'Allgemein';

  @override
  String get language => 'Sprache';

  @override
  String get systemLanguage => 'Systemsprache';

  @override
  String get launchAtLogin => 'Beim Anmelden öffnen';

  @override
  String get deskTitle => 'Dein Tisch';

  @override
  String get welcomeTitle => 'Arbeite, ohne dich zu vergessen';

  @override
  String get welcomeBody =>
      'Aupa erinnert dich ans Trinken, Bewegen, Dehnen und Ausruhen der Augen. Den Rest der Zeit stört es nicht.';

  @override
  String get deskQuestion => 'Wie ist dein Tisch?';

  @override
  String get deskAdjustable => 'Höhenverstellbar';

  @override
  String get deskAdjustableNote => 'Ich sage dir, wann hoch und runter';

  @override
  String get deskFixed => 'Fest';

  @override
  String get deskFixedNote => 'Ich schlage 2 Minuten Gehen vor';

  @override
  String get sittingHeight => 'Höhe im Sitzen (cm)';

  @override
  String get standingHeight => 'Höhe im Stehen (cm)';

  @override
  String get heightRange => '55 bis 135';

  @override
  String get habitsQuestion => 'Woran soll ich dich erinnern?';

  @override
  String get changeLater =>
      'Häufigkeit und Art der Hinweise kannst du jederzeit ändern.';

  @override
  String get start => 'Tag beginnen';

  @override
  String get eyeTitle => 'Schau etwas in 6 Metern Entfernung an';

  @override
  String get eyeBody =>
      'Ein Fenster oder das Ende des Raums reicht. Blinzle langsam und entspanne deine Augen.';

  @override
  String get eyeDoneTitle => 'Fertig, Augen ausgeruht';

  @override
  String get seconds => 'Sekunden';

  @override
  String secondsLeft(int count) {
    return 'Noch $count Sekunden';
  }

  @override
  String get backToWork => 'Zurück zur Arbeit';

  @override
  String noticeStandBody(int minutes, int cm) {
    return 'Du sitzt seit $minutes Min. Stell den Tisch auf $cm cm.';
  }

  @override
  String noticeSitBody(int minutes, int cm) {
    return 'Du stehst seit $minutes Min. Stell den Tisch auf $cm cm.';
  }

  @override
  String get noticeWaterTitle => 'Zeit für ein Glas Wasser';

  @override
  String noticeWaterBody(int count, int goal) {
    return 'Bisher $count von $goal Gläsern.';
  }

  @override
  String get noticeStretchTitle => 'Zeit zum Dehnen';

  @override
  String get noticeStretchBody =>
      'Kreise die Schultern, neige den Kopf zu beiden Seiten und öffne die Hände.';

  @override
  String get noticePostureTitle => 'Wie ist deine Haltung?';

  @override
  String get noticeEyesTitle => 'Ruh deine Augen aus';

  @override
  String nextUp(int minutes) {
    return 'Als Nächstes, in $minutes Min.';
  }

  @override
  String get nextNow => 'Jetzt';

  @override
  String get nothingNext => 'Nichts geplant';

  @override
  String inMinutes(int minutes) {
    return 'in $minutes Min.';
  }

  @override
  String addGlassCount(int count, int goal) {
    return 'Glas dazu ($count/$goal)';
  }

  @override
  String get openApp => 'Aupa öffnen';

  @override
  String get quit => 'Aupa beenden';

  @override
  String get closePanel => 'Schließen';

  @override
  String durationHour(int hours) {
    return '$hours Std.';
  }

  @override
  String get headNoMoreToday => 'Für heute kein Wechsel mehr';
}
