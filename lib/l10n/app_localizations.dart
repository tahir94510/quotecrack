import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_it.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_tr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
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
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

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
    Locale('fr'),
    Locale('it'),
    Locale('pt'),
    Locale('tr'),
  ];

  /// No description provided for @aboutThisQuote.
  ///
  /// In en, this message translates to:
  /// **'About this quote'**
  String get aboutThisQuote;

  /// No description provided for @a11yLetterCellEmpty.
  ///
  /// In en, this message translates to:
  /// **'Clue {letter}, empty'**
  String a11yLetterCellEmpty(String letter);

  /// No description provided for @a11yLetterCellFilled.
  ///
  /// In en, this message translates to:
  /// **'Clue {letter}, answer {guess}'**
  String a11yLetterCellFilled(String letter, String guess);

  /// No description provided for @a11yDismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get a11yDismiss;

  /// No description provided for @a11yBackspace.
  ///
  /// In en, this message translates to:
  /// **'Backspace'**
  String get a11yBackspace;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @sectionAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get sectionAppearance;

  /// No description provided for @sectionLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get sectionLanguage;

  /// No description provided for @sectionGameplay.
  ///
  /// In en, this message translates to:
  /// **'Gameplay'**
  String get sectionGameplay;

  /// No description provided for @sectionDailyReminder.
  ///
  /// In en, this message translates to:
  /// **'Daily reminder'**
  String get sectionDailyReminder;

  /// No description provided for @sectionPremium.
  ///
  /// In en, this message translates to:
  /// **'Premium'**
  String get sectionPremium;

  /// No description provided for @sectionPrivacyAbout.
  ///
  /// In en, this message translates to:
  /// **'Privacy & about'**
  String get sectionPrivacyAbout;

  /// No description provided for @appLanguage.
  ///
  /// In en, this message translates to:
  /// **'App language'**
  String get appLanguage;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get languageSystem;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @themeAutoSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Auto (follows your device)'**
  String get themeAutoSubtitle;

  /// No description provided for @themeAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get themeAuto;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @themeSepia.
  ///
  /// In en, this message translates to:
  /// **'Sepia'**
  String get themeSepia;

  /// No description provided for @textSize.
  ///
  /// In en, this message translates to:
  /// **'Text size'**
  String get textSize;

  /// No description provided for @colorblindTitle.
  ///
  /// In en, this message translates to:
  /// **'Colorblind-friendly colors'**
  String get colorblindTitle;

  /// No description provided for @colorblindSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Blue/orange highlights instead of red'**
  String get colorblindSubtitle;

  /// No description provided for @highContrastTitle.
  ///
  /// In en, this message translates to:
  /// **'High-contrast colors'**
  String get highContrastTitle;

  /// No description provided for @highContrastSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Stronger text, borders and highlights'**
  String get highContrastSubtitle;

  /// No description provided for @batterySaverTitle.
  ///
  /// In en, this message translates to:
  /// **'Battery saver'**
  String get batterySaverTitle;

  /// No description provided for @batterySaverSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Caps the screen refresh rate to save power'**
  String get batterySaverSubtitle;

  /// No description provided for @errorCheckingTitle.
  ///
  /// In en, this message translates to:
  /// **'Error checking'**
  String get errorCheckingTitle;

  /// No description provided for @errorCheckingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Mark wrong letters once the board is full'**
  String get errorCheckingSubtitle;

  /// No description provided for @showTimerTitle.
  ///
  /// In en, this message translates to:
  /// **'Show timer'**
  String get showTimerTitle;

  /// No description provided for @showTimerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Turn it off and nobody is counting'**
  String get showTimerSubtitle;

  /// No description provided for @hapticsTitle.
  ///
  /// In en, this message translates to:
  /// **'Haptic feedback'**
  String get hapticsTitle;

  /// No description provided for @vibrationStrength.
  ///
  /// In en, this message translates to:
  /// **'Vibration strength'**
  String get vibrationStrength;

  /// No description provided for @soundEffectsTitle.
  ///
  /// In en, this message translates to:
  /// **'Sound effects'**
  String get soundEffectsTitle;

  /// No description provided for @soundEffectsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Notes from a real piano'**
  String get soundEffectsSubtitle;

  /// No description provided for @effectsVolume.
  ///
  /// In en, this message translates to:
  /// **'Effects volume'**
  String get effectsVolume;

  /// No description provided for @musicTitle.
  ///
  /// In en, this message translates to:
  /// **'Music'**
  String get musicTitle;

  /// No description provided for @musicSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Bach, Schubert and Pachelbel, played softly'**
  String get musicSubtitle;

  /// No description provided for @musicVolume.
  ///
  /// In en, this message translates to:
  /// **'Music volume'**
  String get musicVolume;

  /// No description provided for @remindMeDaily.
  ///
  /// In en, this message translates to:
  /// **'Remind me daily'**
  String get remindMeDaily;

  /// No description provided for @reminderAt.
  ///
  /// In en, this message translates to:
  /// **'At {time}'**
  String reminderAt(String time);

  /// No description provided for @neverMissStreak.
  ///
  /// In en, this message translates to:
  /// **'Never miss your streak'**
  String get neverMissStreak;

  /// No description provided for @reminderTime.
  ///
  /// In en, this message translates to:
  /// **'Reminder time'**
  String get reminderTime;

  /// No description provided for @premiumActive.
  ///
  /// In en, this message translates to:
  /// **'Premium active'**
  String get premiumActive;

  /// No description provided for @premiumActiveSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Thank you for supporting Quotecrack!'**
  String get premiumActiveSubtitle;

  /// No description provided for @goPremium.
  ///
  /// In en, this message translates to:
  /// **'Go Premium'**
  String get goPremium;

  /// No description provided for @goPremiumSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Remove ads, unlimited hints, bonus packs'**
  String get goPremiumSubtitle;

  /// No description provided for @restorePurchases.
  ///
  /// In en, this message translates to:
  /// **'Restore purchases'**
  String get restorePurchases;

  /// No description provided for @checkingPurchases.
  ///
  /// In en, this message translates to:
  /// **'Checking previous purchases…'**
  String get checkingPurchases;

  /// No description provided for @privacyOptions.
  ///
  /// In en, this message translates to:
  /// **'Privacy options'**
  String get privacyOptions;

  /// No description provided for @privacyOptionsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage your ad consent choices'**
  String get privacyOptionsSubtitle;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get privacyPolicy;

  /// No description provided for @openSourceLicenses.
  ///
  /// In en, this message translates to:
  /// **'Open-source licenses'**
  String get openSourceLicenses;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get version;

  /// No description provided for @startupErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Quotecrack couldn\'t start'**
  String get startupErrorTitle;

  /// No description provided for @startupErrorBody.
  ///
  /// In en, this message translates to:
  /// **'Please close the app fully and open it again. If this keeps happening, reinstalling will fix it.'**
  String get startupErrorBody;

  /// No description provided for @homeDailyLabel.
  ///
  /// In en, this message translates to:
  /// **'DAILY PUZZLE'**
  String get homeDailyLabel;

  /// No description provided for @homeDailySolved.
  ///
  /// In en, this message translates to:
  /// **'Done for today. A new one opens tomorrow.'**
  String get homeDailySolved;

  /// No description provided for @homeDailyMissed.
  ///
  /// In en, this message translates to:
  /// **'Missed a day? Tap it to solve it now and keep your streak.'**
  String get homeDailyMissed;

  /// No description provided for @homeDailyAwaits.
  ///
  /// In en, this message translates to:
  /// **'Today: a line by {author}'**
  String homeDailyAwaits(String author);

  /// Shown as a snackbar when the player presses the system back button once on the home screen; a second press within ~2s exits the app.
  ///
  /// In en, this message translates to:
  /// **'Press back again to exit'**
  String get pressBackAgainToExit;

  /// No description provided for @homeContinueLabel.
  ///
  /// In en, this message translates to:
  /// **'CONTINUE'**
  String get homeContinueLabel;

  /// No description provided for @homeContinueSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pick up where you left off'**
  String get homeContinueSubtitle;

  /// No description provided for @continuePlaying.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continuePlaying;

  /// No description provided for @playNow.
  ///
  /// In en, this message translates to:
  /// **'Play now'**
  String get playNow;

  /// No description provided for @replay.
  ///
  /// In en, this message translates to:
  /// **'Replay'**
  String get replay;

  /// No description provided for @puzzlePacks.
  ///
  /// In en, this message translates to:
  /// **'Puzzle packs'**
  String get puzzlePacks;

  /// No description provided for @packsSolved.
  ///
  /// In en, this message translates to:
  /// **'{solved} of {total} solved'**
  String packsSolved(int solved, int total);

  /// No description provided for @statistics.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get statistics;

  /// No description provided for @statisticsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Streaks, times, and your heatmap'**
  String get statisticsSubtitle;

  /// No description provided for @achievements.
  ///
  /// In en, this message translates to:
  /// **'Achievements'**
  String get achievements;

  /// No description provided for @achievementsUnlocked.
  ///
  /// In en, this message translates to:
  /// **'{count} unlocked'**
  String achievementsUnlocked(int count);

  /// No description provided for @goPremiumSubtitleHome.
  ///
  /// In en, this message translates to:
  /// **'Remove ads · unlimited hints · bonus packs'**
  String get goPremiumSubtitleHome;

  /// No description provided for @musicToggleTooltip.
  ///
  /// In en, this message translates to:
  /// **'Music on/off'**
  String get musicToggleTooltip;

  /// No description provided for @settingsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTooltip;

  /// No description provided for @paywallTitle.
  ///
  /// In en, this message translates to:
  /// **'Quotecrack Premium'**
  String get paywallTitle;

  /// No description provided for @paywallHeadline.
  ///
  /// In en, this message translates to:
  /// **'The whole library, no interruptions'**
  String get paywallHeadline;

  /// No description provided for @paywallSubhead.
  ///
  /// In en, this message translates to:
  /// **'One purchase. Yours forever. No subscription.'**
  String get paywallSubhead;

  /// No description provided for @paywallNoAdsTitle.
  ///
  /// In en, this message translates to:
  /// **'No ads, ever'**
  String get paywallNoAdsTitle;

  /// No description provided for @paywallNoAdsBody.
  ///
  /// In en, this message translates to:
  /// **'Not between levels, not on Home, not anywhere'**
  String get paywallNoAdsBody;

  /// No description provided for @paywallHintsTitle.
  ///
  /// In en, this message translates to:
  /// **'Unlimited hints'**
  String get paywallHintsTitle;

  /// No description provided for @paywallHintsBody.
  ///
  /// In en, this message translates to:
  /// **'Open a letter or a whole word whenever you like'**
  String get paywallHintsBody;

  /// No description provided for @paywallPacksTitle.
  ///
  /// In en, this message translates to:
  /// **'Two extra books'**
  String get paywallPacksTitle;

  /// No description provided for @paywallPacksBody.
  ///
  /// In en, this message translates to:
  /// **'Classics and Heart & Courage, only on this shelf'**
  String get paywallPacksBody;

  /// No description provided for @paywallSupportTitle.
  ///
  /// In en, this message translates to:
  /// **'Support the game'**
  String get paywallSupportTitle;

  /// No description provided for @paywallSupportBody.
  ///
  /// In en, this message translates to:
  /// **'One purchase helps Quotecrack keep growing'**
  String get paywallSupportBody;

  /// No description provided for @paywallActive.
  ///
  /// In en, this message translates to:
  /// **'Premium active. Enjoy!'**
  String get paywallActive;

  /// No description provided for @paywallUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Purchases are available in the Android app.'**
  String get paywallUnavailable;

  /// No description provided for @paywallLoadingPrice.
  ///
  /// In en, this message translates to:
  /// **'Loading price…'**
  String get paywallLoadingPrice;

  /// No description provided for @paywallUnlock.
  ///
  /// In en, this message translates to:
  /// **'Unlock Premium · {price}'**
  String paywallUnlock(String price);

  /// No description provided for @paywallRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore previous purchase'**
  String get paywallRestore;

  /// Headline of the celebratory overlay shown the moment a premium purchase or restore completes.
  ///
  /// In en, this message translates to:
  /// **'Premium unlocked!'**
  String get premiumUnlockedTitle;

  /// Warm one-line reassurance under the premium-unlocked headline.
  ///
  /// In en, this message translates to:
  /// **'Ads are gone for good and hints are unlimited. Thank you for supporting Quotecrack!'**
  String get premiumUnlockedBody;

  /// Button on the premium-unlocked overlay that dismisses it and returns to the game.
  ///
  /// In en, this message translates to:
  /// **'Start playing'**
  String get premiumContinue;

  /// No description provided for @purchaseFailed.
  ///
  /// In en, this message translates to:
  /// **'Purchase couldn\'t be completed. Please try again.'**
  String get purchaseFailed;

  /// No description provided for @purchaseRestoring.
  ///
  /// In en, this message translates to:
  /// **'Restoring your purchase…'**
  String get purchaseRestoring;

  /// No description provided for @completeDailyTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily solved!'**
  String get completeDailyTitle;

  /// No description provided for @completeTitle.
  ///
  /// In en, this message translates to:
  /// **'Solved!'**
  String get completeTitle;

  /// No description provided for @solveHints.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No hints} =1{1 hint} other{{count} hints}}'**
  String solveHints(int count);

  /// No description provided for @solveStreak.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day streak} other{{count} day streak}}'**
  String solveStreak(int count);

  /// No description provided for @achievementsUnlockedHeader.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Achievement unlocked} other{Achievements unlocked}}'**
  String achievementsUnlockedHeader(int count);

  /// No description provided for @shareResult.
  ///
  /// In en, this message translates to:
  /// **'Share result'**
  String get shareResult;

  /// No description provided for @nextPuzzle.
  ///
  /// In en, this message translates to:
  /// **'Next puzzle'**
  String get nextPuzzle;

  /// No description provided for @backToMenu.
  ///
  /// In en, this message translates to:
  /// **'Back to menu'**
  String get backToMenu;

  /// No description provided for @reminderNudgeTitle.
  ///
  /// In en, this message translates to:
  /// **'Protect your streak'**
  String get reminderNudgeTitle;

  /// No description provided for @reminderNudgeBody.
  ///
  /// In en, this message translates to:
  /// **'One quiet reminder a day, at a time you choose. You can turn it off whenever you like.'**
  String get reminderNudgeBody;

  /// No description provided for @reminderNudgeNo.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get reminderNudgeNo;

  /// No description provided for @packsSectionByDifficulty.
  ///
  /// In en, this message translates to:
  /// **'By difficulty'**
  String get packsSectionByDifficulty;

  /// No description provided for @packsDifficultyHint.
  ///
  /// In en, this message translates to:
  /// **'Short quotes are the hard ones: fewer letters give you less to go on.'**
  String get packsDifficultyHint;

  /// No description provided for @packsSectionThemed.
  ///
  /// In en, this message translates to:
  /// **'Collections'**
  String get packsSectionThemed;

  /// No description provided for @statsFirstRun.
  ///
  /// In en, this message translates to:
  /// **'Solve today’s puzzle and your story starts here.'**
  String get statsFirstRun;

  /// No description provided for @statPuzzlesSolved.
  ///
  /// In en, this message translates to:
  /// **'Puzzles solved'**
  String get statPuzzlesSolved;

  /// No description provided for @statCurrentStreak.
  ///
  /// In en, this message translates to:
  /// **'Current streak'**
  String get statCurrentStreak;

  /// No description provided for @statBestStreak.
  ///
  /// In en, this message translates to:
  /// **'Best streak'**
  String get statBestStreak;

  /// No description provided for @statFastestSolve.
  ///
  /// In en, this message translates to:
  /// **'Fastest solve'**
  String get statFastestSolve;

  /// No description provided for @statNoHintSolves.
  ///
  /// In en, this message translates to:
  /// **'No-hint solves'**
  String get statNoHintSolves;

  /// No description provided for @statDailiesSolved.
  ///
  /// In en, this message translates to:
  /// **'Dailies solved'**
  String get statDailiesSolved;

  /// No description provided for @statsDailyActivity.
  ///
  /// In en, this message translates to:
  /// **'Daily activity'**
  String get statsDailyActivity;

  /// No description provided for @statsHeatmapCaption.
  ///
  /// In en, this message translates to:
  /// **'Last {weeks} weeks · {start} to {end}'**
  String statsHeatmapCaption(int weeks, String start, String end);

  /// No description provided for @puzzleAlreadySolved.
  ///
  /// In en, this message translates to:
  /// **'You solved this one before.'**
  String get puzzleAlreadySolved;

  /// No description provided for @showSolution.
  ///
  /// In en, this message translates to:
  /// **'Show solution'**
  String get showSolution;

  /// No description provided for @backToPuzzle.
  ///
  /// In en, this message translates to:
  /// **'Back to my attempt'**
  String get backToPuzzle;

  /// No description provided for @actionPrev.
  ///
  /// In en, this message translates to:
  /// **'Previous letter'**
  String get actionPrev;

  /// No description provided for @actionNext.
  ///
  /// In en, this message translates to:
  /// **'Next letter'**
  String get actionNext;

  /// No description provided for @actionUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get actionUndo;

  /// No description provided for @actionRedo.
  ///
  /// In en, this message translates to:
  /// **'Redo'**
  String get actionRedo;

  /// No description provided for @dailyPuzzleTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily puzzle'**
  String get dailyPuzzleTitle;

  /// No description provided for @achievementsCountTitle.
  ///
  /// In en, this message translates to:
  /// **'Achievements ({unlocked}/{total})'**
  String achievementsCountTitle(int unlocked, int total);

  /// No description provided for @replayTutorial.
  ///
  /// In en, this message translates to:
  /// **'Replay tutorial'**
  String get replayTutorial;

  /// No description provided for @notificationDailyTitle.
  ///
  /// In en, this message translates to:
  /// **'Today’s puzzle is out'**
  String get notificationDailyTitle;

  /// No description provided for @notificationDailyBody.
  ///
  /// In en, this message translates to:
  /// **'Two quiet minutes and one good sentence.'**
  String get notificationDailyBody;

  /// No description provided for @shareSolvedIn.
  ///
  /// In en, this message translates to:
  /// **'solved in {time}'**
  String shareSolvedIn(String time);

  /// No description provided for @packTitleBeginner.
  ///
  /// In en, this message translates to:
  /// **'Beginner'**
  String get packTitleBeginner;

  /// No description provided for @packTaglineBeginner.
  ///
  /// In en, this message translates to:
  /// **'Long quotes, plenty to go on'**
  String get packTaglineBeginner;

  /// No description provided for @packTitleCasual.
  ///
  /// In en, this message translates to:
  /// **'Casual'**
  String get packTitleCasual;

  /// No description provided for @packTaglineCasual.
  ///
  /// In en, this message translates to:
  /// **'Enough to think, not to sweat'**
  String get packTaglineCasual;

  /// No description provided for @packTitleSkilled.
  ///
  /// In en, this message translates to:
  /// **'Skilled'**
  String get packTitleSkilled;

  /// No description provided for @packTaglineSkilled.
  ///
  /// In en, this message translates to:
  /// **'Fewer letters, better guesses'**
  String get packTaglineSkilled;

  /// No description provided for @packTitleExpert.
  ///
  /// In en, this message translates to:
  /// **'Expert'**
  String get packTitleExpert;

  /// No description provided for @packTaglineExpert.
  ///
  /// In en, this message translates to:
  /// **'A blank page and nothing else'**
  String get packTaglineExpert;

  /// No description provided for @packTitleShortSweet.
  ///
  /// In en, this message translates to:
  /// **'Short & Sweet'**
  String get packTitleShortSweet;

  /// No description provided for @packTaglineShortSweet.
  ///
  /// In en, this message translates to:
  /// **'One quote before the kettle boils'**
  String get packTaglineShortSweet;

  /// No description provided for @packTitleProverbs.
  ///
  /// In en, this message translates to:
  /// **'Proverbs'**
  String get packTitleProverbs;

  /// No description provided for @packTaglineProverbs.
  ///
  /// In en, this message translates to:
  /// **'Sayings handed down for generations'**
  String get packTaglineProverbs;

  /// No description provided for @packTitleWisdom.
  ///
  /// In en, this message translates to:
  /// **'Wisdom'**
  String get packTitleWisdom;

  /// No description provided for @packTaglineWisdom.
  ///
  /// In en, this message translates to:
  /// **'Thinkers who saw it coming'**
  String get packTaglineWisdom;

  /// No description provided for @packTitleLiterature.
  ///
  /// In en, this message translates to:
  /// **'Literature'**
  String get packTitleLiterature;

  /// No description provided for @packTaglineLiterature.
  ///
  /// In en, this message translates to:
  /// **'Lines worth reading twice'**
  String get packTaglineLiterature;

  /// No description provided for @packTitleWit.
  ///
  /// In en, this message translates to:
  /// **'Wit'**
  String get packTitleWit;

  /// No description provided for @packTaglineWit.
  ///
  /// In en, this message translates to:
  /// **'Sharp tongues, quick answers'**
  String get packTaglineWit;

  /// No description provided for @packTitleClassics.
  ///
  /// In en, this message translates to:
  /// **'Classics'**
  String get packTitleClassics;

  /// No description provided for @packTaglineClassics.
  ///
  /// In en, this message translates to:
  /// **'The voices everyone should meet once'**
  String get packTaglineClassics;

  /// No description provided for @packTitleInspire.
  ///
  /// In en, this message translates to:
  /// **'Heart & Courage'**
  String get packTitleInspire;

  /// No description provided for @packTaglineInspire.
  ///
  /// In en, this message translates to:
  /// **'For love, friendship and hard days'**
  String get packTaglineInspire;

  /// No description provided for @achDescFirst.
  ///
  /// In en, this message translates to:
  /// **'Solve your first cryptogram'**
  String get achDescFirst;

  /// No description provided for @achDescSolve.
  ///
  /// In en, this message translates to:
  /// **'Solve {count} puzzles'**
  String achDescSolve(int count);

  /// No description provided for @achDescStreak.
  ///
  /// In en, this message translates to:
  /// **'Reach a {count}-day daily streak'**
  String achDescStreak(int count);

  /// No description provided for @achDescNoHints.
  ///
  /// In en, this message translates to:
  /// **'Solve {count} puzzles without hints'**
  String achDescNoHints(int count);

  /// No description provided for @achDescSpeed.
  ///
  /// In en, this message translates to:
  /// **'Solve a puzzle in under {count} seconds'**
  String achDescSpeed(int count);

  /// No description provided for @achDescDaily.
  ///
  /// In en, this message translates to:
  /// **'Solve {count} daily puzzles'**
  String achDescDaily(int count);

  /// No description provided for @achTitleFirstSolve.
  ///
  /// In en, this message translates to:
  /// **'First crack'**
  String get achTitleFirstSolve;

  /// No description provided for @achTitleSolve10.
  ///
  /// In en, this message translates to:
  /// **'Apprentice Decoder'**
  String get achTitleSolve10;

  /// No description provided for @achTitleSolve25.
  ///
  /// In en, this message translates to:
  /// **'Code Breaker'**
  String get achTitleSolve25;

  /// No description provided for @achTitleSolve50.
  ///
  /// In en, this message translates to:
  /// **'Cipher Sleuth'**
  String get achTitleSolve50;

  /// No description provided for @achTitleSolve100.
  ///
  /// In en, this message translates to:
  /// **'Centurion'**
  String get achTitleSolve100;

  /// No description provided for @achTitleSolve250.
  ///
  /// In en, this message translates to:
  /// **'Master Cryptologist'**
  String get achTitleSolve250;

  /// No description provided for @achTitleSolve500.
  ///
  /// In en, this message translates to:
  /// **'Grandmaster'**
  String get achTitleSolve500;

  /// No description provided for @achTitleStreak3.
  ///
  /// In en, this message translates to:
  /// **'Warming Up'**
  String get achTitleStreak3;

  /// No description provided for @achTitleStreak7.
  ///
  /// In en, this message translates to:
  /// **'One Solid Week'**
  String get achTitleStreak7;

  /// No description provided for @achTitleStreak14.
  ///
  /// In en, this message translates to:
  /// **'Fortnight Focus'**
  String get achTitleStreak14;

  /// No description provided for @achTitleStreak30.
  ///
  /// In en, this message translates to:
  /// **'Monthly Devotion'**
  String get achTitleStreak30;

  /// No description provided for @achTitleStreak100.
  ///
  /// In en, this message translates to:
  /// **'Unbreakable'**
  String get achTitleStreak100;

  /// No description provided for @achTitleStreak365.
  ///
  /// In en, this message translates to:
  /// **'Year-Round Decoder'**
  String get achTitleStreak365;

  /// No description provided for @achTitleNoHints10.
  ///
  /// In en, this message translates to:
  /// **'Purist'**
  String get achTitleNoHints10;

  /// No description provided for @achTitleNoHints25.
  ///
  /// In en, this message translates to:
  /// **'Self-Reliant'**
  String get achTitleNoHints25;

  /// No description provided for @achTitleNoHints50.
  ///
  /// In en, this message translates to:
  /// **'Iron Will'**
  String get achTitleNoHints50;

  /// No description provided for @achTitleNoHints100.
  ///
  /// In en, this message translates to:
  /// **'Unaided Mind'**
  String get achTitleNoHints100;

  /// No description provided for @achTitleSpeed30.
  ///
  /// In en, this message translates to:
  /// **'Blink of an Eye'**
  String get achTitleSpeed30;

  /// No description provided for @achTitleSpeed60.
  ///
  /// In en, this message translates to:
  /// **'Lightning Fast'**
  String get achTitleSpeed60;

  /// No description provided for @achTitleSpeed120.
  ///
  /// In en, this message translates to:
  /// **'Quick Thinker'**
  String get achTitleSpeed120;

  /// No description provided for @achTitleDaily10.
  ///
  /// In en, this message translates to:
  /// **'Daily Ritual'**
  String get achTitleDaily10;

  /// No description provided for @achTitleDaily25.
  ///
  /// In en, this message translates to:
  /// **'Faithful Solver'**
  String get achTitleDaily25;

  /// No description provided for @achTitleDaily50.
  ///
  /// In en, this message translates to:
  /// **'Morning Coffee'**
  String get achTitleDaily50;

  /// No description provided for @achTitleDaily100.
  ///
  /// In en, this message translates to:
  /// **'Hundred Mornings'**
  String get achTitleDaily100;

  /// No description provided for @adNoVideo.
  ///
  /// In en, this message translates to:
  /// **'No video is available right now. Please try again in a moment.'**
  String get adNoVideo;

  /// Tiny badge on freshly added content (e.g. a new achievement) the player hasn't seen yet. Keep it short.
  ///
  /// In en, this message translates to:
  /// **'NEW'**
  String get badgeNew;

  /// No description provided for @updateDownloadingBody.
  ///
  /// In en, this message translates to:
  /// **'Downloading update in the background…'**
  String get updateDownloadingBody;

  /// SnackBar shown when a flexible in-app update has been downloaded and is ready to install (installing restarts the app).
  ///
  /// In en, this message translates to:
  /// **'Update downloaded. Restart Quotecrack to apply it.'**
  String get updateReadyBody;

  /// SnackBar action that installs the downloaded update and restarts the app.
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get updateRestartAction;

  /// No description provided for @levelTitle.
  ///
  /// In en, this message translates to:
  /// **'Level {level}'**
  String levelTitle(int level);

  /// No description provided for @continueToLevel.
  ///
  /// In en, this message translates to:
  /// **'Continue: level {level}'**
  String continueToLevel(int level);

  /// No description provided for @chapterLabel.
  ///
  /// In en, this message translates to:
  /// **'CHAPTER {chapter}'**
  String chapterLabel(int chapter);

  /// No description provided for @challengeLevel.
  ///
  /// In en, this message translates to:
  /// **'Challenge level'**
  String get challengeLevel;

  /// No description provided for @playLevel.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get playLevel;

  /// No description provided for @coachStart.
  ///
  /// In en, this message translates to:
  /// **'Each number stands for one letter. Fill in the missing ones.'**
  String get coachStart;

  /// No description provided for @coachStartLetters.
  ///
  /// In en, this message translates to:
  /// **'Each small letter stands for a different one. Fill in the missing ones.'**
  String get coachStartLetters;

  /// No description provided for @coachSame.
  ///
  /// In en, this message translates to:
  /// **'Nice! A right letter fills every matching gap at once.'**
  String get coachSame;

  /// No description provided for @coachWrong.
  ///
  /// In en, this message translates to:
  /// **'Not that one. Read the whole word and try another.'**
  String get coachWrong;

  /// No description provided for @coachHint.
  ///
  /// In en, this message translates to:
  /// **'Stuck? “Where?” shows an easy word for free. The bulb opens a letter.'**
  String get coachHint;

  /// No description provided for @solveFlawless.
  ///
  /// In en, this message translates to:
  /// **'No mistakes'**
  String get solveFlawless;

  /// No description provided for @startingLettersTitle.
  ///
  /// In en, this message translates to:
  /// **'Starting letters'**
  String get startingLettersTitle;

  /// No description provided for @startingLettersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Puzzles open with some letters filled in. Expert stays blank.'**
  String get startingLettersSubtitle;

  /// No description provided for @numberCluesTitle.
  ///
  /// In en, this message translates to:
  /// **'Numbers under the lines'**
  String get numberCluesTitle;

  /// No description provided for @numberCluesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Off: letters, as in newspapers'**
  String get numberCluesSubtitle;

  /// No description provided for @instantCheckTitle.
  ///
  /// In en, this message translates to:
  /// **'Check letters as you type'**
  String get instantCheckTitle;

  /// No description provided for @instantCheckSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Right letters lock, wrong ones turn red'**
  String get instantCheckSubtitle;

  /// No description provided for @styleNoticeTitle.
  ///
  /// In en, this message translates to:
  /// **'A gentler way to play'**
  String get styleNoticeTitle;

  /// No description provided for @styleNoticeBody.
  ///
  /// In en, this message translates to:
  /// **'Puzzles can now open with a few letters in place, numbers under the lines and an instant check. Your progress stays, and Settings brings the classic way back.'**
  String get styleNoticeBody;

  /// No description provided for @styleNoticeTry.
  ///
  /// In en, this message translates to:
  /// **'Try it'**
  String get styleNoticeTry;

  /// No description provided for @styleNoticeKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep classic'**
  String get styleNoticeKeep;

  /// No description provided for @shareQuote.
  ///
  /// In en, this message translates to:
  /// **'Share this quote'**
  String get shareQuote;

  /// No description provided for @journeyDone.
  ///
  /// In en, this message translates to:
  /// **'You solved every level. New ones arrive with updates.'**
  String get journeyDone;

  /// No description provided for @hintSpot.
  ///
  /// In en, this message translates to:
  /// **'Where?'**
  String get hintSpot;

  /// No description provided for @hintLetter.
  ///
  /// In en, this message translates to:
  /// **'Letter'**
  String get hintLetter;

  /// No description provided for @hintWord.
  ///
  /// In en, this message translates to:
  /// **'Word'**
  String get hintWord;

  /// No description provided for @hintMore.
  ///
  /// In en, this message translates to:
  /// **'Hints'**
  String get hintMore;

  /// No description provided for @hintSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Your hints'**
  String get hintSheetTitle;

  /// No description provided for @hintHowSpot.
  ///
  /// In en, this message translates to:
  /// **'Points to the word that is closest to finished. Always free.'**
  String get hintHowSpot;

  /// No description provided for @hintHowLetter.
  ///
  /// In en, this message translates to:
  /// **'Opens the letter you picked, everywhere it appears. Uses 1 hint.'**
  String get hintHowLetter;

  /// No description provided for @hintHowWord.
  ///
  /// In en, this message translates to:
  /// **'Opens the whole word. Uses 1 hint for each missing letter.'**
  String get hintHowWord;

  /// No description provided for @hintEarnTitle.
  ///
  /// In en, this message translates to:
  /// **'How to earn more'**
  String get hintEarnTitle;

  /// No description provided for @hintEarnSolve.
  ///
  /// In en, this message translates to:
  /// **'Finish a puzzle without using a hint'**
  String get hintEarnSolve;

  /// No description provided for @hintEarnDaily.
  ///
  /// In en, this message translates to:
  /// **'Solve the daily puzzle'**
  String get hintEarnDaily;

  /// No description provided for @hintEarnChapter.
  ///
  /// In en, this message translates to:
  /// **'Finish a chapter of 10 levels'**
  String get hintEarnChapter;

  /// No description provided for @hintWatch.
  ///
  /// In en, this message translates to:
  /// **'Watch a video for +{count}'**
  String hintWatch(int count);

  /// No description provided for @hintWatchLoading.
  ///
  /// In en, this message translates to:
  /// **'No video is ready right now'**
  String get hintWatchLoading;

  /// No description provided for @hintUnlimited.
  ///
  /// In en, this message translates to:
  /// **'Unlimited hints with Premium'**
  String get hintUnlimited;

  /// No description provided for @hintSpotOne.
  ///
  /// In en, this message translates to:
  /// **'Look here: one letter is missing.'**
  String get hintSpotOne;

  /// No description provided for @hintSpotMany.
  ///
  /// In en, this message translates to:
  /// **'Try this word: {count} letters are missing.'**
  String hintSpotMany(int count);

  /// No description provided for @hintBalanceLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 hint left} other{{count} hints left}}'**
  String hintBalanceLeft(int count);

  /// No description provided for @hintEarned.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{+1 hint} other{+{count} hints}}'**
  String hintEarned(int count);

  /// No description provided for @sectionSound.
  ///
  /// In en, this message translates to:
  /// **'Sound and touch'**
  String get sectionSound;

  /// No description provided for @termsOfUse.
  ///
  /// In en, this message translates to:
  /// **'Terms of use'**
  String get termsOfUse;

  /// No description provided for @creditsTitle.
  ///
  /// In en, this message translates to:
  /// **'Quotes, music and credits'**
  String get creditsTitle;

  /// No description provided for @creditsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Where everything comes from'**
  String get creditsSubtitle;

  /// No description provided for @creditsQuotesTitle.
  ///
  /// In en, this message translates to:
  /// **'The quotes'**
  String get creditsQuotesTitle;

  /// No description provided for @creditsQuotesBody.
  ///
  /// In en, this message translates to:
  /// **'Proverbs handed down over generations, and lines by writers whose work now belongs to everyone. They were checked one by one. Where the source is not certain, the card says “Attributed”.'**
  String get creditsQuotesBody;

  /// No description provided for @creditsMistakeBody.
  ///
  /// In en, this message translates to:
  /// **'Spotted a wrong word or a wrong name? Write to us and it will be put right in the next version.'**
  String get creditsMistakeBody;

  /// No description provided for @creditsMusicTitle.
  ///
  /// In en, this message translates to:
  /// **'The music'**
  String get creditsMusicTitle;

  /// No description provided for @creditsMusicBody.
  ///
  /// In en, this message translates to:
  /// **'Bach, Pachelbel, Schubert and the old tune “Greensleeves”, played on recordings of the Salamander Grand Piano by Alexander Holm (Creative Commons Attribution 3.0), edited and arranged for this game.'**
  String get creditsMusicBody;

  /// No description provided for @creditsFontsTitle.
  ///
  /// In en, this message translates to:
  /// **'The typefaces'**
  String get creditsFontsTitle;

  /// No description provided for @creditsFontsBody.
  ///
  /// In en, this message translates to:
  /// **'Lora and Inter, both under the SIL Open Font License.'**
  String get creditsFontsBody;

  /// No description provided for @creditsCopyrightTitle.
  ///
  /// In en, this message translates to:
  /// **'Copyright'**
  String get creditsCopyrightTitle;

  /// No description provided for @creditsCopyrightBody.
  ///
  /// In en, this message translates to:
  /// **'The game, its design and its texts: © 2026 Luminosus Studios. The quotes themselves belong to everyone.'**
  String get creditsCopyrightBody;

  /// No description provided for @writeToUs.
  ///
  /// In en, this message translates to:
  /// **'Write to us'**
  String get writeToUs;

  /// No description provided for @writeToUsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A mistake, a problem, an idea'**
  String get writeToUsSubtitle;

  /// No description provided for @rateGame.
  ///
  /// In en, this message translates to:
  /// **'Rate on Google Play'**
  String get rateGame;

  /// No description provided for @noPurchaseFound.
  ///
  /// In en, this message translates to:
  /// **'No earlier purchase was found on this Google account.'**
  String get noPurchaseFound;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'de',
    'en',
    'es',
    'fr',
    'it',
    'pt',
    'tr',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'it':
      return AppLocalizationsIt();
    case 'pt':
      return AppLocalizationsPt();
    case 'tr':
      return AppLocalizationsTr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
