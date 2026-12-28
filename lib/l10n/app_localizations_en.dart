// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get aboutThisQuote => 'About this quote';

  @override
  String a11yLetterCellEmpty(String letter) {
    return 'Clue $letter, empty';
  }

  @override
  String a11yLetterCellFilled(String letter, String guess) {
    return 'Clue $letter, answer $guess';
  }

  @override
  String get a11yDismiss => 'Dismiss';

  @override
  String get a11yBackspace => 'Backspace';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get sectionAppearance => 'Appearance';

  @override
  String get sectionLanguage => 'Language';

  @override
  String get sectionGameplay => 'Gameplay';

  @override
  String get sectionDailyReminder => 'Daily reminder';

  @override
  String get sectionPremium => 'Premium';

  @override
  String get sectionPrivacyAbout => 'Privacy & about';

  @override
  String get appLanguage => 'App language';

  @override
  String get languageSystem => 'System default';

  @override
  String get theme => 'Theme';

  @override
  String get themeAutoSubtitle => 'Auto (follows your device)';

  @override
  String get themeAuto => 'Auto';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeSepia => 'Sepia';

  @override
  String get textSize => 'Text size';

  @override
  String get colorblindTitle => 'Colorblind-friendly colors';

  @override
  String get colorblindSubtitle => 'Blue/orange highlights instead of red';

  @override
  String get highContrastTitle => 'High-contrast colors';

  @override
  String get highContrastSubtitle => 'Stronger text, borders and highlights';

  @override
  String get batterySaverTitle => 'Battery saver';

  @override
  String get batterySaverSubtitle =>
      'Caps the screen refresh rate to save power';

  @override
  String get errorCheckingTitle => 'Error checking';

  @override
  String get errorCheckingSubtitle =>
      'Mark wrong letters once the board is full';

  @override
  String get showTimerTitle => 'Show timer';

  @override
  String get showTimerSubtitle => 'Turn it off and nobody is counting';

  @override
  String get hapticsTitle => 'Haptic feedback';

  @override
  String get vibrationStrength => 'Vibration strength';

  @override
  String get soundEffectsTitle => 'Sound effects';

  @override
  String get soundEffectsSubtitle => 'Notes from a real piano';

  @override
  String get effectsVolume => 'Effects volume';

  @override
  String get musicTitle => 'Music';

  @override
  String get musicSubtitle => 'Bach, Schubert and Pachelbel, played softly';

  @override
  String get musicVolume => 'Music volume';

  @override
  String get remindMeDaily => 'Remind me daily';

  @override
  String reminderAt(String time) {
    return 'At $time';
  }

  @override
  String get neverMissStreak => 'Never miss your streak';

  @override
  String get reminderTime => 'Reminder time';

  @override
  String get premiumActive => 'Premium active';

  @override
  String get premiumActiveSubtitle => 'Thank you for supporting Quotecrack!';

  @override
  String get goPremium => 'Go Premium';

  @override
  String get goPremiumSubtitle => 'Remove ads, unlimited hints, bonus packs';

  @override
  String get restorePurchases => 'Restore purchases';

  @override
  String get checkingPurchases => 'Checking previous purchases…';

  @override
  String get privacyOptions => 'Privacy options';

  @override
  String get privacyOptionsSubtitle => 'Manage your ad consent choices';

  @override
  String get privacyPolicy => 'Privacy policy';

  @override
  String get openSourceLicenses => 'Open-source licenses';

  @override
  String get version => 'Version';

  @override
  String get startupErrorTitle => 'Quotecrack couldn\'t start';

  @override
  String get startupErrorBody =>
      'Please close the app fully and open it again. If this keeps happening, reinstalling will fix it.';

  @override
  String get homeDailyLabel => 'DAILY PUZZLE';

  @override
  String get homeDailySolved => 'Done for today. A new one opens tomorrow.';

  @override
  String get homeDailyMissed =>
      'Missed a day? Tap it to solve it now and keep your streak.';

  @override
  String homeDailyAwaits(String author) {
    return 'Today: a line by $author';
  }

  @override
  String get pressBackAgainToExit => 'Press back again to exit';

  @override
  String get homeContinueLabel => 'CONTINUE';

  @override
  String get homeContinueSubtitle => 'Pick up where you left off';

  @override
  String get continuePlaying => 'Continue';

  @override
  String get playNow => 'Play now';

  @override
  String get replay => 'Replay';

  @override
  String get puzzlePacks => 'Puzzle packs';

  @override
  String packsSolved(int solved, int total) {
    return '$solved of $total solved';
  }

  @override
  String get statistics => 'Statistics';

  @override
  String get statisticsSubtitle => 'Streaks, times, and your heatmap';

  @override
  String get achievements => 'Achievements';

  @override
  String achievementsUnlocked(int count) {
    return '$count unlocked';
  }

  @override
  String get goPremiumSubtitleHome =>
      'Remove ads · unlimited hints · bonus packs';

  @override
  String get musicToggleTooltip => 'Music on/off';

  @override
  String get settingsTooltip => 'Settings';

  @override
  String get paywallTitle => 'Quotecrack Premium';

  @override
  String get paywallHeadline => 'The whole library, no interruptions';

  @override
  String get paywallSubhead => 'One purchase. Yours forever. No subscription.';

  @override
  String get paywallNoAdsTitle => 'No ads, ever';

  @override
  String get paywallNoAdsBody =>
      'Not between levels, not on Home, not anywhere';

  @override
  String get paywallHintsTitle => 'Unlimited hints';

  @override
  String get paywallHintsBody =>
      'Open a letter or a whole word whenever you like';

  @override
  String get paywallPacksTitle => 'Two extra books';

  @override
  String get paywallPacksBody =>
      'Classics and Heart & Courage, only on this shelf';

  @override
  String get paywallSupportTitle => 'Support the game';

  @override
  String get paywallSupportBody => 'One purchase helps Quotecrack keep growing';

  @override
  String get paywallActive => 'Premium active. Enjoy!';

  @override
  String get paywallUnavailable =>
      'Purchases are available in the Android app.';

  @override
  String get paywallLoadingPrice => 'Loading price…';

  @override
  String paywallUnlock(String price) {
    return 'Unlock Premium · $price';
  }

  @override
  String get paywallRestore => 'Restore previous purchase';

  @override
  String get premiumUnlockedTitle => 'Premium unlocked!';

  @override
  String get premiumUnlockedBody =>
      'Ads are gone for good and hints are unlimited. Thank you for supporting Quotecrack!';

  @override
  String get premiumContinue => 'Start playing';

  @override
  String get purchaseFailed =>
      'Purchase couldn\'t be completed. Please try again.';

  @override
  String get purchaseRestoring => 'Restoring your purchase…';

  @override
  String get completeDailyTitle => 'Daily solved!';

  @override
  String get completeTitle => 'Solved!';

  @override
  String solveHints(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hints',
      one: '1 hint',
      zero: 'No hints',
    );
    return '$_temp0';
  }

  @override
  String solveStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count day streak',
      one: '1 day streak',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Achievements unlocked',
      one: 'Achievement unlocked',
    );
    return '$_temp0';
  }

  @override
  String get shareResult => 'Share result';

  @override
  String get nextPuzzle => 'Next puzzle';

  @override
  String get backToMenu => 'Back to menu';

  @override
  String get reminderNudgeTitle => 'Protect your streak';

  @override
  String get reminderNudgeBody =>
      'One quiet reminder a day, at a time you choose. You can turn it off whenever you like.';

  @override
  String get reminderNudgeNo => 'Not now';

  @override
  String get packsSectionByDifficulty => 'By difficulty';

  @override
  String get packsDifficultyHint =>
      'Short quotes are the hard ones: fewer letters give you less to go on.';

  @override
  String get packsSectionThemed => 'Collections';

  @override
  String get statsFirstRun =>
      'Solve today’s puzzle and your story starts here.';

  @override
  String get statPuzzlesSolved => 'Puzzles solved';

  @override
  String get statCurrentStreak => 'Current streak';

  @override
  String get statBestStreak => 'Best streak';

  @override
  String get statFastestSolve => 'Fastest solve';

  @override
  String get statNoHintSolves => 'No-hint solves';

  @override
  String get statDailiesSolved => 'Dailies solved';

  @override
  String get statsDailyActivity => 'Daily activity';

  @override
  String statsHeatmapCaption(int weeks, String start, String end) {
    return 'Last $weeks weeks · $start to $end';
  }

  @override
  String get puzzleAlreadySolved => 'You solved this one before.';

  @override
  String get showSolution => 'Show solution';

  @override
  String get backToPuzzle => 'Back to my attempt';

  @override
  String get actionPrev => 'Previous letter';

  @override
  String get actionNext => 'Next letter';

  @override
  String get actionUndo => 'Undo';

  @override
  String get actionRedo => 'Redo';

  @override
  String get dailyPuzzleTitle => 'Daily puzzle';

  @override
  String achievementsCountTitle(int unlocked, int total) {
    return 'Achievements ($unlocked/$total)';
  }

  @override
  String get replayTutorial => 'Replay tutorial';

  @override
  String get notificationDailyTitle => 'Today’s puzzle is out';

  @override
  String get notificationDailyBody =>
      'Two quiet minutes and one good sentence.';

  @override
  String shareSolvedIn(String time) {
    return 'solved in $time';
  }

  @override
  String get packTitleBeginner => 'Beginner';

  @override
  String get packTaglineBeginner => 'Long quotes, plenty to go on';

  @override
  String get packTitleCasual => 'Casual';

  @override
  String get packTaglineCasual => 'Enough to think, not to sweat';

  @override
  String get packTitleSkilled => 'Skilled';

  @override
  String get packTaglineSkilled => 'Fewer letters, better guesses';

  @override
  String get packTitleExpert => 'Expert';

  @override
  String get packTaglineExpert => 'A blank page and nothing else';

  @override
  String get packTitleShortSweet => 'Short & Sweet';

  @override
  String get packTaglineShortSweet => 'One quote before the kettle boils';

  @override
  String get packTitleProverbs => 'Proverbs';

  @override
  String get packTaglineProverbs => 'Sayings handed down for generations';

  @override
  String get packTitleWisdom => 'Wisdom';

  @override
  String get packTaglineWisdom => 'Thinkers who saw it coming';

  @override
  String get packTitleLiterature => 'Literature';

  @override
  String get packTaglineLiterature => 'Lines worth reading twice';

  @override
  String get packTitleWit => 'Wit';

  @override
  String get packTaglineWit => 'Sharp tongues, quick answers';

  @override
  String get packTitleClassics => 'Classics';

  @override
  String get packTaglineClassics => 'The voices everyone should meet once';

  @override
  String get packTitleInspire => 'Heart & Courage';

  @override
  String get packTaglineInspire => 'For love, friendship and hard days';

  @override
  String get achDescFirst => 'Solve your first cryptogram';

  @override
  String achDescSolve(int count) {
    return 'Solve $count puzzles';
  }

  @override
  String achDescStreak(int count) {
    return 'Reach a $count-day daily streak';
  }

  @override
  String achDescNoHints(int count) {
    return 'Solve $count puzzles without hints';
  }

  @override
  String achDescSpeed(int count) {
    return 'Solve a puzzle in under $count seconds';
  }

  @override
  String achDescDaily(int count) {
    return 'Solve $count daily puzzles';
  }

  @override
  String get achTitleFirstSolve => 'First crack';

  @override
  String get achTitleSolve10 => 'Apprentice Decoder';

  @override
  String get achTitleSolve25 => 'Code Breaker';

  @override
  String get achTitleSolve50 => 'Cipher Sleuth';

  @override
  String get achTitleSolve100 => 'Centurion';

  @override
  String get achTitleSolve250 => 'Master Cryptologist';

  @override
  String get achTitleSolve500 => 'Grandmaster';

  @override
  String get achTitleStreak3 => 'Warming Up';

  @override
  String get achTitleStreak7 => 'One Solid Week';

  @override
  String get achTitleStreak14 => 'Fortnight Focus';

  @override
  String get achTitleStreak30 => 'Monthly Devotion';

  @override
  String get achTitleStreak100 => 'Unbreakable';

  @override
  String get achTitleStreak365 => 'Year-Round Decoder';

  @override
  String get achTitleNoHints10 => 'Purist';

  @override
  String get achTitleNoHints25 => 'Self-Reliant';

  @override
  String get achTitleNoHints50 => 'Iron Will';

  @override
  String get achTitleNoHints100 => 'Unaided Mind';

  @override
  String get achTitleSpeed30 => 'Blink of an Eye';

  @override
  String get achTitleSpeed60 => 'Lightning Fast';

  @override
  String get achTitleSpeed120 => 'Quick Thinker';

  @override
  String get achTitleDaily10 => 'Daily Ritual';

  @override
  String get achTitleDaily25 => 'Faithful Solver';

  @override
  String get achTitleDaily50 => 'Morning Coffee';

  @override
  String get achTitleDaily100 => 'Hundred Mornings';

  @override
  String get adNoVideo =>
      'No video is available right now. Please try again in a moment.';

  @override
  String get badgeNew => 'NEW';

  @override
  String get updateDownloadingBody => 'Downloading update in the background…';

  @override
  String get updateReadyBody =>
      'Update downloaded. Restart Quotecrack to apply it.';

  @override
  String get updateRestartAction => 'Restart';

  @override
  String levelTitle(int level) {
    return 'Level $level';
  }

  @override
  String continueToLevel(int level) {
    return 'Continue: level $level';
  }

  @override
  String chapterLabel(int chapter) {
    return 'CHAPTER $chapter';
  }

  @override
  String get challengeLevel => 'Challenge level';

  @override
  String get playLevel => 'Play';

  @override
  String get coachStart =>
      'Each number stands for one letter. Fill in the missing ones.';

  @override
  String get coachStartLetters =>
      'Each small letter stands for a different one. Fill in the missing ones.';

  @override
  String get coachSame =>
      'Nice! A right letter fills every matching gap at once.';

  @override
  String get coachWrong => 'Not that one. Read the whole word and try another.';

  @override
  String get coachHint =>
      'Stuck? “Where?” shows an easy word for free. The bulb opens a letter.';

  @override
  String get solveFlawless => 'No mistakes';

  @override
  String get startingLettersTitle => 'Starting letters';

  @override
  String get startingLettersSubtitle =>
      'Puzzles open with some letters filled in. Expert stays blank.';

  @override
  String get numberCluesTitle => 'Numbers under the lines';

  @override
  String get numberCluesSubtitle => 'Off: letters, as in newspapers';

  @override
  String get instantCheckTitle => 'Check letters as you type';

  @override
  String get instantCheckSubtitle => 'Right letters lock, wrong ones turn red';

  @override
  String get styleNoticeTitle => 'A gentler way to play';

  @override
  String get styleNoticeBody =>
      'Puzzles can now open with a few letters in place, numbers under the lines and an instant check. Your progress stays, and Settings brings the classic way back.';

  @override
  String get styleNoticeTry => 'Try it';

  @override
  String get styleNoticeKeep => 'Keep classic';

  @override
  String get shareQuote => 'Share this quote';

  @override
  String get journeyDone =>
      'You solved every level. New ones arrive with updates.';

  @override
  String get hintSpot => 'Where?';

  @override
  String get hintLetter => 'Letter';

  @override
  String get hintWord => 'Word';

  @override
  String get hintMore => 'Hints';

  @override
  String get hintSheetTitle => 'Your hints';

  @override
  String get hintHowSpot =>
      'Points to the word that is closest to finished. Always free.';

  @override
  String get hintHowLetter =>
      'Opens the letter you picked, everywhere it appears. Uses 1 hint.';

  @override
  String get hintHowWord =>
      'Opens the whole word. Uses 1 hint for each missing letter.';

  @override
  String get hintEarnTitle => 'How to earn more';

  @override
  String get hintEarnSolve => 'Finish a puzzle without using a hint';

  @override
  String get hintEarnDaily => 'Solve the daily puzzle';

  @override
  String get hintEarnChapter => 'Finish a chapter of 10 levels';

  @override
  String hintWatch(int count) {
    return 'Watch a video for +$count';
  }

  @override
  String get hintWatchLoading => 'No video is ready right now';

  @override
  String get hintUnlimited => 'Unlimited hints with Premium';

  @override
  String get hintSpotOne => 'Look here: one letter is missing.';

  @override
  String hintSpotMany(int count) {
    return 'Try this word: $count letters are missing.';
  }

  @override
  String hintBalanceLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hints left',
      one: '1 hint left',
    );
    return '$_temp0';
  }

  @override
  String hintEarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count hints',
      one: '+1 hint',
    );
    return '$_temp0';
  }

  @override
  String get sectionSound => 'Sound and touch';

  @override
  String get termsOfUse => 'Terms of use';

  @override
  String get creditsTitle => 'Quotes, music and credits';

  @override
  String get creditsSubtitle => 'Where everything comes from';

  @override
  String get creditsQuotesTitle => 'The quotes';

  @override
  String get creditsQuotesBody =>
      'Proverbs handed down over generations, and lines by writers whose work now belongs to everyone. They were checked one by one. Where the source is not certain, the card says “Attributed”.';

  @override
  String get creditsMistakeBody =>
      'Spotted a wrong word or a wrong name? Write to us and it will be put right in the next version.';

  @override
  String get creditsMusicTitle => 'The music';

  @override
  String get creditsMusicBody =>
      'Bach, Pachelbel, Schubert and the old tune “Greensleeves”, played on recordings of the Salamander Grand Piano by Alexander Holm (Creative Commons Attribution 3.0), edited and arranged for this game.';

  @override
  String get creditsFontsTitle => 'The typefaces';

  @override
  String get creditsFontsBody =>
      'Lora and Inter, both under the SIL Open Font License.';

  @override
  String get creditsCopyrightTitle => 'Copyright';

  @override
  String get creditsCopyrightBody =>
      'The game, its design and its texts: © 2026 Luminosus Studios. The quotes themselves belong to everyone.';

  @override
  String get writeToUs => 'Write to us';

  @override
  String get writeToUsSubtitle => 'A mistake, a problem, an idea';

  @override
  String get rateGame => 'Rate on Google Play';

  @override
  String get noPurchaseFound =>
      'No earlier purchase was found on this Google account.';
}
