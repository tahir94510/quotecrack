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
    return 'Hinweis $letter, leer';
  }

  @override
  String a11yLetterCellFilled(String letter, String guess) {
    return 'Hinweis $letter, Antwort $guess';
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
  String get showTimerSubtitle =>
      'Für ein ganz entspanntes Erlebnis ausschalten';

  @override
  String get hapticsTitle => 'Haptisches Feedback';

  @override
  String get vibrationStrength => 'Vibrationsstärke';

  @override
  String get soundEffectsTitle => 'Soundeffekte';

  @override
  String get soundEffectsSubtitle => 'Sanfte Tastentöne und feine Klänge';

  @override
  String get effectsVolume => 'Effektlautstärke';

  @override
  String get musicTitle => 'Musik';

  @override
  String get musicSubtitle => 'Ruhige Hintergrundmusik beim Spielen';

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
      'Keine Werbung, unbegrenzte Hinweise, Bonus-Pakete';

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
  String get homeDailySolved => 'Gelöst! Komm morgen für ein neues wieder.';

  @override
  String homeDailyAwaits(String author) {
    return 'Ein Geheimtext von $author wartet auf dich.';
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
      'Werbefrei · unbegrenzte Hinweise · Bonus-Pakete';

  @override
  String get musicToggleTooltip => 'Musik an/aus';

  @override
  String get settingsTooltip => 'Einstellungen';

  @override
  String get paywallTitle => 'Quotecrack Premium';

  @override
  String get paywallHeadline => 'Löse ohne Grenzen';

  @override
  String get paywallSubhead => 'Einmal kaufen. Für immer deins. Kein Abo.';

  @override
  String get paywallNoAdsTitle => 'Nie wieder Werbung';

  @override
  String get paywallNoAdsBody =>
      'Alle Banner und Vollbild-Anzeigen verschwinden';

  @override
  String get paywallHintsTitle => 'Unbegrenzte Hinweise';

  @override
  String get paywallHintsBody =>
      'Deck einen Buchstaben oder ein ganzes Wort auf, wann immer du feststeckst';

  @override
  String get paywallPacksTitle => 'Exklusive Bonus-Pakete';

  @override
  String get paywallPacksBody =>
      'Ein exklusives Klassiker-Paket mit zeitlosen Stimmen, und mehr ist unterwegs';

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
      'Keine Werbung mehr und unbegrenzte Hinweise. Danke, dass du Quotecrack unterstützt!';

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
      other: '$count Hinweise',
      one: '1 Hinweis',
      zero: 'Keine Hinweise',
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
      'Ein sanfter Hinweis pro Tag, damit dir das morgige Rätsel nie entgeht. Die Uhrzeit kannst du in den Einstellungen ändern.';

  @override
  String get reminderNudgeNo => 'Jetzt nicht';

  @override
  String get packsSectionByDifficulty => 'Nach Schwierigkeit';

  @override
  String get packsDifficultyHint =>
      'Überraschend, aber wahr: Kürzere Zitate sind die schwersten. Weniger Buchstaben bedeuten weniger Anhaltspunkte.';

  @override
  String get packsSectionThemed => 'Themen';

  @override
  String get statsFirstRun =>
      'Löse das heutige Rätsel, um deine Statistik und Serie zu starten.';

  @override
  String get statPuzzlesSolved => 'Gelöste Rätsel';

  @override
  String get statCurrentStreak => 'Aktuelle Serie';

  @override
  String get statBestStreak => 'Beste Serie';

  @override
  String get statFastestSolve => 'Schnellste Lösung';

  @override
  String get statNoHintSolves => 'Ohne Hinweise';

  @override
  String get statDailiesSolved => 'Gelöste Tagesrätsel';

  @override
  String get statsDailyActivity => 'Tägliche Aktivität';

  @override
  String statsHeatmapCaption(int weeks, String start, String end) {
    return 'Letzte $weeks Wochen · $start bis $end';
  }

  @override
  String get puzzleAlreadySolved => 'Das hast du schon geknackt.';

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
  String get notificationDailyTitle => 'Dein Tagesrätsel ist bereit';

  @override
  String get notificationDailyBody =>
      'Ein neues Zitat wartet darauf, entschlüsselt zu werden. Halte deine Serie am Leben!';

  @override
  String shareSolvedIn(String time) {
    return 'gelöst in $time';
  }

  @override
  String get packTitleBeginner => 'Anfänger';

  @override
  String get packTaglineBeginner => 'Lange Zitate, sanfte Chiffren';

  @override
  String get packTitleCasual => 'Locker';

  @override
  String get packTaglineCasual => 'Eine angenehme Herausforderung';

  @override
  String get packTitleSkilled => 'Geübt';

  @override
  String get packTaglineSkilled => 'Für geübte Entschlüssler';

  @override
  String get packTitleExpert => 'Experte';

  @override
  String get packTaglineExpert => 'Kurz, scharf, gnadenlos';

  @override
  String get packTitleShortSweet => 'Kurz & Knackig';

  @override
  String get packTaglineShortSweet =>
      'Kleine Zitate für einen schnellen Erfolg';

  @override
  String get packTitleProverbs => 'Sprichwörter';

  @override
  String get packTaglineProverbs => 'Volksweisheit aus aller Welt';

  @override
  String get packTitleWisdom => 'Weisheit';

  @override
  String get packTaglineWisdom => 'Denker und Staatsmänner';

  @override
  String get packTitleLiterature => 'Literatur';

  @override
  String get packTaglineLiterature => 'Zeilen aus großen Büchern';

  @override
  String get packTitleWit => 'Witz';

  @override
  String get packTaglineWit => 'Scharfzüngig und schlagfertig';

  @override
  String get packTitleClassics => 'Klassiker';

  @override
  String get packTaglineClassics => 'Zeitlose Stimmen, handverlesen';

  @override
  String get packTitleInspire => 'Herz & Mut';

  @override
  String get packTaglineInspire =>
      'Sprichwörter über Liebe, Freundschaft und Ausdauer';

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
    return 'Löse $count Rätsel ohne Hinweise';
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
  String get achTitleFirstSolve => 'Erster Knacker';

  @override
  String get achTitleSolve10 => 'Entschlüssler-Lehrling';

  @override
  String get achTitleSolve25 => 'Codeknacker';

  @override
  String get achTitleSolve50 => 'Chiffren-Spürhund';

  @override
  String get achTitleSolve100 => 'Zenturio';

  @override
  String get achTitleSolve250 => 'Meister-Kryptologe';

  @override
  String get achTitleSolve500 => 'Großmeister';

  @override
  String get achTitleStreak3 => 'Aufwärmen';

  @override
  String get achTitleStreak7 => 'Eine ganze Woche';

  @override
  String get achTitleStreak14 => 'Zwei Wochen Fokus';

  @override
  String get achTitleStreak30 => 'Monatliche Hingabe';

  @override
  String get achTitleStreak100 => 'Unzerbrechlich';

  @override
  String get achTitleStreak365 => 'Ganzjahres-Entschlüssler';

  @override
  String get achTitleNoHints10 => 'Purist';

  @override
  String get achTitleNoHints25 => 'Eigenständig';

  @override
  String get achTitleNoHints50 => 'Eiserner Wille';

  @override
  String get achTitleNoHints100 => 'Geist ohne Hilfe';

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
  String get updateDownloadingBody =>
      'Update wird im Hintergrund heruntergeladen …';

  @override
  String get updateReadyBody =>
      'Update heruntergeladen – starte Quotecrack neu, um es anzuwenden.';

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
      'Die Zahl unter jedem Strich steht für einen Buchstaben. Tippe die fehlenden Buchstaben ein und vervollständige den Spruch.';

  @override
  String get coachStartLetters =>
      'Der kleine Buchstabe unter jedem Strich steht für einen anderen. Tippe die fehlenden Buchstaben ein und vervollständige den Spruch.';

  @override
  String get coachSame =>
      'Gut! Derselbe Hinweis ist immer derselbe Buchstabe, ein Treffer kann also mehrere Lücken füllen.';

  @override
  String get coachWrong =>
      'Der ist es nicht. Lies den Rest des Wortes und probiere einen anderen Buchstaben.';

  @override
  String get coachHint =>
      'Kommst du nicht weiter? Die Glühbirne deckt einen Buchstaben auf.';

  @override
  String get solveFlawless => 'Fehlerfrei';

  @override
  String get startingLettersTitle => 'Startbuchstaben';

  @override
  String get startingLettersSubtitle =>
      'Rätsel beginnen mit einigen Buchstaben. Experte bleibt leer.';

  @override
  String get numberCluesTitle => 'Zahlen als Hinweise';

  @override
  String get numberCluesSubtitle =>
      'Zahlen statt Buchstaben unter den Strichen zeigen';

  @override
  String get instantCheckTitle => 'Beim Tippen prüfen';

  @override
  String get instantCheckSubtitle => 'Richtige rasten ein, falsche werden rot';

  @override
  String get styleNoticeTitle => 'Entspannter spielen';

  @override
  String get styleNoticeBody =>
      'Rätsel können jetzt mit einigen Buchstaben, Zahlenhinweisen und sofortiger Prüfung beginnen. Dein Fortschritt bleibt, und in den Einstellungen kannst du zurückwechseln.';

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
}
