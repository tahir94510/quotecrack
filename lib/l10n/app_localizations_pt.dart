// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get aboutThisQuote => 'Sobre esta citação';

  @override
  String a11yLetterCellEmpty(String letter) {
    return 'Pista $letter, vazia';
  }

  @override
  String a11yLetterCellFilled(String letter, String guess) {
    return 'Pista $letter, resposta $guess';
  }

  @override
  String get a11yDismiss => 'Fechar';

  @override
  String get a11yBackspace => 'Backspace';

  @override
  String get settingsTitle => 'Configurações';

  @override
  String get sectionAppearance => 'Aparência';

  @override
  String get sectionLanguage => 'Idioma';

  @override
  String get sectionGameplay => 'Jogo';

  @override
  String get sectionDailyReminder => 'Lembrete diário';

  @override
  String get sectionPremium => 'Premium';

  @override
  String get sectionPrivacyAbout => 'Privacidade e sobre';

  @override
  String get appLanguage => 'Idioma do app';

  @override
  String get languageSystem => 'Padrão do sistema';

  @override
  String get theme => 'Tema';

  @override
  String get themeAutoSubtitle => 'Automático (segue seu aparelho)';

  @override
  String get themeAuto => 'Automático';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Escuro';

  @override
  String get themeSepia => 'Sépia';

  @override
  String get textSize => 'Tamanho do texto';

  @override
  String get colorblindTitle => 'Cores para daltônicos';

  @override
  String get colorblindSubtitle => 'Destaques azul/laranja em vez de vermelho';

  @override
  String get highContrastTitle => 'Cores de alto contraste';

  @override
  String get highContrastSubtitle => 'Texto, bordas e destaques mais fortes';

  @override
  String get batterySaverTitle => 'Economia de bateria';

  @override
  String get batterySaverSubtitle =>
      'Limita a taxa de atualização para poupar bateria';

  @override
  String get errorCheckingTitle => 'Verificação de erros';

  @override
  String get errorCheckingSubtitle =>
      'Marcar letras erradas quando o tabuleiro estiver cheio';

  @override
  String get showTimerTitle => 'Mostrar cronômetro';

  @override
  String get showTimerSubtitle => 'Desligue e ninguém conta o tempo';

  @override
  String get hapticsTitle => 'Resposta tátil';

  @override
  String get vibrationStrength => 'Intensidade da vibração';

  @override
  String get soundEffectsTitle => 'Efeitos sonoros';

  @override
  String get soundEffectsSubtitle => 'Notas de um piano de verdade';

  @override
  String get effectsVolume => 'Volume dos efeitos';

  @override
  String get musicTitle => 'Música';

  @override
  String get musicSubtitle => 'Bach, Schubert e Pachelbel, bem baixinho';

  @override
  String get musicVolume => 'Volume da música';

  @override
  String get remindMeDaily => 'Lembrar todos os dias';

  @override
  String reminderAt(String time) {
    return 'Às $time';
  }

  @override
  String get neverMissStreak => 'Nunca perca sua sequência';

  @override
  String get reminderTime => 'Horário do lembrete';

  @override
  String get premiumActive => 'Premium ativo';

  @override
  String get premiumActiveSubtitle => 'Obrigado por apoiar o Quotecrack!';

  @override
  String get goPremium => 'Seja Premium';

  @override
  String get goPremiumSubtitle =>
      'Sem anúncios, dicas ilimitadas, pacotes bônus';

  @override
  String get restorePurchases => 'Restaurar compras';

  @override
  String get checkingPurchases => 'Verificando compras anteriores…';

  @override
  String get privacyOptions => 'Opções de privacidade';

  @override
  String get privacyOptionsSubtitle =>
      'Gerencie suas escolhas de consentimento de anúncios';

  @override
  String get privacyPolicy => 'Política de privacidade';

  @override
  String get openSourceLicenses => 'Licenças de código aberto';

  @override
  String get version => 'Versão';

  @override
  String get startupErrorTitle => 'O Quotecrack não conseguiu iniciar';

  @override
  String get startupErrorBody =>
      'Feche o aplicativo completamente e abra-o novamente. Se o problema continuar, reinstalar irá resolvê-lo.';

  @override
  String get homeDailyLabel => 'ENIGMA DO DIA';

  @override
  String get homeDailySolved => 'Por hoje é só. Amanhã tem outro.';

  @override
  String get homeDailyMissed =>
      'Pulou um dia? Toque nele, resolva agora e mantenha sua sequência.';

  @override
  String homeDailyAwaits(String author) {
    return 'Hoje: uma frase de $author';
  }

  @override
  String get pressBackAgainToExit => 'Pressione voltar novamente para sair';

  @override
  String get homeContinueLabel => 'CONTINUAR';

  @override
  String get homeContinueSubtitle => 'Continue de onde parou';

  @override
  String get continuePlaying => 'Continuar';

  @override
  String get playNow => 'Jogar agora';

  @override
  String get replay => 'Jogar de novo';

  @override
  String get puzzlePacks => 'Pacotes de enigmas';

  @override
  String packsSolved(int solved, int total) {
    return '$solved de $total resolvidos';
  }

  @override
  String get statistics => 'Estatísticas';

  @override
  String get statisticsSubtitle => 'Sequências, tempos e seu mapa de atividade';

  @override
  String get achievements => 'Conquistas';

  @override
  String achievementsUnlocked(int count) {
    return '$count desbloqueadas';
  }

  @override
  String get goPremiumSubtitleHome =>
      'Sem anúncios · dicas ilimitadas · pacotes bônus';

  @override
  String get musicToggleTooltip => 'Música lig/desl';

  @override
  String get settingsTooltip => 'Configurações';

  @override
  String get paywallTitle => 'Quotecrack Premium';

  @override
  String get paywallHeadline => 'A biblioteca inteira, sem interrupções';

  @override
  String get paywallSubhead =>
      'Uma única compra. Sua para sempre. Sem assinatura.';

  @override
  String get paywallNoAdsTitle => 'Sem anúncios, nunca';

  @override
  String get paywallNoAdsBody =>
      'Nem entre os níveis, nem no início, em lugar nenhum';

  @override
  String get paywallHintsTitle => 'Dicas ilimitadas';

  @override
  String get paywallHintsBody =>
      'Revele uma letra ou uma palavra inteira quando quiser';

  @override
  String get paywallPacksTitle => 'Mais dois livros';

  @override
  String get paywallPacksBody =>
      'Clássicos e Coração e coragem, só nesta estante';

  @override
  String get paywallSupportTitle => 'Apoie o jogo';

  @override
  String get paywallSupportBody =>
      'Uma compra ajuda o Quotecrack a continuar crescendo';

  @override
  String get paywallActive => 'Premium ativo. Aproveite!';

  @override
  String get paywallUnavailable =>
      'As compras estão disponíveis no app Android.';

  @override
  String get paywallLoadingPrice => 'Carregando preço…';

  @override
  String paywallUnlock(String price) {
    return 'Desbloquear Premium · $price';
  }

  @override
  String get paywallRestore => 'Restaurar compra anterior';

  @override
  String get premiumUnlockedTitle => 'Premium desbloqueado!';

  @override
  String get premiumUnlockedBody =>
      'Os anúncios acabaram e as dicas são ilimitadas. Obrigado por apoiar o Quotecrack!';

  @override
  String get premiumContinue => 'Começar a jogar';

  @override
  String get purchaseFailed =>
      'Não foi possível concluir a compra. Tente novamente.';

  @override
  String get purchaseRestoring => 'Restaurando a sua compra…';

  @override
  String get completeDailyTitle => 'Enigma do dia resolvido!';

  @override
  String get completeTitle => 'Resolvido!';

  @override
  String solveHints(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dicas',
      one: '1 dica',
      zero: 'Sem dicas',
    );
    return '$_temp0';
  }

  @override
  String solveStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sequência de $count dias',
      one: 'Sequência de 1 dia',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Conquistas desbloqueadas',
      one: 'Conquista desbloqueada',
    );
    return '$_temp0';
  }

  @override
  String get shareResult => 'Compartilhar resultado';

  @override
  String get nextPuzzle => 'Próximo enigma';

  @override
  String get backToMenu => 'Voltar ao menu';

  @override
  String get reminderNudgeTitle => 'Proteja sua sequência';

  @override
  String get reminderNudgeBody =>
      'Um único lembrete por dia, no horário que você escolher. Dá para desligar quando quiser.';

  @override
  String get reminderNudgeNo => 'Agora não';

  @override
  String get packsSectionByDifficulty => 'Por dificuldade';

  @override
  String get packsDifficultyHint =>
      'As difíceis são as curtas: menos letras, menos pistas.';

  @override
  String get packsSectionThemed => 'Coleções';

  @override
  String get statsFirstRun =>
      'Resolva o enigma de hoje e sua história começa aqui.';

  @override
  String get statPuzzlesSolved => 'Enigmas resolvidos';

  @override
  String get statCurrentStreak => 'Sequência atual';

  @override
  String get statBestStreak => 'Melhor sequência';

  @override
  String get statFastestSolve => 'Resolução mais rápida';

  @override
  String get statNoHintSolves => 'Sem dicas';

  @override
  String get statDailiesSolved => 'Diários resolvidos';

  @override
  String get statsDailyActivity => 'Atividade diária';

  @override
  String statsHeatmapCaption(int weeks, String start, String end) {
    return 'Últimas $weeks semanas · $start a $end';
  }

  @override
  String get puzzleAlreadySolved => 'Este você já resolveu.';

  @override
  String get showSolution => 'Mostrar solução';

  @override
  String get backToPuzzle => 'Voltar à minha tentativa';

  @override
  String get actionPrev => 'Letra anterior';

  @override
  String get actionNext => 'Próxima letra';

  @override
  String get actionUndo => 'Desfazer';

  @override
  String get actionRedo => 'Refazer';

  @override
  String get dailyPuzzleTitle => 'Enigma do dia';

  @override
  String achievementsCountTitle(int unlocked, int total) {
    return 'Conquistas ($unlocked/$total)';
  }

  @override
  String get replayTutorial => 'Repetir tutorial';

  @override
  String get notificationDailyTitle => 'O enigma de hoje chegou';

  @override
  String get notificationDailyBody => 'Dois minutos de calma e uma boa frase.';

  @override
  String shareSolvedIn(String time) {
    return 'resolvido em $time';
  }

  @override
  String get packTitleBeginner => 'Iniciante';

  @override
  String get packTaglineBeginner => 'Frases longas, muitas pistas';

  @override
  String get packTitleCasual => 'Tranquilo';

  @override
  String get packTaglineCasual => 'Para pensar sem sofrer';

  @override
  String get packTitleSkilled => 'Habilidoso';

  @override
  String get packTaglineSkilled => 'Menos letras, mais intuição';

  @override
  String get packTitleExpert => 'Especialista';

  @override
  String get packTaglineExpert => 'Uma página em branco e mais nada';

  @override
  String get packTitleShortSweet => 'Curtas e boas';

  @override
  String get packTaglineShortSweet => 'Uma frase enquanto o café passa';

  @override
  String get packTitleProverbs => 'Provérbios';

  @override
  String get packTaglineProverbs => 'Ditados que passam de boca em boca';

  @override
  String get packTitleWisdom => 'Sabedoria';

  @override
  String get packTaglineWisdom => 'Quem enxergou mais longe';

  @override
  String get packTitleLiterature => 'Literatura';

  @override
  String get packTaglineLiterature => 'Linhas que merecem uma segunda leitura';

  @override
  String get packTitleWit => 'Humor';

  @override
  String get packTaglineWit => 'Línguas afiadas e respostas na ponta da língua';

  @override
  String get packTitleClassics => 'Clássicos';

  @override
  String get packTaglineClassics => 'As vozes que todos deveriam conhecer';

  @override
  String get packTitleInspire => 'Coração e coragem';

  @override
  String get packTaglineInspire => 'Para o amor, a amizade e os dias difíceis';

  @override
  String get achDescFirst => 'Resolva seu primeiro criptograma';

  @override
  String achDescSolve(int count) {
    return 'Resolva $count enigmas';
  }

  @override
  String achDescStreak(int count) {
    return 'Alcance uma sequência de $count dias';
  }

  @override
  String achDescNoHints(int count) {
    return 'Resolva $count enigmas sem dicas';
  }

  @override
  String achDescSpeed(int count) {
    return 'Resolva um enigma em menos de $count segundos';
  }

  @override
  String achDescDaily(int count) {
    return 'Resolva $count enigmas do dia';
  }

  @override
  String get achTitleFirstSolve => 'O primeiro código';

  @override
  String get achTitleSolve10 => 'Aprendiz';

  @override
  String get achTitleSolve25 => 'Quebrador de códigos';

  @override
  String get achTitleSolve50 => 'Farejador';

  @override
  String get achTitleSolve100 => 'Centurião';

  @override
  String get achTitleSolve250 => 'Mestre';

  @override
  String get achTitleSolve500 => 'Grão-Mestre';

  @override
  String get achTitleStreak3 => 'Aquecendo';

  @override
  String get achTitleStreak7 => 'Uma semana inteira';

  @override
  String get achTitleStreak14 => 'Duas semanas seguidas';

  @override
  String get achTitleStreak30 => 'Um mês inteiro';

  @override
  String get achTitleStreak100 => 'Inquebrável';

  @override
  String get achTitleStreak365 => 'Um ano inteiro';

  @override
  String get achTitleNoHints10 => 'Purista';

  @override
  String get achTitleNoHints25 => 'Autossuficiente';

  @override
  String get achTitleNoHints50 => 'Vontade de ferro';

  @override
  String get achTitleNoHints100 => 'Cem sem ajuda';

  @override
  String get achTitleSpeed30 => 'Num piscar de olhos';

  @override
  String get achTitleSpeed60 => 'Rápido como um raio';

  @override
  String get achTitleSpeed120 => 'Pensador ágil';

  @override
  String get achTitleDaily10 => 'Ritual diário';

  @override
  String get achTitleDaily25 => 'Sempre fiel';

  @override
  String get achTitleDaily50 => 'Café da manhã';

  @override
  String get achTitleDaily100 => 'Cem manhãs';

  @override
  String get adNoVideo =>
      'Nenhum vídeo disponível agora. Tente novamente em instantes.';

  @override
  String get badgeNew => 'NOVO';

  @override
  String get updateDownloadingBody =>
      'Baixando a atualização em segundo plano…';

  @override
  String get updateReadyBody =>
      'Atualização baixada. Reinicie o Quotecrack para aplicar.';

  @override
  String get updateRestartAction => 'Reiniciar';

  @override
  String levelTitle(int level) {
    return 'Nível $level';
  }

  @override
  String continueToLevel(int level) {
    return 'Continuar: nível $level';
  }

  @override
  String chapterLabel(int chapter) {
    return 'CAPÍTULO $chapter';
  }

  @override
  String get challengeLevel => 'Nível difícil';

  @override
  String get playLevel => 'Jogar';

  @override
  String get coachStart => 'Cada número é uma letra. Complete as que faltam.';

  @override
  String get coachStartLetters =>
      'Cada letra pequena esconde outra. Complete as que faltam.';

  @override
  String get coachSame =>
      'Boa! A letra certa preenche todas as lacunas dela de uma vez.';

  @override
  String get coachWrong => 'Não é essa. Leia a palavra inteira e tente outra.';

  @override
  String get coachHint =>
      'Travou? “Onde?” mostra de graça uma palavra fácil, a lâmpada revela uma letra.';

  @override
  String get solveFlawless => 'Sem erros';

  @override
  String get startingLettersTitle => 'Letras iniciais';

  @override
  String get startingLettersSubtitle =>
      'Os enigmas começam com algumas letras. Especialista continua vazio.';

  @override
  String get numberCluesTitle => 'Números sob os traços';

  @override
  String get numberCluesSubtitle => 'Desligado: letras, como nos jornais';

  @override
  String get instantCheckTitle => 'Verificar ao digitar';

  @override
  String get instantCheckSubtitle =>
      'As certas travam, as erradas ficam vermelhas';

  @override
  String get styleNoticeTitle => 'Um jeito mais leve de jogar';

  @override
  String get styleNoticeBody =>
      'Os enigmas agora podem abrir com algumas letras, números sob os traços e verificação na hora. Seu progresso continua, e nas Configurações você volta ao modo clássico.';

  @override
  String get styleNoticeTry => 'Experimentar';

  @override
  String get styleNoticeKeep => 'Manter clássico';

  @override
  String get shareQuote => 'Compartilhar a citação';

  @override
  String get journeyDone =>
      'Você resolveu todos os níveis. Novos chegam com as atualizações.';

  @override
  String get hintSpot => 'Onde?';

  @override
  String get hintLetter => 'Letra';

  @override
  String get hintWord => 'Palavra';

  @override
  String get hintMore => 'Dicas';

  @override
  String get hintSheetTitle => 'Suas dicas';

  @override
  String get hintHowSpot =>
      'Mostra a palavra mais perto de ficar completa. Sempre grátis.';

  @override
  String get hintHowLetter =>
      'Revela a letra escolhida em todos os lugares. Usa 1 dica.';

  @override
  String get hintHowWord =>
      'Revela a palavra inteira. Usa 1 dica por letra que falta.';

  @override
  String get hintEarnTitle => 'Como ganhar mais';

  @override
  String get hintEarnSolve => 'Termine um enigma sem usar dicas';

  @override
  String get hintEarnDaily => 'Resolva o enigma do dia';

  @override
  String get hintEarnChapter => 'Termine um capítulo de 10 níveis';

  @override
  String hintWatch(int count) {
    return 'Assista a um vídeo: +$count';
  }

  @override
  String get hintWatchLoading => 'Nenhum vídeo disponível agora';

  @override
  String get hintUnlimited => 'Dicas ilimitadas com o Premium';

  @override
  String get hintSpotOne => 'Olhe aqui: falta uma letra.';

  @override
  String hintSpotMany(int count) {
    return 'Tente esta palavra: faltam $count letras.';
  }

  @override
  String hintBalanceLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Restam $count dicas',
      one: 'Resta 1 dica',
    );
    return '$_temp0';
  }

  @override
  String hintEarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count dicas',
      one: '+1 dica',
    );
    return '$_temp0';
  }

  @override
  String get sectionSound => 'Som e toque';

  @override
  String get termsOfUse => 'Termos de uso';

  @override
  String get creditsTitle => 'Frases, música e créditos';

  @override
  String get creditsSubtitle => 'De onde vem tudo';

  @override
  String get creditsQuotesTitle => 'As frases';

  @override
  String get creditsQuotesBody =>
      'Provérbios passados de geração em geração e linhas de autores cuja obra hoje é de todos. Foram conferidas uma a uma. O cartão mostra a obra de onde cada uma vem.';

  @override
  String get creditsMistakeBody =>
      'Viu uma palavra ou um nome errado? Escreva para nós e será corrigido na próxima versão.';

  @override
  String get creditsMusicTitle => 'A música';

  @override
  String get creditsMusicBody =>
      'Bach, Pachelbel, Schubert e a antiga melodia “Greensleeves”, tocados com as gravações do Salamander Grand Piano de Alexander Holm (Creative Commons Attribution 3.0), editadas e arranjadas para este jogo.';

  @override
  String get creditsFontsTitle => 'As letras';

  @override
  String get creditsFontsBody =>
      'Lora e Inter, ambas sob a SIL Open Font License.';

  @override
  String get creditsCopyrightTitle => 'Direitos autorais';

  @override
  String get creditsCopyrightBody =>
      'O jogo, seu design e seus textos: © 2026 Luminosus Studios. As frases são de todos.';

  @override
  String get writeToUs => 'Escreva para nós';

  @override
  String get writeToUsSubtitle => 'Um erro, um problema, uma ideia';

  @override
  String get rateGame => 'Avaliar no Google Play';

  @override
  String get noPurchaseFound =>
      'Nenhuma compra anterior foi encontrada nesta conta do Google.';
}
