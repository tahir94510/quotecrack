// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get aboutThisQuote => 'Über dieses Zitat';

  @override
  String a11yLetterCellEmpty(String letter) {
    return 'Zeichen $letter, leer';
  }

  @override
  String a11yLetterCellFilled(String letter, String guess) {
    return 'Zeichen $letter, Antwort $guess';
  }

  @override
  String get a11yDismiss => 'Schließen';

  @override
  String get a11yBackspace => 'Rücktaste';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get sectionAppearance => 'Darstellung';

  @override
  String get sectionLanguage => 'Sprache';

  @override
  String get sectionGameplay => 'Spiel';

  @override
  String get sectionDailyReminder => 'Tägliche Erinnerung';

  @override
  String get sectionPremium => 'Premium';

  @override
  String get sectionPrivacyAbout => 'Datenschutz & Info';

  @override
  String get appLanguage => 'App-Sprache';

  @override
  String get languageSystem => 'Systemstandard';

  @override
  String get theme => 'Design';

  @override
  String get themeAutoSubtitle => 'Automatisch (folgt deinem Gerät)';

  @override
  String get themeAuto => 'Auto';

  @override
  String get themeLight => 'Hell';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get themeSepia => 'Sepia';

  @override
  String get textSize => 'Textgröße';

  @override
  String get colorblindTitle => 'Farbenblind-freundliche Farben';

  @override
  String get colorblindSubtitle => 'Blau/Orange statt Rot';

  @override
  String get highContrastTitle => 'Kontrastreiche Farben';

  @override
  String get highContrastSubtitle =>
      'Kräftigerer Text, Ränder und Hervorhebungen';

  @override
  String get batterySaverTitle => 'Akku-Sparmodus';

  @override
  String get batterySaverSubtitle =>
      'Begrenzt die Bildwiederholrate, um Strom zu sparen';

  @override
  String get errorCheckingTitle => 'Fehlerprüfung';

  @override
  String get errorCheckingSubtitle =>
      'Falsche Buchstaben markieren, sobald das Feld voll ist';

  @override
  String get showTimerTitle => 'Timer anzeigen';

  @override
  String get showTimerSubtitle => 'Ausgeschaltet zählt niemand mit';

  @override
  String get hapticsTitle => 'Haptisches Feedback';

  @override
  String get vibrationStrength => 'Vibrationsstärke';

  @override
  String get soundEffectsTitle => 'Soundeffekte';

  @override
  String get soundEffectsSubtitle => 'Töne von einem echten Flügel';

  @override
  String get effectsVolume => 'Effektlautstärke';

  @override
  String get musicTitle => 'Musik';

  @override
  String get musicSubtitle => 'Bach, Schubert und Pachelbel, ganz leise';

  @override
  String get musicVolume => 'Musiklautstärke';

  @override
  String get remindMeDaily => 'Täglich erinnern';

  @override
  String reminderAt(String time) {
    return 'Um $time';
  }

  @override
  String get neverMissStreak => 'Verpasse nie deine Serie';

  @override
  String get reminderTime => 'Erinnerungszeit';

  @override
  String get premiumActive => 'Premium aktiv';

  @override
  String get premiumActiveSubtitle => 'Danke, dass du Quotecrack unterstützt!';

  @override
  String get goPremium => 'Premium holen';

  @override
  String get goPremiumSubtitle =>
      'Keine Werbung, unbegrenzte Tipps, Bonus-Pakete';

  @override
  String get restorePurchases => 'Käufe wiederherstellen';

  @override
  String get checkingPurchases => 'Frühere Käufe werden geprüft…';

  @override
  String get privacyOptions => 'Datenschutzoptionen';

  @override
  String get privacyOptionsSubtitle => 'Verwalte deine Einwilligung zu Werbung';

  @override
  String get privacyPolicy => 'Datenschutzerklärung';

  @override
  String get openSourceLicenses => 'Open-Source-Lizenzen';

  @override
  String get version => 'Version';

  @override
  String get startupErrorTitle => 'Quotecrack konnte nicht starten';

  @override
  String get startupErrorBody =>
      'Bitte schließe die App vollständig und öffne sie erneut. Falls das Problem weiterhin auftritt, behebt eine Neuinstallation es.';

  @override
  String get homeDailyLabel => 'TÄGLICHES RÄTSEL';

  @override
  String get homeDailySolved =>
      'Für heute geschafft. Morgen gibt es ein neues.';

  @override
  String get homeDailyMissed =>
      'Einen Tag verpasst? Tipp ihn an, löse ihn jetzt und behalte deine Serie.';

  @override
  String homeDailyAwaits(String author) {
    return 'Heute: ein Satz von $author';
  }

  @override
  String get pressBackAgainToExit => 'Zum Beenden erneut „Zurück“ drücken';

  @override
  String get homeContinueLabel => 'FORTSETZEN';

  @override
  String get homeContinueSubtitle => 'Mach dort weiter, wo du aufgehört hast';

  @override
  String get continuePlaying => 'Fortsetzen';

  @override
  String get playNow => 'Jetzt spielen';

  @override
  String get replay => 'Nochmal spielen';

  @override
  String get puzzlePacks => 'Rätselpakete';

  @override
  String packsSolved(int solved, int total) {
    return '$solved von $total gelöst';
  }

  @override
  String get statistics => 'Statistiken';

  @override
  String get statisticsSubtitle => 'Serien, Zeiten und deine Heatmap';

  @override
  String get achievements => 'Erfolge';

  @override
  String achievementsUnlocked(int count) {
    return '$count freigeschaltet';
  }

  @override
  String get goPremiumSubtitleHome =>
      'Werbefrei · unbegrenzte Tipps · Bonus-Pakete';

  @override
  String get musicToggleTooltip => 'Musik an/aus';

  @override
  String get settingsTooltip => 'Einstellungen';

  @override
  String get paywallTitle => 'Quotecrack Premium';

  @override
  String get paywallHeadline => 'Die ganze Bibliothek, ohne Unterbrechung';

  @override
  String get paywallSubhead => 'Einmal kaufen. Für immer deins. Kein Abo.';

  @override
  String get paywallNoAdsTitle => 'Nie wieder Werbung';

  @override
  String get paywallNoAdsBody =>
      'Nicht zwischen Leveln, nicht auf der Startseite, nirgends';

  @override
  String get paywallHintsTitle => 'Unbegrenzte Tipps';

  @override
  String get paywallHintsBody =>
      'Deck jederzeit einen Buchstaben oder ein ganzes Wort auf';

  @override
  String get paywallPacksTitle => 'Zwei weitere Bücher';

  @override
  String get paywallPacksBody =>
      'Klassiker und Herz & Mut, nur in diesem Regal';

  @override
  String get paywallSupportTitle => 'Unterstütze das Spiel';

  @override
  String get paywallSupportBody => 'Ein Kauf hilft Quotecrack zu wachsen';

  @override
  String get paywallActive => 'Premium aktiv. Viel Spaß!';

  @override
  String get paywallUnavailable => 'Käufe sind in der Android-App verfügbar.';

  @override
  String get paywallLoadingPrice => 'Preis wird geladen…';

  @override
  String paywallUnlock(String price) {
    return 'Premium freischalten · $price';
  }

  @override
  String get paywallRestore => 'Früheren Kauf wiederherstellen';

  @override
  String get premiumUnlockedTitle => 'Premium freigeschaltet!';

  @override
  String get premiumUnlockedBody =>
      'Keine Werbung mehr und unbegrenzte Tipps. Danke, dass du Quotecrack unterstützt!';

  @override
  String get premiumContinue => 'Losspielen';

  @override
  String get purchaseFailed =>
      'Kauf konnte nicht abgeschlossen werden. Bitte erneut versuchen.';

  @override
  String get purchaseRestoring => 'Kauf wird wiederhergestellt…';

  @override
  String get completeDailyTitle => 'Tagesrätsel gelöst!';

  @override
  String get completeTitle => 'Gelöst!';

  @override
  String solveHints(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tipps',
      one: '1 Tipp',
      zero: 'Ohne Tipp',
    );
    return '$_temp0';
  }

  @override
  String solveStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage Serie',
      one: '1 Tag Serie',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Erfolge freigeschaltet',
      one: 'Erfolg freigeschaltet',
    );
    return '$_temp0';
  }

  @override
  String get shareResult => 'Ergebnis teilen';

  @override
  String get nextPuzzle => 'Nächstes Rätsel';

  @override
  String get backToMenu => 'Zurück zum Menü';

  @override
  String get reminderNudgeTitle => 'Schütze deine Serie';

  @override
  String get reminderNudgeBody =>
      'Eine ruhige Erinnerung am Tag, zu deiner Uhrzeit. Abschalten geht jederzeit.';

  @override
  String get reminderNudgeNo => 'Jetzt nicht';

  @override
  String get packsSectionByDifficulty => 'Nach Schwierigkeit';

  @override
  String get packsDifficultyHint =>
      'Schwer sind die kurzen: Weniger Buchstaben geben weniger Halt.';

  @override
  String get packsSectionThemed => 'Sammlungen';

  @override
  String get statsFirstRun =>
      'Löse das heutige Rätsel, dann beginnt hier deine Geschichte.';

  @override
  String get statPuzzlesSolved => 'Gelöste Rätsel';

  @override
  String get statCurrentStreak => 'Aktuelle Serie';

  @override
  String get statBestStreak => 'Beste Serie';

  @override
  String get statFastestSolve => 'Schnellste Lösung';

  @override
  String get statNoHintSolves => 'Ohne Tipp';

  @override
  String get statDailiesSolved => 'Gelöste Tagesrätsel';

  @override
  String get statsDailyActivity => 'Tägliche Aktivität';

  @override
  String statsHeatmapCaption(int weeks, String start, String end) {
    return 'Letzte $weeks Wochen · $start bis $end';
  }

  @override
  String get puzzleAlreadySolved => 'Das hast du schon gelöst.';

  @override
  String get showSolution => 'Lösung anzeigen';

  @override
  String get backToPuzzle => 'Zurück zu meinem Versuch';

  @override
  String get actionPrev => 'Vorheriger Buchstabe';

  @override
  String get actionNext => 'Nächster Buchstabe';

  @override
  String get actionUndo => 'Rückgängig';

  @override
  String get actionRedo => 'Wiederholen';

  @override
  String get dailyPuzzleTitle => 'Tägliches Rätsel';

  @override
  String achievementsCountTitle(int unlocked, int total) {
    return 'Erfolge ($unlocked/$total)';
  }

  @override
  String get replayTutorial => 'Tutorial wiederholen';

  @override
  String get notificationDailyTitle => 'Das Tagesrätsel ist da';

  @override
  String get notificationDailyBody => 'Zwei ruhige Minuten und ein guter Satz.';

  @override
  String shareSolvedIn(String time) {
    return 'gelöst in $time';
  }

  @override
  String get packTitleBeginner => 'Anfänger';

  @override
  String get packTaglineBeginner => 'Lange Zitate, viele Anhaltspunkte';

  @override
  String get packTitleCasual => 'Locker';

  @override
  String get packTaglineCasual => 'Zum Nachdenken, nicht zum Verzweifeln';

  @override
  String get packTitleSkilled => 'Geübt';

  @override
  String get packTaglineSkilled => 'Weniger Buchstaben, bessere Ideen';

  @override
  String get packTitleExpert => 'Experte';

  @override
  String get packTaglineExpert => 'Ein leeres Blatt und sonst nichts';

  @override
  String get packTitleShortSweet => 'Kurz & Knackig';

  @override
  String get packTaglineShortSweet => 'Ein Zitat, bis der Kaffee durch ist';

  @override
  String get packTitleProverbs => 'Sprichwörter';

  @override
  String get packTaglineProverbs => 'Weisheiten, die von Mund zu Mund gehen';

  @override
  String get packTitleWisdom => 'Weisheit';

  @override
  String get packTaglineWisdom => 'Menschen, die weiter dachten';

  @override
  String get packTitleLiterature => 'Literatur';

  @override
  String get packTaglineLiterature => 'Zeilen, die man zweimal liest';

  @override
  String get packTitleWit => 'Witz';

  @override
  String get packTaglineWit => 'Spitze Zungen, schnelle Antworten';

  @override
  String get packTitleClassics => 'Klassiker';

  @override
  String get packTaglineClassics => 'Stimmen, die man kennen sollte';

  @override
  String get packTitleInspire => 'Herz & Mut';

  @override
  String get packTaglineInspire => 'Für Liebe, Freundschaft und schwere Tage';

  @override
  String get achDescFirst => 'Löse dein erstes Kryptogramm';

  @override
  String achDescSolve(int count) {
    return 'Löse $count Rätsel';
  }

  @override
  String achDescStreak(int count) {
    return 'Erreiche eine Serie von $count Tagen';
  }

  @override
  String achDescNoHints(int count) {
    return 'Löse $count Rätsel ohne Tipp';
  }

  @override
  String achDescSpeed(int count) {
    return 'Löse ein Rätsel in unter $count Sekunden';
  }

  @override
  String achDescDaily(int count) {
    return 'Löse $count Tagesrätsel';
  }

  @override
  String get achTitleFirstSolve => 'Der erste Code';

  @override
  String get achTitleSolve10 => 'Lehrling';

  @override
  String get achTitleSolve25 => 'Codeknacker';

  @override
  String get achTitleSolve50 => 'Spürnase';

  @override
  String get achTitleSolve100 => 'Zenturio';

  @override
  String get achTitleSolve250 => 'Meister';

  @override
  String get achTitleSolve500 => 'Großmeister';

  @override
  String get achTitleStreak3 => 'Aufwärmen';

  @override
  String get achTitleStreak7 => 'Eine ganze Woche';

  @override
  String get achTitleStreak14 => 'Zwei Wochen am Stück';

  @override
  String get achTitleStreak30 => 'Einen Monat lang';

  @override
  String get achTitleStreak100 => 'Unzerbrechlich';

  @override
  String get achTitleStreak365 => 'Ein ganzes Jahr';

  @override
  String get achTitleNoHints10 => 'Purist';

  @override
  String get achTitleNoHints25 => 'Eigenständig';

  @override
  String get achTitleNoHints50 => 'Eiserner Wille';

  @override
  String get achTitleNoHints100 => 'Hundert aus eigener Kraft';

  @override
  String get achTitleSpeed30 => 'Im Handumdrehen';

  @override
  String get achTitleSpeed60 => 'Blitzschnell';

  @override
  String get achTitleSpeed120 => 'Schnelldenker';

  @override
  String get achTitleDaily10 => 'Tägliches Ritual';

  @override
  String get achTitleDaily25 => 'Treuer Löser';

  @override
  String get achTitleDaily50 => 'Morgenkaffee';

  @override
  String get achTitleDaily100 => 'Hundert Morgen';

  @override
  String get adNoVideo =>
      'Gerade ist kein Video verfügbar. Bitte versuche es gleich noch einmal.';

  @override
  String get badgeNew => 'NEU';

  @override
  String get updateDownloadingBody => 'Update wird im Hintergrund geladen…';

  @override
  String get updateReadyBody =>
      'Update geladen. Starte Quotecrack neu, um es zu verwenden.';

  @override
  String get updateRestartAction => 'Neu starten';

  @override
  String levelTitle(int level) {
    return 'Level $level';
  }

  @override
  String continueToLevel(int level) {
    return 'Weiter: Level $level';
  }

  @override
  String chapterLabel(int chapter) {
    return 'KAPITEL $chapter';
  }

  @override
  String get challengeLevel => 'Kniffliges Level';

  @override
  String get playLevel => 'Spielen';

  @override
  String get coachStart =>
      'Jede Zahl steht für einen Buchstaben. Ergänze die fehlenden.';

  @override
  String get coachStartLetters =>
      'Jeder kleine Buchstabe steht für einen anderen. Ergänze die fehlenden.';

  @override
  String get coachSame =>
      'Gut! Ein richtiger Buchstabe füllt alle passenden Lücken auf einmal.';

  @override
  String get coachWrong =>
      'Der passt nicht. Lies das ganze Wort und probier einen anderen.';

  @override
  String get coachHint =>
      'Hängst du fest? „Wo?“ zeigt dir gratis ein leichtes Wort, die Glühbirne deckt einen Buchstaben auf.';

  @override
  String get solveFlawless => 'Fehlerfrei';

  @override
  String get startingLettersTitle => 'Startbuchstaben';

  @override
  String get startingLettersSubtitle =>
      'Rätsel beginnen mit einigen Buchstaben. Experte bleibt leer.';

  @override
  String get numberCluesTitle => 'Zahlen unter den Strichen';

  @override
  String get numberCluesSubtitle => 'Aus: Buchstaben, wie in der Zeitung';

  @override
  String get instantCheckTitle => 'Beim Tippen prüfen';

  @override
  String get instantCheckSubtitle => 'Richtige rasten ein, falsche werden rot';

  @override
  String get styleNoticeTitle => 'Entspannter spielen';

  @override
  String get styleNoticeBody =>
      'Rätsel können jetzt mit ein paar Buchstaben, Zahlen unter den Strichen und sofortiger Prüfung starten. Dein Fortschritt bleibt, und in den Einstellungen geht es zurück zum Klassiker.';

  @override
  String get styleNoticeTry => 'Ausprobieren';

  @override
  String get styleNoticeKeep => 'Klassisch bleiben';

  @override
  String get shareQuote => 'Zitat teilen';

  @override
  String get journeyDone =>
      'Du hast alle Level gelöst. Neue kommen mit Updates.';

  @override
  String get hintSpot => 'Wo?';

  @override
  String get hintLetter => 'Buchstabe';

  @override
  String get hintWord => 'Wort';

  @override
  String get hintMore => 'Tipps';

  @override
  String get hintSheetTitle => 'Deine Tipps';

  @override
  String get hintHowSpot =>
      'Zeigt auf das Wort, dem am wenigsten fehlt. Immer kostenlos.';

  @override
  String get hintHowLetter =>
      'Deckt den gewählten Buchstaben überall auf. Kostet 1 Tipp.';

  @override
  String get hintHowWord =>
      'Deckt das ganze Wort auf. Kostet 1 Tipp pro fehlendem Buchstaben.';

  @override
  String get hintEarnTitle => 'So bekommst du mehr';

  @override
  String get hintEarnSolve => 'Löse ein Rätsel ganz ohne Tipp';

  @override
  String get hintEarnDaily => 'Löse das Tagesrätsel';

  @override
  String get hintEarnChapter => 'Schließe ein Kapitel mit 10 Leveln ab';

  @override
  String hintWatch(int count) {
    return 'Video ansehen: +$count';
  }

  @override
  String get hintWatchLoading => 'Gerade ist kein Video bereit';

  @override
  String get hintUnlimited => 'Unbegrenzte Tipps mit Premium';

  @override
  String get hintSpotOne => 'Schau hier: Ein Buchstabe fehlt.';

  @override
  String hintSpotMany(int count) {
    return 'Probier dieses Wort: $count Buchstaben fehlen.';
  }

  @override
  String hintBalanceLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Noch $count Tipps',
      one: 'Noch 1 Tipp',
    );
    return '$_temp0';
  }

  @override
  String hintEarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count Tipps',
      one: '+1 Tipp',
    );
    return '$_temp0';
  }

  @override
  String get sectionSound => 'Ton und Berührung';

  @override
  String get termsOfUse => 'Nutzungsbedingungen';

  @override
  String get creditsTitle => 'Zitate, Musik, Quellen';

  @override
  String get creditsSubtitle => 'Woher alles kommt';

  @override
  String get creditsQuotesTitle => 'Die Zitate';

  @override
  String get creditsQuotesBody =>
      'Sprichwörter, die von Generation zu Generation weitergegeben wurden, und Sätze von Autoren, deren Werk heute allen gehört. Jedes wurde einzeln geprüft. Ist die Quelle nicht sicher, steht „Zugeschrieben“ auf der Karte.';

  @override
  String get creditsMistakeBody =>
      'Ein falsches Wort oder ein falscher Name? Schreib uns, dann wird es in der nächsten Version berichtigt.';

  @override
  String get creditsMusicTitle => 'Die Musik';

  @override
  String get creditsMusicBody =>
      'Bach, Pachelbel, Schubert und die alte Melodie „Greensleeves“, gespielt mit Aufnahmen des Salamander Grand Piano von Alexander Holm (Creative Commons Attribution 3.0), für dieses Spiel bearbeitet.';

  @override
  String get creditsFontsTitle => 'Die Schriften';

  @override
  String get creditsFontsBody =>
      'Lora und Inter, beide unter der SIL Open Font License.';

  @override
  String get creditsCopyrightTitle => 'Urheberrecht';

  @override
  String get creditsCopyrightBody =>
      'Das Spiel, seine Gestaltung und seine Texte: © 2026 Luminosus Studios. Die Zitate selbst gehören allen.';

  @override
  String get writeToUs => 'Schreib uns';

  @override
  String get writeToUsSubtitle => 'Ein Fehler, ein Problem, eine Idee';

  @override
  String get rateGame => 'Bei Google Play bewerten';

  @override
  String get noPurchaseFound =>
      'Auf diesem Google-Konto wurde kein früherer Kauf gefunden.';
}
