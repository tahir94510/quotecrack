// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get aboutThisQuote => 'À propos de cette citation';

  @override
  String a11yLetterCellEmpty(String letter) {
    return 'Indice $letter, vide';
  }

  @override
  String a11yLetterCellFilled(String letter, String guess) {
    return 'Indice $letter, réponse $guess';
  }

  @override
  String get a11yDismiss => 'Fermer';

  @override
  String get a11yBackspace => 'Retour arrière';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get sectionAppearance => 'Apparence';

  @override
  String get sectionLanguage => 'Langue';

  @override
  String get sectionGameplay => 'Jeu';

  @override
  String get sectionDailyReminder => 'Rappel quotidien';

  @override
  String get sectionPremium => 'Premium';

  @override
  String get sectionPrivacyAbout => 'Confidentialité et à propos';

  @override
  String get appLanguage => 'Langue de l’application';

  @override
  String get languageSystem => 'Par défaut du système';

  @override
  String get theme => 'Thème';

  @override
  String get themeAutoSubtitle => 'Auto (suit ton appareil)';

  @override
  String get themeAuto => 'Auto';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String get themeSepia => 'Sépia';

  @override
  String get textSize => 'Taille du texte';

  @override
  String get colorblindTitle => 'Couleurs adaptées au daltonisme';

  @override
  String get colorblindSubtitle => 'Surbrillance bleue/orange au lieu de rouge';

  @override
  String get highContrastTitle => 'Couleurs à contraste élevé';

  @override
  String get highContrastSubtitle => 'Texte, bordures et surlignages renforcés';

  @override
  String get batterySaverTitle => 'Économie de batterie';

  @override
  String get batterySaverSubtitle =>
      'Limite le taux de rafraîchissement pour économiser la batterie';

  @override
  String get errorCheckingTitle => 'Vérification des erreurs';

  @override
  String get errorCheckingSubtitle =>
      'Marquer les lettres fausses une fois la grille remplie';

  @override
  String get showTimerTitle => 'Afficher le chrono';

  @override
  String get showTimerSubtitle => 'Désactive-le et personne ne compte';

  @override
  String get hapticsTitle => 'Retour haptique';

  @override
  String get vibrationStrength => 'Intensité des vibrations';

  @override
  String get soundEffectsTitle => 'Effets sonores';

  @override
  String get soundEffectsSubtitle => 'Des notes jouées sur un vrai piano';

  @override
  String get effectsVolume => 'Volume des effets';

  @override
  String get musicTitle => 'Musique';

  @override
  String get musicSubtitle => 'Bach, Schubert et Pachelbel, tout en douceur';

  @override
  String get musicVolume => 'Volume de la musique';

  @override
  String get remindMeDaily => 'Me rappeler chaque jour';

  @override
  String reminderAt(String time) {
    return 'À $time';
  }

  @override
  String get neverMissStreak => 'Ne casse pas ta série';

  @override
  String get reminderTime => 'Heure du rappel';

  @override
  String get premiumActive => 'Premium actif';

  @override
  String get premiumActiveSubtitle => 'Merci de soutenir Quotecrack !';

  @override
  String get goPremium => 'Passer Premium';

  @override
  String get goPremiumSubtitle => 'Sans pub, indices illimités, packs bonus';

  @override
  String get restorePurchases => 'Restaurer les achats';

  @override
  String get checkingPurchases => 'Vérification des achats précédents…';

  @override
  String get privacyOptions => 'Options de confidentialité';

  @override
  String get privacyOptionsSubtitle => 'Gérer tes choix publicitaires';

  @override
  String get privacyPolicy => 'Politique de confidentialité';

  @override
  String get openSourceLicenses => 'Licences open source';

  @override
  String get version => 'Version';

  @override
  String get startupErrorTitle => 'Quotecrack n’a pas pu démarrer';

  @override
  String get startupErrorBody =>
      'Ferme complètement l’application puis rouvre-la. Si cela continue, une réinstallation règle le problème.';

  @override
  String get homeDailyLabel => 'ÉNIGME DU JOUR';

  @override
  String get homeDailySolved =>
      'C’est fait pour aujourd’hui. Rendez-vous demain.';

  @override
  String get homeDailyMissed =>
      'Un jour manqué ? Touche-le, résous-le maintenant et garde ta série.';

  @override
  String homeDailyAwaits(String author) {
    return 'Aujourd’hui : une phrase de $author';
  }

  @override
  String get pressBackAgainToExit => 'Appuie encore sur retour pour quitter';

  @override
  String get homeContinueLabel => 'CONTINUER';

  @override
  String get homeContinueSubtitle => 'Reprends là où tu t’étais arrêté';

  @override
  String get continuePlaying => 'Continuer';

  @override
  String get playNow => 'Jouer';

  @override
  String get replay => 'Rejouer';

  @override
  String get puzzlePacks => 'Packs d’énigmes';

  @override
  String packsSolved(int solved, int total) {
    return '$solved sur $total résolues';
  }

  @override
  String get statistics => 'Statistiques';

  @override
  String get statisticsSubtitle => 'Séries, temps et calendrier d’activité';

  @override
  String get achievements => 'Succès';

  @override
  String achievementsUnlocked(int count) {
    return '$count débloqués';
  }

  @override
  String get goPremiumSubtitleHome =>
      'Sans pub · indices illimités · packs bonus';

  @override
  String get musicToggleTooltip => 'Musique activée/désactivée';

  @override
  String get settingsTooltip => 'Paramètres';

  @override
  String get paywallTitle => 'Quotecrack Premium';

  @override
  String get paywallHeadline => 'Toute la bibliothèque, sans coupure';

  @override
  String get paywallSubhead => 'Un seul achat, pour toujours. Sans abonnement.';

  @override
  String get paywallNoAdsTitle => 'Plus aucune publicité';

  @override
  String get paywallNoAdsBody =>
      'Ni entre les niveaux, ni à l’accueil, nulle part';

  @override
  String get paywallHintsTitle => 'Indices illimités';

  @override
  String get paywallHintsBody =>
      'Dévoile une lettre ou un mot entier quand tu veux';

  @override
  String get paywallPacksTitle => 'Deux livres en plus';

  @override
  String get paywallPacksBody =>
      'Classiques et Cœur et courage, seulement sur cette étagère';

  @override
  String get paywallSupportTitle => 'Soutiens le jeu';

  @override
  String get paywallSupportBody => 'Un achat aide Quotecrack à grandir';

  @override
  String get paywallActive => 'Premium actif. Profites-en !';

  @override
  String get paywallUnavailable =>
      'Les achats sont disponibles dans l’app Android.';

  @override
  String get paywallLoadingPrice => 'Chargement du prix…';

  @override
  String paywallUnlock(String price) {
    return 'Débloquer Premium · $price';
  }

  @override
  String get paywallRestore => 'Restaurer l’achat précédent';

  @override
  String get premiumUnlockedTitle => 'Premium débloqué !';

  @override
  String get premiumUnlockedBody =>
      'Fini les pubs, et les indices sont illimités. Merci de soutenir Quotecrack !';

  @override
  String get premiumContinue => 'Reprendre le jeu';

  @override
  String get purchaseFailed => 'L’achat n’a pas abouti. Réessaie.';

  @override
  String get purchaseRestoring => 'Restauration de ton achat…';

  @override
  String get completeDailyTitle => 'Énigme du jour résolue !';

  @override
  String get completeTitle => 'Résolu !';

  @override
  String solveHints(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count indices',
      one: '1 indice',
      zero: 'Aucun indice',
    );
    return '$_temp0';
  }

  @override
  String solveStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Série de $count jours',
      one: 'Série de 1 jour',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Succès débloqués',
      one: 'Succès débloqué',
    );
    return '$_temp0';
  }

  @override
  String get shareResult => 'Partager le résultat';

  @override
  String get nextPuzzle => 'Énigme suivante';

  @override
  String get backToMenu => 'Retour au menu';

  @override
  String get reminderNudgeTitle => 'Protège ta série';

  @override
  String get reminderNudgeBody =>
      'Un seul rappel par jour, à l’heure que tu choisis. Tu peux l’arrêter quand tu veux.';

  @override
  String get reminderNudgeNo => 'Pas maintenant';

  @override
  String get packsSectionByDifficulty => 'Par difficulté';

  @override
  String get packsDifficultyHint =>
      'Les plus dures sont les courtes : moins de lettres, moins de repères.';

  @override
  String get packsSectionThemed => 'Collections';

  @override
  String get statsFirstRun =>
      'Résous l’énigme du jour et ton histoire commence ici.';

  @override
  String get statPuzzlesSolved => 'Énigmes résolues';

  @override
  String get statCurrentStreak => 'Série actuelle';

  @override
  String get statBestStreak => 'Meilleure série';

  @override
  String get statFastestSolve => 'Résolution la plus rapide';

  @override
  String get statNoHintSolves => 'Sans indice';

  @override
  String get statDailiesSolved => 'Énigmes du jour';

  @override
  String get statsDailyActivity => 'Activité quotidienne';

  @override
  String statsHeatmapCaption(int weeks, String start, String end) {
    return '$weeks dernières semaines · $start à $end';
  }

  @override
  String get puzzleAlreadySolved => 'Tu l’as déjà résolue.';

  @override
  String get showSolution => 'Afficher la solution';

  @override
  String get backToPuzzle => 'Revenir à ma grille';

  @override
  String get actionPrev => 'Lettre précédente';

  @override
  String get actionNext => 'Lettre suivante';

  @override
  String get actionUndo => 'Annuler';

  @override
  String get actionRedo => 'Rétablir';

  @override
  String get dailyPuzzleTitle => 'Énigme du jour';

  @override
  String achievementsCountTitle(int unlocked, int total) {
    return 'Succès ($unlocked/$total)';
  }

  @override
  String get replayTutorial => 'Revoir le tutoriel';

  @override
  String get notificationDailyTitle => 'L’énigme du jour est là';

  @override
  String get notificationDailyBody =>
      'Deux minutes au calme et une belle phrase.';

  @override
  String shareSolvedIn(String time) {
    return 'résolu en $time';
  }

  @override
  String get packTitleBeginner => 'Débutant';

  @override
  String get packTaglineBeginner => 'De longues citations, beaucoup de repères';

  @override
  String get packTitleCasual => 'Détente';

  @override
  String get packTaglineCasual => 'De quoi réfléchir sans souffrir';

  @override
  String get packTitleSkilled => 'Confirmé';

  @override
  String get packTaglineSkilled => 'Moins de lettres, plus de flair';

  @override
  String get packTitleExpert => 'Expert';

  @override
  String get packTaglineExpert => 'Une page blanche et rien d’autre';

  @override
  String get packTitleShortSweet => 'Court et bon';

  @override
  String get packTaglineShortSweet => 'Une citation le temps d’un café';

  @override
  String get packTitleProverbs => 'Proverbes';

  @override
  String get packTaglineProverbs => 'Des dictons transmis de bouche à oreille';

  @override
  String get packTitleWisdom => 'Sagesse';

  @override
  String get packTaglineWisdom => 'Ceux qui ont vu plus loin';

  @override
  String get packTitleLiterature => 'Littérature';

  @override
  String get packTaglineLiterature => 'Des phrases qu’on relit deux fois';

  @override
  String get packTitleWit => 'Esprit';

  @override
  String get packTaglineWit => 'Langues bien pendues, réponses qui fusent';

  @override
  String get packTitleClassics => 'Classiques';

  @override
  String get packTaglineClassics => 'Les voix qu’il faut avoir lues';

  @override
  String get packTitleInspire => 'Cœur et courage';

  @override
  String get packTaglineInspire =>
      'Pour l’amour, l’amitié et les jours difficiles';

  @override
  String get achDescFirst => 'Résous ton premier cryptogramme';

  @override
  String achDescSolve(int count) {
    return 'Résous $count énigmes';
  }

  @override
  String achDescStreak(int count) {
    return 'Atteins une série de $count jours';
  }

  @override
  String achDescNoHints(int count) {
    return 'Résous $count énigmes sans indice';
  }

  @override
  String achDescSpeed(int count) {
    return 'Résous une énigme en moins de $count secondes';
  }

  @override
  String achDescDaily(int count) {
    return 'Résous $count énigmes du jour';
  }

  @override
  String get achTitleFirstSolve => 'Premier code';

  @override
  String get achTitleSolve10 => 'Apprenti';

  @override
  String get achTitleSolve25 => 'Briseur de codes';

  @override
  String get achTitleSolve50 => 'Fin limier';

  @override
  String get achTitleSolve100 => 'Centurion';

  @override
  String get achTitleSolve250 => 'Maître';

  @override
  String get achTitleSolve500 => 'Grand maître';

  @override
  String get achTitleStreak3 => 'Échauffement';

  @override
  String get achTitleStreak7 => 'Une semaine pleine';

  @override
  String get achTitleStreak14 => 'Deux semaines d’affilée';

  @override
  String get achTitleStreak30 => 'Un mois entier';

  @override
  String get achTitleStreak100 => 'Incassable';

  @override
  String get achTitleStreak365 => 'Une année entière';

  @override
  String get achTitleNoHints10 => 'Puriste';

  @override
  String get achTitleNoHints25 => 'Autonome';

  @override
  String get achTitleNoHints50 => 'Volonté de fer';

  @override
  String get achTitleNoHints100 => 'Cent sans aide';

  @override
  String get achTitleSpeed30 => 'En un clin d’Œil';

  @override
  String get achTitleSpeed60 => 'Rapide comme l’Éclair';

  @override
  String get achTitleSpeed120 => 'Esprit vif';

  @override
  String get achTitleDaily10 => 'Rituel quotidien';

  @override
  String get achTitleDaily25 => 'Toujours fidèle';

  @override
  String get achTitleDaily50 => 'Café du matin';

  @override
  String get achTitleDaily100 => 'Cent matins';

  @override
  String get adNoVideo =>
      'Aucune vidéo pour le moment. Réessaie dans un instant.';

  @override
  String get badgeNew => 'NOUVEAU';

  @override
  String get updateDownloadingBody =>
      'Téléchargement de la mise à jour en arrière-plan…';

  @override
  String get updateReadyBody =>
      'Mise à jour téléchargée : redémarre Quotecrack pour l\'appliquer.';

  @override
  String get updateRestartAction => 'Redémarrer';

  @override
  String levelTitle(int level) {
    return 'Niveau $level';
  }

  @override
  String continueToLevel(int level) {
    return 'Continuer : niveau $level';
  }

  @override
  String chapterLabel(int chapter) {
    return 'CHAPITRE $chapter';
  }

  @override
  String get challengeLevel => 'Niveau corsé';

  @override
  String get playLevel => 'Jouer';

  @override
  String get coachStart =>
      'Chaque nombre cache une lettre. Trouve celles qui manquent.';

  @override
  String get coachStartLetters =>
      'Chaque petite lettre en cache une autre. Trouve celles qui manquent.';

  @override
  String get coachSame =>
      'Bien vu ! Une bonne lettre remplit toutes ses cases d’un coup.';

  @override
  String get coachWrong =>
      'Raté. Lis le mot en entier et essaie une autre lettre.';

  @override
  String get coachHint =>
      'Bloqué ? « Où ? » montre gratuitement un mot facile, l’ampoule dévoile une lettre.';

  @override
  String get solveFlawless => 'Sans faute';

  @override
  String get startingLettersTitle => 'Lettres de départ';

  @override
  String get startingLettersSubtitle =>
      'Les énigmes commencent avec quelques lettres. Expert reste vierge.';

  @override
  String get numberCluesTitle => 'Des nombres sous les traits';

  @override
  String get numberCluesSubtitle =>
      'Sinon des lettres, comme dans les journaux';

  @override
  String get instantCheckTitle => 'Vérifier en tapant';

  @override
  String get instantCheckSubtitle =>
      'Les bonnes se verrouillent, les mauvaises deviennent rouges';

  @override
  String get styleNoticeTitle => 'Jouer plus en douceur';

  @override
  String get styleNoticeBody =>
      'Les énigmes peuvent s’ouvrir avec quelques lettres, des nombres sous les traits et une vérification immédiate. Ta progression reste, et les Paramètres ramènent le mode classique.';

  @override
  String get styleNoticeTry => 'Essayer';

  @override
  String get styleNoticeKeep => 'Garder le classique';

  @override
  String get shareQuote => 'Partager cette citation';

  @override
  String get journeyDone =>
      'Tu as résolu tous les niveaux. De nouveaux arrivent avec les mises à jour.';

  @override
  String get hintSpot => 'Où ?';

  @override
  String get hintLetter => 'Lettre';

  @override
  String get hintWord => 'Mot';

  @override
  String get hintMore => 'Indices';

  @override
  String get hintSheetTitle => 'Tes indices';

  @override
  String get hintHowSpot =>
      'Montre le mot le plus proche d’être complet. Toujours gratuit.';

  @override
  String get hintHowLetter =>
      'Dévoile la lettre choisie partout où elle apparaît. Utilise 1 indice.';

  @override
  String get hintHowWord =>
      'Dévoile le mot entier. Utilise 1 indice par lettre manquante.';

  @override
  String get hintEarnTitle => 'Comment en gagner';

  @override
  String get hintEarnSolve => 'Finis une énigme sans indice';

  @override
  String get hintEarnDaily => 'Résous l’énigme du jour';

  @override
  String get hintEarnChapter => 'Termine un chapitre de 10 niveaux';

  @override
  String hintWatch(int count) {
    return 'Regarder une vidéo : +$count';
  }

  @override
  String get hintWatchLoading => 'Aucune vidéo disponible pour l’instant';

  @override
  String get hintUnlimited => 'Indices illimités avec Premium';

  @override
  String get hintSpotOne => 'Regarde ici : il manque une lettre.';

  @override
  String hintSpotMany(int count) {
    return 'Essaie ce mot : il manque $count lettres.';
  }

  @override
  String hintBalanceLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count indices restants',
      one: '1 indice restant',
    );
    return '$_temp0';
  }

  @override
  String hintEarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count indices',
      one: '+1 indice',
    );
    return '$_temp0';
  }

  @override
  String get sectionSound => 'Son et toucher';

  @override
  String get termsOfUse => 'Conditions d’utilisation';

  @override
  String get creditsTitle => 'Citations, musique et crédits';

  @override
  String get creditsSubtitle => 'D’où vient tout cela';

  @override
  String get creditsQuotesTitle => 'Les citations';

  @override
  String get creditsQuotesBody =>
      'Des proverbes transmis de génération en génération et des phrases d’auteurs dont l’œuvre appartient désormais à tous. Elles ont été vérifiées une à une. Quand la source n’est pas certaine, la carte indique « Attribué ».';

  @override
  String get creditsMistakeBody =>
      'Un mot ou un nom inexact ? Écris-nous, ce sera corrigé dans la prochaine version.';

  @override
  String get creditsMusicTitle => 'La musique';

  @override
  String get creditsMusicBody =>
      'Bach, Pachelbel, Schubert et l’ancien air « Greensleeves », joués avec les enregistrements du Salamander Grand Piano d’Alexander Holm (Creative Commons Attribution 3.0), montés et arrangés pour ce jeu.';

  @override
  String get creditsFontsTitle => 'Les caractères';

  @override
  String get creditsFontsBody =>
      'Lora et Inter, sous licence SIL Open Font License.';

  @override
  String get creditsCopyrightTitle => 'Droits d’auteur';

  @override
  String get creditsCopyrightBody =>
      'Le jeu, son design et ses textes : © 2026 Luminosus Studios. Les citations, elles, appartiennent à tous.';

  @override
  String get writeToUs => 'Écris-nous';

  @override
  String get writeToUsSubtitle => 'Une erreur, un souci, une idée';

  @override
  String get rateGame => 'Noter sur Google Play';

  @override
  String get noPurchaseFound =>
      'Aucun achat précédent trouvé sur ce compte Google.';
}
