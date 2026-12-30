import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of L10n
/// returned by `L10n.of(context)`.
///
/// Applications need to include `L10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: L10n.localizationsDelegates,
///   supportedLocales: L10n.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the L10n.supportedLocales
/// property.
abstract class L10n {
  L10n(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static L10n of(BuildContext context) {
    return Localizations.of<L10n>(context, L10n)!;
  }

  static const LocalizationsDelegate<L10n> delegate = _L10nDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Aupa'**
  String get appName;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @reminders.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get reminders;

  /// No description provided for @muteHour.
  ///
  /// In en, this message translates to:
  /// **'Mute for 1 hour'**
  String get muteHour;

  /// No description provided for @unmute.
  ///
  /// In en, this message translates to:
  /// **'Resume reminders'**
  String get unmute;

  /// No description provided for @mutedUntil.
  ///
  /// In en, this message translates to:
  /// **'Muted until {time}'**
  String mutedUntil(String time);

  /// No description provided for @kindStand.
  ///
  /// In en, this message translates to:
  /// **'Stand up'**
  String get kindStand;

  /// No description provided for @kindWalk.
  ///
  /// In en, this message translates to:
  /// **'Get up and walk'**
  String get kindWalk;

  /// No description provided for @kindEyes.
  ///
  /// In en, this message translates to:
  /// **'Rest your eyes'**
  String get kindEyes;

  /// No description provided for @kindWater.
  ///
  /// In en, this message translates to:
  /// **'Drink water'**
  String get kindWater;

  /// No description provided for @kindStretch.
  ///
  /// In en, this message translates to:
  /// **'Stretch'**
  String get kindStretch;

  /// No description provided for @kindPosture.
  ///
  /// In en, this message translates to:
  /// **'Check your posture'**
  String get kindPosture;

  /// No description provided for @noteStand.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min standing, desk at {cm} cm'**
  String noteStand(int minutes, int cm);

  /// No description provided for @noteWalk.
  ///
  /// In en, this message translates to:
  /// **'A 2-minute walk'**
  String get noteWalk;

  /// No description provided for @noteEyes.
  ///
  /// In en, this message translates to:
  /// **'20 s looking 6 metres away'**
  String get noteEyes;

  /// No description provided for @noteWater.
  ///
  /// In en, this message translates to:
  /// **'{goal} glasses a day'**
  String noteWater(int goal);

  /// No description provided for @noteStretch.
  ///
  /// In en, this message translates to:
  /// **'Neck, shoulders and wrists'**
  String get noteStretch;

  /// No description provided for @notePosture.
  ///
  /// In en, this message translates to:
  /// **'Back supported, shoulders loose'**
  String get notePosture;

  /// No description provided for @noteCustom.
  ///
  /// In en, this message translates to:
  /// **'Your own reminder'**
  String get noteCustom;

  /// No description provided for @headStandIn.
  ///
  /// In en, this message translates to:
  /// **'Stand up in {minutes} min'**
  String headStandIn(int minutes);

  /// No description provided for @headStandNow.
  ///
  /// In en, this message translates to:
  /// **'Time to stand up'**
  String get headStandNow;

  /// No description provided for @headSitIn.
  ///
  /// In en, this message translates to:
  /// **'Stay standing for {minutes} min'**
  String headSitIn(int minutes);

  /// No description provided for @headSitNow.
  ///
  /// In en, this message translates to:
  /// **'Time to sit down'**
  String get headSitNow;

  /// No description provided for @headWalkIn.
  ///
  /// In en, this message translates to:
  /// **'Take a walk in {minutes} min'**
  String headWalkIn(int minutes);

  /// No description provided for @headWalkNow.
  ///
  /// In en, this message translates to:
  /// **'Time for a short walk'**
  String get headWalkNow;

  /// No description provided for @headOffHours.
  ///
  /// In en, this message translates to:
  /// **'You are done for now'**
  String get headOffHours;

  /// No description provided for @headMuted.
  ///
  /// In en, this message translates to:
  /// **'Quiet for a while'**
  String get headMuted;

  /// No description provided for @headStandOff.
  ///
  /// In en, this message translates to:
  /// **'Standing reminder is off'**
  String get headStandOff;

  /// No description provided for @bodyStand.
  ///
  /// In en, this message translates to:
  /// **'Raise the desk to {cm} cm. Half the point is just changing position.'**
  String bodyStand(int cm);

  /// No description provided for @bodySit.
  ///
  /// In en, this message translates to:
  /// **'Share your weight between both legs. I will tell you when to sit.'**
  String get bodySit;

  /// No description provided for @bodyWalk.
  ///
  /// In en, this message translates to:
  /// **'To the window, to get water, or once around the room.'**
  String get bodyWalk;

  /// No description provided for @bodyOffHours.
  ///
  /// In en, this message translates to:
  /// **'Reminders start again at {time}.'**
  String bodyOffHours(String time);

  /// No description provided for @bodyStandOff.
  ///
  /// In en, this message translates to:
  /// **'Turn it on in Reminders to alternate between sitting and standing.'**
  String get bodyStandOff;

  /// No description provided for @statusSitting.
  ///
  /// In en, this message translates to:
  /// **'In the chair since {time}, desk at {cm} cm'**
  String statusSitting(String time, int cm);

  /// No description provided for @statusStanding.
  ///
  /// In en, this message translates to:
  /// **'Standing since {time}, desk at {cm} cm'**
  String statusStanding(String time, int cm);

  /// No description provided for @statusFixed.
  ///
  /// In en, this message translates to:
  /// **'Fixed desk'**
  String get statusFixed;

  /// No description provided for @actStanding.
  ///
  /// In en, this message translates to:
  /// **'I am standing'**
  String get actStanding;

  /// No description provided for @actSitting.
  ///
  /// In en, this message translates to:
  /// **'I sat down'**
  String get actSitting;

  /// No description provided for @actWalked.
  ///
  /// In en, this message translates to:
  /// **'I had a walk'**
  String get actWalked;

  /// No description provided for @actSnooze.
  ///
  /// In en, this message translates to:
  /// **'In 5 min'**
  String get actSnooze;

  /// No description provided for @actSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get actSkip;

  /// No description provided for @actDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get actDone;

  /// No description provided for @soFar.
  ///
  /// In en, this message translates to:
  /// **'So far today'**
  String get soFar;

  /// No description provided for @water.
  ///
  /// In en, this message translates to:
  /// **'Water'**
  String get water;

  /// No description provided for @eyes.
  ///
  /// In en, this message translates to:
  /// **'Eyes'**
  String get eyes;

  /// No description provided for @stretching.
  ///
  /// In en, this message translates to:
  /// **'Stretching'**
  String get stretching;

  /// No description provided for @standingLabel.
  ///
  /// In en, this message translates to:
  /// **'Standing'**
  String get standingLabel;

  /// No description provided for @sittingLabel.
  ///
  /// In en, this message translates to:
  /// **'In the chair'**
  String get sittingLabel;

  /// No description provided for @walks.
  ///
  /// In en, this message translates to:
  /// **'Walks'**
  String get walks;

  /// No description provided for @plannedLabel.
  ///
  /// In en, this message translates to:
  /// **'Planned'**
  String get plannedLabel;

  /// No description provided for @deskLabel.
  ///
  /// In en, this message translates to:
  /// **'Desk'**
  String get deskLabel;

  /// No description provided for @glassesOf.
  ///
  /// In en, this message translates to:
  /// **'{count} of {goal} glasses'**
  String glassesOf(int count, int goal);

  /// No description provided for @eyeBreaks.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No breaks yet} =1{1 break of 20 s} other{{count} breaks of 20 s}}'**
  String eyeBreaks(int count);

  /// No description provided for @timesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Not yet} =1{Once} other{{count} times}}'**
  String timesCount(int count);

  /// No description provided for @addGlass.
  ///
  /// In en, this message translates to:
  /// **'Add a glass'**
  String get addGlass;

  /// No description provided for @restNow.
  ///
  /// In en, this message translates to:
  /// **'Rest now'**
  String get restNow;

  /// No description provided for @stretched.
  ///
  /// In en, this message translates to:
  /// **'I stretched'**
  String get stretched;

  /// No description provided for @durationMin.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String durationMin(int minutes);

  /// No description provided for @durationHourMin.
  ///
  /// In en, this message translates to:
  /// **'{hours} h {minutes} min'**
  String durationHourMin(int hours, int minutes);

  /// No description provided for @dayTitle.
  ///
  /// In en, this message translates to:
  /// **'Your day at desk height'**
  String get dayTitle;

  /// No description provided for @dayLineLabel.
  ///
  /// In en, this message translates to:
  /// **'Standing for {duration} today'**
  String dayLineLabel(String duration);

  /// No description provided for @remindTitle.
  ///
  /// In en, this message translates to:
  /// **'What I remind you of'**
  String get remindTitle;

  /// No description provided for @addReminder.
  ///
  /// In en, this message translates to:
  /// **'Add reminder'**
  String get addReminder;

  /// No description provided for @newReminder.
  ///
  /// In en, this message translates to:
  /// **'New reminder'**
  String get newReminder;

  /// No description provided for @reminderName.
  ///
  /// In en, this message translates to:
  /// **'What should I remind you of?'**
  String get reminderName;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}'**
  String delete(String name);

  /// No description provided for @everyMinutes.
  ///
  /// In en, this message translates to:
  /// **'Every {minutes} min'**
  String everyMinutes(int minutes);

  /// No description provided for @frequencyOf.
  ///
  /// In en, this message translates to:
  /// **'How often: {name}'**
  String frequencyOf(String name);

  /// No description provided for @levelIcon.
  ///
  /// In en, this message translates to:
  /// **'Icon'**
  String get levelIcon;

  /// No description provided for @levelCard.
  ///
  /// In en, this message translates to:
  /// **'Card'**
  String get levelCard;

  /// No description provided for @levelScreen.
  ///
  /// In en, this message translates to:
  /// **'Screen'**
  String get levelScreen;

  /// No description provided for @levelHelp.
  ///
  /// In en, this message translates to:
  /// **'Icon only changes the menu bar or tray icon. Card appears in a corner and never takes the keyboard. Screen covers the display until you finish or skip.'**
  String get levelHelp;

  /// No description provided for @whenTitle.
  ///
  /// In en, this message translates to:
  /// **'When I leave you alone'**
  String get whenTitle;

  /// No description provided for @whenAway.
  ///
  /// In en, this message translates to:
  /// **'When I am already away from the computer'**
  String get whenAway;

  /// No description provided for @workHours.
  ///
  /// In en, this message translates to:
  /// **'Working hours'**
  String get workHours;

  /// No description provided for @from.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get from;

  /// No description provided for @to.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get to;

  /// No description provided for @workDays.
  ///
  /// In en, this message translates to:
  /// **'Working days'**
  String get workDays;

  /// No description provided for @generalTitle.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get generalTitle;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @systemLanguage.
  ///
  /// In en, this message translates to:
  /// **'System language'**
  String get systemLanguage;

  /// No description provided for @launchAtLogin.
  ///
  /// In en, this message translates to:
  /// **'Open when I log in'**
  String get launchAtLogin;

  /// No description provided for @deskTitle.
  ///
  /// In en, this message translates to:
  /// **'Your desk'**
  String get deskTitle;

  /// No description provided for @welcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Work without forgetting yourself'**
  String get welcomeTitle;

  /// No description provided for @welcomeBody.
  ///
  /// In en, this message translates to:
  /// **'Aupa reminds you to drink, move, stretch and rest your eyes, and stays out of the way the rest of the time.'**
  String get welcomeBody;

  /// No description provided for @deskQuestion.
  ///
  /// In en, this message translates to:
  /// **'What is your desk like?'**
  String get deskQuestion;

  /// No description provided for @deskAdjustable.
  ///
  /// In en, this message translates to:
  /// **'Height-adjustable'**
  String get deskAdjustable;

  /// No description provided for @deskAdjustableNote.
  ///
  /// In en, this message translates to:
  /// **'I tell you when to raise and lower it'**
  String get deskAdjustableNote;

  /// No description provided for @deskFixed.
  ///
  /// In en, this message translates to:
  /// **'Fixed'**
  String get deskFixed;

  /// No description provided for @deskFixedNote.
  ///
  /// In en, this message translates to:
  /// **'I suggest a 2-minute walk instead'**
  String get deskFixedNote;

  /// No description provided for @sittingHeight.
  ///
  /// In en, this message translates to:
  /// **'Sitting height (cm)'**
  String get sittingHeight;

  /// No description provided for @standingHeight.
  ///
  /// In en, this message translates to:
  /// **'Standing height (cm)'**
  String get standingHeight;

  /// No description provided for @heightRange.
  ///
  /// In en, this message translates to:
  /// **'55 to 135'**
  String get heightRange;

  /// No description provided for @habitsQuestion.
  ///
  /// In en, this message translates to:
  /// **'What should I remind you of?'**
  String get habitsQuestion;

  /// No description provided for @changeLater.
  ///
  /// In en, this message translates to:
  /// **'You can change how often and how loudly at any time.'**
  String get changeLater;

  /// No description provided for @start.
  ///
  /// In en, this message translates to:
  /// **'Start the day'**
  String get start;

  /// No description provided for @eyeTitle.
  ///
  /// In en, this message translates to:
  /// **'Look at something 6 metres away'**
  String get eyeTitle;

  /// No description provided for @eyeBody.
  ///
  /// In en, this message translates to:
  /// **'A window or the far end of the room will do. Blink slowly and let your eyes relax.'**
  String get eyeBody;

  /// No description provided for @eyeDoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Done, eyes rested'**
  String get eyeDoneTitle;

  /// No description provided for @seconds.
  ///
  /// In en, this message translates to:
  /// **'seconds'**
  String get seconds;

  /// No description provided for @secondsLeft.
  ///
  /// In en, this message translates to:
  /// **'{count} seconds left'**
  String secondsLeft(int count);

  /// No description provided for @backToWork.
  ///
  /// In en, this message translates to:
  /// **'Back to work'**
  String get backToWork;

  /// No description provided for @noticeStandBody.
  ///
  /// In en, this message translates to:
  /// **'You have been in the chair for {minutes} min. Raise the desk to {cm} cm.'**
  String noticeStandBody(int minutes, int cm);

  /// No description provided for @noticeSitBody.
  ///
  /// In en, this message translates to:
  /// **'You have been standing for {minutes} min. Lower the desk to {cm} cm.'**
  String noticeSitBody(int minutes, int cm);

  /// No description provided for @noticeWaterTitle.
  ///
  /// In en, this message translates to:
  /// **'Time for some water'**
  String get noticeWaterTitle;

  /// No description provided for @noticeWaterBody.
  ///
  /// In en, this message translates to:
  /// **'{count} of {goal} glasses so far.'**
  String noticeWaterBody(int count, int goal);

  /// No description provided for @noticeStretchTitle.
  ///
  /// In en, this message translates to:
  /// **'Time to stretch'**
  String get noticeStretchTitle;

  /// No description provided for @noticeStretchBody.
  ///
  /// In en, this message translates to:
  /// **'Roll your shoulders, tilt your neck to each side and open your hands.'**
  String get noticeStretchBody;

  /// No description provided for @noticePostureTitle.
  ///
  /// In en, this message translates to:
  /// **'How is your posture?'**
  String get noticePostureTitle;

  /// No description provided for @noticeEyesTitle.
  ///
  /// In en, this message translates to:
  /// **'Rest your eyes'**
  String get noticeEyesTitle;

  /// No description provided for @nextUp.
  ///
  /// In en, this message translates to:
  /// **'Next, in {minutes} min'**
  String nextUp(int minutes);

  /// No description provided for @nextNow.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get nextNow;

  /// No description provided for @nothingNext.
  ///
  /// In en, this message translates to:
  /// **'Nothing coming up'**
  String get nothingNext;

  /// No description provided for @inMinutes.
  ///
  /// In en, this message translates to:
  /// **'in {minutes} min'**
  String inMinutes(int minutes);

  /// No description provided for @addGlassCount.
  ///
  /// In en, this message translates to:
  /// **'Add a glass ({count}/{goal})'**
  String addGlassCount(int count, int goal);

  /// No description provided for @openApp.
  ///
  /// In en, this message translates to:
  /// **'Open Aupa'**
  String get openApp;

  /// No description provided for @quit.
  ///
  /// In en, this message translates to:
  /// **'Quit Aupa'**
  String get quit;

  /// No description provided for @closePanel.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get closePanel;

  /// No description provided for @durationHour.
  ///
  /// In en, this message translates to:
  /// **'{hours} h'**
  String durationHour(int hours);

  /// No description provided for @headNoMoreToday.
  ///
  /// In en, this message translates to:
  /// **'No more changes today'**
  String get headNoMoreToday;
}

class _L10nDelegate extends LocalizationsDelegate<L10n> {
  const _L10nDelegate();

  @override
  Future<L10n> load(Locale locale) {
    return SynchronousFuture<L10n>(lookupL10n(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['de', 'en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_L10nDelegate old) => false;
}

L10n lookupL10n(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return L10nDe();
    case 'en':
      return L10nEn();
    case 'es':
      return L10nEs();
  }

  throw FlutterError(
    'L10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
