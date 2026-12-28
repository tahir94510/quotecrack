// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get aboutThisQuote => 'Su questa citazione';

  @override
  String a11yLetterCellEmpty(String letter) {
    return 'Indizio $letter, vuoto';
  }

  @override
  String a11yLetterCellFilled(String letter, String guess) {
    return 'Indizio $letter, risposta $guess';
  }

  @override
  String get a11yDismiss => 'Chiudi';

  @override
  String get a11yBackspace => 'Backspace';

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get sectionAppearance => 'Aspetto';

  @override
  String get sectionLanguage => 'Lingua';

  @override
  String get sectionGameplay => 'Gioco';

  @override
  String get sectionDailyReminder => 'Promemoria giornaliero';

  @override
  String get sectionPremium => 'Premium';

  @override
  String get sectionPrivacyAbout => 'Privacy e informazioni';

  @override
  String get appLanguage => 'Lingua dell’app';

  @override
  String get languageSystem => 'Predefinita di sistema';

  @override
  String get theme => 'Tema';

  @override
  String get themeAutoSubtitle => 'Automatico (segue il dispositivo)';

  @override
  String get themeAuto => 'Auto';

  @override
  String get themeLight => 'Chiaro';

  @override
  String get themeDark => 'Scuro';

  @override
  String get themeSepia => 'Seppia';

  @override
  String get textSize => 'Dimensione del testo';

  @override
  String get colorblindTitle => 'Colori per daltonici';

  @override
  String get colorblindSubtitle =>
      'Evidenziazioni blu/arancio invece del rosso';

  @override
  String get highContrastTitle => 'Colori ad alto contrasto';

  @override
  String get highContrastSubtitle =>
      'Testo, bordi ed evidenziazioni più marcati';

  @override
  String get batterySaverTitle => 'Risparmio batteria';

  @override
  String get batterySaverSubtitle =>
      'Limita la frequenza di aggiornamento per risparmiare batteria';

  @override
  String get errorCheckingTitle => 'Controllo errori';

  @override
  String get errorCheckingSubtitle =>
      'Segna le lettere sbagliate quando la griglia è piena';

  @override
  String get showTimerTitle => 'Mostra timer';

  @override
  String get showTimerSubtitle => 'Spegnilo e nessuno conta i secondi';

  @override
  String get hapticsTitle => 'Feedback aptico';

  @override
  String get vibrationStrength => 'Intensità vibrazione';

  @override
  String get soundEffectsTitle => 'Effetti sonori';

  @override
  String get soundEffectsSubtitle => 'Note da un vero pianoforte';

  @override
  String get effectsVolume => 'Volume effetti';

  @override
  String get musicTitle => 'Musica';

  @override
  String get musicSubtitle => 'Bach, Schubert e Pachelbel, suonati piano';

  @override
  String get musicVolume => 'Volume musica';

  @override
  String get remindMeDaily => 'Ricordamelo ogni giorno';

  @override
  String reminderAt(String time) {
    return 'Alle $time';
  }

  @override
  String get neverMissStreak => 'Non perdere mai la tua serie';

  @override
  String get reminderTime => 'Ora del promemoria';

  @override
  String get premiumActive => 'Premium attivo';

  @override
  String get premiumActiveSubtitle => 'Grazie per supportare Quotecrack!';

  @override
  String get goPremium => 'Passa a Premium';

  @override
  String get goPremiumSubtitle =>
      'Niente pubblicità, aiuti illimitati, pacchetti bonus';

  @override
  String get restorePurchases => 'Ripristina acquisti';

  @override
  String get checkingPurchases => 'Controllo degli acquisti precedenti…';

  @override
  String get privacyOptions => 'Opzioni sulla privacy';

  @override
  String get privacyOptionsSubtitle =>
      'Gestisci le tue preferenze sul consenso pubblicitario';

  @override
  String get privacyPolicy => 'Informativa sulla privacy';

  @override
  String get openSourceLicenses => 'Licenze open source';

  @override
  String get version => 'Versione';

  @override
  String get startupErrorTitle => 'Quotecrack non è riuscito ad avviarsi';

  @override
  String get startupErrorBody =>
      'Chiudi completamente l\'app e riaprila. Se il problema persiste, reinstallarla lo risolverà.';

  @override
  String get homeDailyLabel => 'ENIGMA DEL GIORNO';

  @override
  String get homeDailySolved => 'Per oggi è fatta. Domani ce n’è un altro.';

  @override
  String get homeDailyMissed =>
      'Hai saltato un giorno? Toccalo, risolvilo adesso e salva la tua serie.';

  @override
  String homeDailyAwaits(String author) {
    return 'Oggi: una frase di $author';
  }

  @override
  String get pressBackAgainToExit => 'Premi di nuovo indietro per uscire';

  @override
  String get homeContinueLabel => 'CONTINUA';

  @override
  String get homeContinueSubtitle => 'Riprendi da dove avevi lasciato';

  @override
  String get continuePlaying => 'Continua';

  @override
  String get playNow => 'Gioca ora';

  @override
  String get replay => 'Rigioca';

  @override
  String get puzzlePacks => 'Pacchetti di enigmi';

  @override
  String packsSolved(int solved, int total) {
    return '$solved su $total risolti';
  }

  @override
  String get statistics => 'Statistiche';

  @override
  String get statisticsSubtitle => 'Serie, tempi e la tua mappa di attività';

  @override
  String get achievements => 'Obiettivi';

  @override
  String achievementsUnlocked(int count) {
    return '$count sbloccati';
  }

  @override
  String get goPremiumSubtitleHome =>
      'Senza pubblicità · aiuti illimitati · pacchetti bonus';

  @override
  String get musicToggleTooltip => 'Musica on/off';

  @override
  String get settingsTooltip => 'Impostazioni';

  @override
  String get paywallTitle => 'Quotecrack Premium';

  @override
  String get paywallHeadline => 'Tutta la biblioteca, senza interruzioni';

  @override
  String get paywallSubhead =>
      'Un solo acquisto. Tuo per sempre. Nessun abbonamento.';

  @override
  String get paywallNoAdsTitle => 'Mai più pubblicità';

  @override
  String get paywallNoAdsBody =>
      'Né tra i livelli, né in home, da nessuna parte';

  @override
  String get paywallHintsTitle => 'Aiuti illimitati';

  @override
  String get paywallHintsBody =>
      'Svela una lettera o una parola intera quando vuoi';

  @override
  String get paywallPacksTitle => 'Due libri in più';

  @override
  String get paywallPacksBody =>
      'Classici e Cuore e coraggio, solo su questo scaffale';

  @override
  String get paywallSupportTitle => 'Sostieni il gioco';

  @override
  String get paywallSupportBody => 'Un acquisto aiuta Quotecrack a crescere';

  @override
  String get paywallActive => 'Premium attivo. Buon divertimento!';

  @override
  String get paywallUnavailable =>
      'Gli acquisti sono disponibili nell’app Android.';

  @override
  String get paywallLoadingPrice => 'Caricamento prezzo…';

  @override
  String paywallUnlock(String price) {
    return 'Sblocca Premium · $price';
  }

  @override
  String get paywallRestore => 'Ripristina l’acquisto precedente';

  @override
  String get premiumUnlockedTitle => 'Premium sbloccato!';

  @override
  String get premiumUnlockedBody =>
      'Niente più pubblicità e aiuti illimitati. Grazie per supportare Quotecrack!';

  @override
  String get premiumContinue => 'Inizia a giocare';

  @override
  String get purchaseFailed => 'Acquisto non riuscito. Riprova.';

  @override
  String get purchaseRestoring => 'Ripristino dell’acquisto in corso…';

  @override
  String get completeDailyTitle => 'Enigma del giorno risolto!';

  @override
  String get completeTitle => 'Risolto!';

  @override
  String solveHints(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aiuti',
      one: '1 aiuto',
      zero: 'Nessun aiuto',
    );
    return '$_temp0';
  }

  @override
  String solveStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Serie di $count giorni',
      one: 'Serie di 1 giorno',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Obiettivi sbloccati',
      one: 'Obiettivo sbloccato',
    );
    return '$_temp0';
  }

  @override
  String get shareResult => 'Condividi risultato';

  @override
  String get nextPuzzle => 'Prossimo enigma';

  @override
  String get backToMenu => 'Torna al menu';

  @override
  String get reminderNudgeTitle => 'Proteggi la tua serie';

  @override
  String get reminderNudgeBody =>
      'Un solo promemoria al giorno, all’ora che scegli tu. Lo spegni quando vuoi.';

  @override
  String get reminderNudgeNo => 'Non ora';

  @override
  String get packsSectionByDifficulty => 'Per difficoltà';

  @override
  String get packsDifficultyHint =>
      'Le più difficili sono quelle brevi: meno lettere, meno appigli.';

  @override
  String get packsSectionThemed => 'Raccolte';

  @override
  String get statsFirstRun =>
      'Risolvi l’enigma di oggi e la tua storia comincia qui.';

  @override
  String get statPuzzlesSolved => 'Enigmi risolti';

  @override
  String get statCurrentStreak => 'Serie attuale';

  @override
  String get statBestStreak => 'Serie migliore';

  @override
  String get statFastestSolve => 'Risoluzione più veloce';

  @override
  String get statNoHintSolves => 'Senza aiuti';

  @override
  String get statDailiesSolved => 'Giornalieri risolti';

  @override
  String get statsDailyActivity => 'Attività giornaliera';

  @override
  String statsHeatmapCaption(int weeks, String start, String end) {
    return 'Ultime $weeks settimane · da $start a $end';
  }

  @override
  String get puzzleAlreadySolved => 'Questo l’hai già risolto.';

  @override
  String get showSolution => 'Mostra soluzione';

  @override
  String get backToPuzzle => 'Torna al mio tentativo';

  @override
  String get actionPrev => 'Lettera precedente';

  @override
  String get actionNext => 'Lettera successiva';

  @override
  String get actionUndo => 'Annulla';

  @override
  String get actionRedo => 'Ripeti';

  @override
  String get dailyPuzzleTitle => 'Enigma del giorno';

  @override
  String achievementsCountTitle(int unlocked, int total) {
    return 'Obiettivi ($unlocked/$total)';
  }

  @override
  String get replayTutorial => 'Rivedi il tutorial';

  @override
  String get notificationDailyTitle => 'L’enigma di oggi è pronto';

  @override
  String get notificationDailyBody => 'Due minuti di calma e una bella frase.';

  @override
  String shareSolvedIn(String time) {
    return 'risolto in $time';
  }

  @override
  String get packTitleBeginner => 'Principiante';

  @override
  String get packTaglineBeginner => 'Citazioni lunghe, tanti appigli';

  @override
  String get packTitleCasual => 'Rilassato';

  @override
  String get packTaglineCasual => 'Per pensare senza soffrire';

  @override
  String get packTitleSkilled => 'Esperto';

  @override
  String get packTaglineSkilled => 'Meno lettere, più intuito';

  @override
  String get packTitleExpert => 'Maestro';

  @override
  String get packTaglineExpert => 'Una pagina bianca e nient’altro';

  @override
  String get packTitleShortSweet => 'Brevi e buone';

  @override
  String get packTaglineShortSweet => 'Una citazione, il tempo di un caffè';

  @override
  String get packTitleProverbs => 'Proverbi';

  @override
  String get packTaglineProverbs => 'Detti passati di bocca in bocca';

  @override
  String get packTitleWisdom => 'Saggezza';

  @override
  String get packTaglineWisdom => 'Chi ha visto più lontano';

  @override
  String get packTitleLiterature => 'Letteratura';

  @override
  String get packTaglineLiterature => 'Righe da leggere due volte';

  @override
  String get packTitleWit => 'Arguzia';

  @override
  String get packTaglineWit => 'Lingue affilate e risposte pronte';

  @override
  String get packTitleClassics => 'Classici';

  @override
  String get packTaglineClassics => 'Le voci da conoscere almeno una volta';

  @override
  String get packTitleInspire => 'Cuore e coraggio';

  @override
  String get packTaglineInspire =>
      'Per l’amore, l’amicizia e i giorni difficili';

  @override
  String get achDescFirst => 'Risolvi il tuo primo crittogramma';

  @override
  String achDescSolve(int count) {
    return 'Risolvi $count enigmi';
  }

  @override
  String achDescStreak(int count) {
    return 'Raggiungi una serie di $count giorni';
  }

  @override
  String achDescNoHints(int count) {
    return 'Risolvi $count enigmi senza aiuti';
  }

  @override
  String achDescSpeed(int count) {
    return 'Risolvi un enigma in meno di $count secondi';
  }

  @override
  String achDescDaily(int count) {
    return 'Risolvi $count enigmi giornalieri';
  }

  @override
  String get achTitleFirstSolve => 'Il primo codice';

  @override
  String get achTitleSolve10 => 'Apprendista';

  @override
  String get achTitleSolve25 => 'Scassinatore di codici';

  @override
  String get achTitleSolve50 => 'Segugio';

  @override
  String get achTitleSolve100 => 'Centurione';

  @override
  String get achTitleSolve250 => 'Maestro';

  @override
  String get achTitleSolve500 => 'Gran maestro';

  @override
  String get achTitleStreak3 => 'Riscaldamento';

  @override
  String get achTitleStreak7 => 'Una settimana intera';

  @override
  String get achTitleStreak14 => 'Due settimane di fila';

  @override
  String get achTitleStreak30 => 'Un mese intero';

  @override
  String get achTitleStreak100 => 'Infrangibile';

  @override
  String get achTitleStreak365 => 'Un anno intero';

  @override
  String get achTitleNoHints10 => 'Purista';

  @override
  String get achTitleNoHints25 => 'Autosufficiente';

  @override
  String get achTitleNoHints50 => 'Volontà di ferro';

  @override
  String get achTitleNoHints100 => 'Cento senza aiuti';

  @override
  String get achTitleSpeed30 => 'In un batter d’Occhio';

  @override
  String get achTitleSpeed60 => 'Veloce come un fulmine';

  @override
  String get achTitleSpeed120 => 'Pensatore rapido';

  @override
  String get achTitleDaily10 => 'Rituale quotidiano';

  @override
  String get achTitleDaily25 => 'Sempre fedele';

  @override
  String get achTitleDaily50 => 'Caffè del mattino';

  @override
  String get achTitleDaily100 => 'Cento mattine';

  @override
  String get adNoVideo =>
      'Nessun video disponibile al momento. Riprova tra poco.';

  @override
  String get badgeNew => 'NUOVO';

  @override
  String get updateDownloadingBody =>
      'Download dell’aggiornamento in background…';

  @override
  String get updateReadyBody =>
      'Aggiornamento scaricato: riavvia Quotecrack per applicarlo.';

  @override
  String get updateRestartAction => 'Riavvia';

  @override
  String levelTitle(int level) {
    return 'Livello $level';
  }

  @override
  String continueToLevel(int level) {
    return 'Continua: livello $level';
  }

  @override
  String chapterLabel(int chapter) {
    return 'CAPITOLO $chapter';
  }

  @override
  String get challengeLevel => 'Livello tosto';

  @override
  String get playLevel => 'Gioca';

  @override
  String get coachStart =>
      'Ogni numero è una lettera. Completa quelle che mancano.';

  @override
  String get coachStartLetters =>
      'Ogni letterina ne nasconde un’altra. Completa quelle che mancano.';

  @override
  String get coachSame =>
      'Bene! La lettera giusta riempie tutte le sue caselle insieme.';

  @override
  String get coachWrong =>
      'Non è quella. Rileggi tutta la parola e provane un’altra.';

  @override
  String get coachHint =>
      'In difficoltà? «Dove?» ti indica gratis una parola facile, la lampadina svela una lettera.';

  @override
  String get solveFlawless => 'Senza errori';

  @override
  String get startingLettersTitle => 'Lettere iniziali';

  @override
  String get startingLettersSubtitle =>
      'Gli enigmi si aprono con qualche lettera. Maestro resta vuoto.';

  @override
  String get numberCluesTitle => 'Numeri sotto i trattini';

  @override
  String get numberCluesSubtitle => 'Se spento, lettere, come sui giornali';

  @override
  String get instantCheckTitle => 'Controlla mentre scrivi';

  @override
  String get instantCheckSubtitle =>
      'Quelle giuste si bloccano, quelle sbagliate diventano rosse';

  @override
  String get styleNoticeTitle => 'Un modo più morbido di giocare';

  @override
  String get styleNoticeBody =>
      'Ora gli enigmi possono aprirsi con qualche lettera, i numeri sotto i trattini e il controllo immediato. I progressi restano e dalle Impostazioni torni al modo classico.';

  @override
  String get styleNoticeTry => 'Prova';

  @override
  String get styleNoticeKeep => 'Resta sul classico';

  @override
  String get shareQuote => 'Condividi la citazione';

  @override
  String get journeyDone =>
      'Hai risolto tutti i livelli. Altri arriveranno con gli aggiornamenti.';

  @override
  String get hintSpot => 'Dove?';

  @override
  String get hintLetter => 'Lettera';

  @override
  String get hintWord => 'Parola';

  @override
  String get hintMore => 'Aiuti';

  @override
  String get hintSheetTitle => 'I tuoi aiuti';

  @override
  String get hintHowSpot => 'Indica la parola a cui manca meno. Sempre gratis.';

  @override
  String get hintHowLetter =>
      'Svela la lettera scelta ovunque compaia. Usa 1 aiuto.';

  @override
  String get hintHowWord =>
      'Svela tutta la parola. Usa 1 aiuto per ogni lettera mancante.';

  @override
  String get hintEarnTitle => 'Come averne altri';

  @override
  String get hintEarnSolve => 'Finisci un enigma senza aiuti';

  @override
  String get hintEarnDaily => 'Risolvi l’enigma del giorno';

  @override
  String get hintEarnChapter => 'Completa un capitolo di 10 livelli';

  @override
  String hintWatch(int count) {
    return 'Guarda un video: +$count';
  }

  @override
  String get hintWatchLoading => 'Al momento non c’è un video pronto';

  @override
  String get hintUnlimited => 'Aiuti illimitati con Premium';

  @override
  String get hintSpotOne => 'Guarda qui: manca una lettera.';

  @override
  String hintSpotMany(int count) {
    return 'Prova questa parola: mancano $count lettere.';
  }

  @override
  String hintBalanceLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aiuti rimasti',
      one: '1 aiuto rimasto',
    );
    return '$_temp0';
  }

  @override
  String hintEarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count aiuti',
      one: '+1 aiuto',
    );
    return '$_temp0';
  }

  @override
  String get sectionSound => 'Suono e tocco';

  @override
  String get termsOfUse => 'Condizioni d’uso';

  @override
  String get creditsTitle => 'Frasi, musica e crediti';

  @override
  String get creditsSubtitle => 'Da dove viene tutto';

  @override
  String get creditsQuotesTitle => 'Le frasi';

  @override
  String get creditsQuotesBody =>
      'Proverbi tramandati di generazione in generazione e parole di autori la cui opera ormai è di tutti. Sono state controllate una per una. La cartolina indica l’opera da cui viene ciascuna.';

  @override
  String get creditsMistakeBody =>
      'Una parola o un nome sbagliato? Scrivici e lo correggeremo nella prossima versione.';

  @override
  String get creditsMusicTitle => 'La musica';

  @override
  String get creditsMusicBody =>
      'Bach, Pachelbel, Schubert e l’antica melodia «Greensleeves», suonati con le registrazioni del Salamander Grand Piano di Alexander Holm (Creative Commons Attribution 3.0), montate e arrangiate per questo gioco.';

  @override
  String get creditsFontsTitle => 'I caratteri';

  @override
  String get creditsFontsBody =>
      'Lora e Inter, entrambi con licenza SIL Open Font License.';

  @override
  String get creditsCopyrightTitle => 'Diritto d’autore';

  @override
  String get creditsCopyrightBody =>
      'Il gioco, la sua grafica e i suoi testi: © 2026 Luminosus Studios. Le frasi, invece, sono di tutti.';

  @override
  String get writeToUs => 'Scrivici';

  @override
  String get writeToUsSubtitle => 'Un errore, un problema, un’idea';

  @override
  String get rateGame => 'Valuta su Google Play';

  @override
  String get noPurchaseFound =>
      'Nessun acquisto precedente trovato su questo account Google.';
}
