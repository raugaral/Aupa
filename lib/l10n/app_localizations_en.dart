// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class L10nEn extends L10n {
  L10nEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Aupa';

  @override
  String get today => 'Today';

  @override
  String get reminders => 'Reminders';

  @override
  String get muteHour => 'Mute for 1 hour';

  @override
  String get unmute => 'Resume reminders';

  @override
  String mutedUntil(String time) {
    return 'Muted until $time';
  }

  @override
  String get kindStand => 'Stand up';

  @override
  String get kindWalk => 'Get up and walk';

  @override
  String get kindEyes => 'Rest your eyes';

  @override
  String get kindWater => 'Drink water';

  @override
  String get kindStretch => 'Stretch';

  @override
  String get kindPosture => 'Check your posture';

  @override
  String noteStand(int minutes, int cm) {
    return '$minutes min standing, desk at $cm cm';
  }

  @override
  String get noteWalk => 'A 2-minute walk';

  @override
  String get noteEyes => '20 s looking 6 metres away';

  @override
  String noteWater(int goal) {
    return '$goal glasses a day';
  }

  @override
  String get noteStretch => 'Neck, shoulders and wrists';

  @override
  String get notePosture => 'Back supported, shoulders loose';

  @override
  String get noteCustom => 'Your own reminder';

  @override
  String headStandIn(int minutes) {
    return 'Stand up in $minutes min';
  }

  @override
  String get headStandNow => 'Time to stand up';

  @override
  String headSitIn(int minutes) {
    return 'Stay standing for $minutes min';
  }

  @override
  String get headSitNow => 'Time to sit down';

  @override
  String headWalkIn(int minutes) {
    return 'Take a walk in $minutes min';
  }

  @override
  String get headWalkNow => 'Time for a short walk';

  @override
  String get headOffHours => 'You are done for now';

  @override
  String get headMuted => 'Quiet for a while';

  @override
  String get headStandOff => 'Standing reminder is off';

  @override
  String bodyStand(int cm) {
    return 'Raise the desk to $cm cm. Half the point is just changing position.';
  }

  @override
  String get bodySit =>
      'Share your weight between both legs. I will tell you when to sit.';

  @override
  String get bodyWalk =>
      'To the window, to get water, or once around the room.';

  @override
  String bodyOffHours(String time) {
    return 'Reminders start again at $time.';
  }

  @override
  String get bodyStandOff =>
      'Turn it on in Reminders to alternate between sitting and standing.';

  @override
  String statusSitting(String time, int cm) {
    return 'In the chair since $time, desk at $cm cm';
  }

  @override
  String statusStanding(String time, int cm) {
    return 'Standing since $time, desk at $cm cm';
  }

  @override
  String get statusFixed => 'Fixed desk';

  @override
  String get actStanding => 'I am standing';

  @override
  String get actSitting => 'I sat down';

  @override
  String get actWalked => 'I had a walk';

  @override
  String get actSnooze => 'In 5 min';

  @override
  String get actSkip => 'Skip';

  @override
  String get actDone => 'Done';

  @override
  String get soFar => 'So far today';

  @override
  String get water => 'Water';

  @override
  String get eyes => 'Eyes';

  @override
  String get stretching => 'Stretching';

  @override
  String get standingLabel => 'Standing';

  @override
  String get sittingLabel => 'In the chair';

  @override
  String get walks => 'Walks';

  @override
  String get plannedLabel => 'Planned';

  @override
  String get deskLabel => 'Desk';

  @override
  String glassesOf(int count, int goal) {
    return '$count of $goal glasses';
  }

  @override
  String eyeBreaks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count breaks of 20 s',
      one: '1 break of 20 s',
      zero: 'No breaks yet',
    );
    return '$_temp0';
  }

  @override
  String timesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count times',
      one: 'Once',
      zero: 'Not yet',
    );
    return '$_temp0';
  }

  @override
  String get addGlass => 'Add a glass';

  @override
  String get restNow => 'Rest now';

  @override
  String get stretched => 'I stretched';

  @override
  String durationMin(int minutes) {
    return '$minutes min';
  }

  @override
  String durationHourMin(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String get dayTitle => 'Your day at desk height';

  @override
  String dayLineLabel(String duration) {
    return 'Standing for $duration today';
  }

  @override
  String get remindTitle => 'What I remind you of';

  @override
  String get addReminder => 'Add reminder';

  @override
  String get newReminder => 'New reminder';

  @override
  String get reminderName => 'What should I remind you of?';

  @override
  String get cancel => 'Cancel';

  @override
  String get add => 'Add';

  @override
  String delete(String name) {
    return 'Delete $name';
  }

  @override
  String everyMinutes(int minutes) {
    return 'Every $minutes min';
  }

  @override
  String frequencyOf(String name) {
    return 'How often: $name';
  }

  @override
  String get levelIcon => 'Icon';

  @override
  String get levelCard => 'Card';

  @override
  String get levelScreen => 'Screen';

  @override
  String get levelHelp =>
      'Icon only changes the menu bar or tray icon. Card appears in a corner and never takes the keyboard. Screen covers the display until you finish or skip.';

  @override
  String get whenTitle => 'When I leave you alone';

  @override
  String get whenAway => 'When I am already away from the computer';

  @override
  String get workHours => 'Working hours';

  @override
  String get from => 'From';

  @override
  String get to => 'To';

  @override
  String get workDays => 'Working days';

  @override
  String get generalTitle => 'General';

  @override
  String get language => 'Language';

  @override
  String get systemLanguage => 'System language';

  @override
  String get launchAtLogin => 'Open when I log in';

  @override
  String get deskTitle => 'Your desk';

  @override
  String get welcomeTitle => 'Work without forgetting yourself';

  @override
  String get welcomeBody =>
      'Aupa reminds you to drink, move, stretch and rest your eyes, and stays out of the way the rest of the time.';

  @override
  String get deskQuestion => 'What is your desk like?';

  @override
  String get deskAdjustable => 'Height-adjustable';

  @override
  String get deskAdjustableNote => 'I tell you when to raise and lower it';

  @override
  String get deskFixed => 'Fixed';

  @override
  String get deskFixedNote => 'I suggest a 2-minute walk instead';

  @override
  String get sittingHeight => 'Sitting height (cm)';

  @override
  String get standingHeight => 'Standing height (cm)';

  @override
  String get heightRange => '55 to 135';

  @override
  String get habitsQuestion => 'What should I remind you of?';

  @override
  String get changeLater =>
      'You can change how often and how loudly at any time.';

  @override
  String get start => 'Start the day';

  @override
  String get eyeTitle => 'Look at something 6 metres away';

  @override
  String get eyeBody =>
      'A window or the far end of the room will do. Blink slowly and let your eyes relax.';

  @override
  String get eyeDoneTitle => 'Done, eyes rested';

  @override
  String get seconds => 'seconds';

  @override
  String secondsLeft(int count) {
    return '$count seconds left';
  }

  @override
  String get backToWork => 'Back to work';

  @override
  String noticeStandBody(int minutes, int cm) {
    return 'You have been in the chair for $minutes min. Raise the desk to $cm cm.';
  }

  @override
  String noticeSitBody(int minutes, int cm) {
    return 'You have been standing for $minutes min. Lower the desk to $cm cm.';
  }

  @override
  String get noticeWaterTitle => 'Time for some water';

  @override
  String noticeWaterBody(int count, int goal) {
    return '$count of $goal glasses so far.';
  }

  @override
  String get noticeStretchTitle => 'Time to stretch';

  @override
  String get noticeStretchBody =>
      'Roll your shoulders, tilt your neck to each side and open your hands.';

  @override
  String get noticePostureTitle => 'How is your posture?';

  @override
  String get noticeEyesTitle => 'Rest your eyes';

  @override
  String nextUp(int minutes) {
    return 'Next, in $minutes min';
  }

  @override
  String get nextNow => 'Now';

  @override
  String get nothingNext => 'Nothing coming up';

  @override
  String inMinutes(int minutes) {
    return 'in $minutes min';
  }

  @override
  String addGlassCount(int count, int goal) {
    return 'Add a glass ($count/$goal)';
  }

  @override
  String get openApp => 'Open Aupa';

  @override
  String get quit => 'Quit Aupa';

  @override
  String get closePanel => 'Close';

  @override
  String durationHour(int hours) {
    return '$hours h';
  }

  @override
  String get headNoMoreToday => 'No more changes today';
}
