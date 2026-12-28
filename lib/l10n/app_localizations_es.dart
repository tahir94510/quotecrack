// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get aboutThisQuote => 'Sobre esta cita';

  @override
  String a11yLetterCellEmpty(String letter) {
    return 'Pista $letter, vacía';
  }

  @override
  String a11yLetterCellFilled(String letter, String guess) {
    return 'Pista $letter, respuesta $guess';
  }

  @override
  String get a11yDismiss => 'Cerrar';

  @override
  String get a11yBackspace => 'Retroceso';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get sectionAppearance => 'Apariencia';

  @override
  String get sectionLanguage => 'Idioma';

  @override
  String get sectionGameplay => 'Juego';

  @override
  String get sectionDailyReminder => 'Recordatorio diario';

  @override
  String get sectionPremium => 'Premium';

  @override
  String get sectionPrivacyAbout => 'Privacidad e información';

  @override
  String get appLanguage => 'Idioma de la aplicación';

  @override
  String get languageSystem => 'Predeterminado del sistema';

  @override
  String get theme => 'Tema';

  @override
  String get themeAutoSubtitle => 'Automático (sigue tu dispositivo)';

  @override
  String get themeAuto => 'Automático';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get themeSepia => 'Sepia';

  @override
  String get textSize => 'Tamaño del texto';

  @override
  String get colorblindTitle => 'Colores para daltónicos';

  @override
  String get colorblindSubtitle => 'Resaltado azul/naranja en lugar de rojo';

  @override
  String get highContrastTitle => 'Colores de alto contraste';

  @override
  String get highContrastSubtitle => 'Texto, bordes y resaltados más marcados';

  @override
  String get batterySaverTitle => 'Ahorro de batería';

  @override
  String get batterySaverSubtitle =>
      'Limita la frecuencia de actualización para ahorrar energía';

  @override
  String get errorCheckingTitle => 'Comprobación de errores';

  @override
  String get errorCheckingSubtitle =>
      'Marca las letras erróneas cuando el tablero esté lleno';

  @override
  String get showTimerTitle => 'Mostrar cronómetro';

  @override
  String get showTimerSubtitle => 'Apágalo y nadie cuenta el tiempo';

  @override
  String get hapticsTitle => 'Respuesta háptica';

  @override
  String get vibrationStrength => 'Intensidad de vibración';

  @override
  String get soundEffectsTitle => 'Efectos de sonido';

  @override
  String get soundEffectsSubtitle => 'Notas de un piano de verdad';

  @override
  String get effectsVolume => 'Volumen de efectos';

  @override
  String get musicTitle => 'Música';

  @override
  String get musicSubtitle => 'Bach, Schubert y Pachelbel, en voz baja';

  @override
  String get musicVolume => 'Volumen de música';

  @override
  String get remindMeDaily => 'Recordármelo a diario';

  @override
  String reminderAt(String time) {
    return 'A las $time';
  }

  @override
  String get neverMissStreak => 'No pierdas tu racha';

  @override
  String get reminderTime => 'Hora del recordatorio';

  @override
  String get premiumActive => 'Premium activo';

  @override
  String get premiumActiveSubtitle => '¡Gracias por apoyar Quotecrack!';

  @override
  String get goPremium => 'Hazte Premium';

  @override
  String get goPremiumSubtitle =>
      'Sin anuncios, pistas ilimitadas, paquetes extra';

  @override
  String get restorePurchases => 'Restaurar compras';

  @override
  String get checkingPurchases => 'Comprobando compras anteriores…';

  @override
  String get privacyOptions => 'Opciones de privacidad';

  @override
  String get privacyOptionsSubtitle =>
      'Gestiona tus preferencias de consentimiento de anuncios';

  @override
  String get privacyPolicy => 'Política de privacidad';

  @override
  String get openSourceLicenses => 'Licencias de código abierto';

  @override
  String get version => 'Versión';

  @override
  String get startupErrorTitle => 'Quotecrack no pudo iniciarse';

  @override
  String get startupErrorBody =>
      'Cierra la aplicación por completo y vuelve a abrirla. Si el problema continúa, reinstalarla lo solucionará.';

  @override
  String get homeDailyLabel => 'PUZLE DIARIO';

  @override
  String get homeDailySolved => 'Listo por hoy. Mañana hay otro.';

  @override
  String get homeDailyMissed =>
      '¿Te saltaste un día? Tócalo, resuélvelo ahora y conserva tu racha.';

  @override
  String homeDailyAwaits(String author) {
    return 'Hoy: una frase de $author';
  }

  @override
  String get pressBackAgainToExit => 'Pulsa atrás de nuevo para salir';

  @override
  String get homeContinueLabel => 'CONTINUAR';

  @override
  String get homeContinueSubtitle => 'Retoma donde lo dejaste';

  @override
  String get continuePlaying => 'Continuar';

  @override
  String get playNow => 'Jugar ahora';

  @override
  String get replay => 'Volver a jugar';

  @override
  String get puzzlePacks => 'Paquetes de puzles';

  @override
  String packsSolved(int solved, int total) {
    return '$solved de $total resueltos';
  }

  @override
  String get statistics => 'Estadísticas';

  @override
  String get statisticsSubtitle => 'Rachas, tiempos y tu mapa de actividad';

  @override
  String get achievements => 'Logros';

  @override
  String achievementsUnlocked(int count) {
    return '$count desbloqueados';
  }

  @override
  String get goPremiumSubtitleHome =>
      'Sin anuncios · pistas ilimitadas · paquetes extra';

  @override
  String get musicToggleTooltip => 'Música sí/no';

  @override
  String get settingsTooltip => 'Ajustes';

  @override
  String get paywallTitle => 'Quotecrack Premium';

  @override
  String get paywallHeadline => 'Toda la biblioteca, sin interrupciones';

  @override
  String get paywallSubhead =>
      'Una sola compra. Tuya para siempre. Sin suscripción.';

  @override
  String get paywallNoAdsTitle => 'Sin anuncios, nunca';

  @override
  String get paywallNoAdsBody =>
      'Ni entre niveles, ni en el inicio, ni en ningún lado';

  @override
  String get paywallHintsTitle => 'Pistas ilimitadas';

  @override
  String get paywallHintsBody =>
      'Abre una letra o una palabra entera cuando quieras';

  @override
  String get paywallPacksTitle => 'Dos libros más';

  @override
  String get paywallPacksBody =>
      'Clásicos y Corazón y coraje, solo en este estante';

  @override
  String get paywallSupportTitle => 'Apoya el juego';

  @override
  String get paywallSupportBody =>
      'Una compra ayuda a que Quotecrack siga creciendo';

  @override
  String get paywallActive => 'Premium activo. ¡Disfruta!';

  @override
  String get paywallUnavailable =>
      'Las compras están disponibles en la app de Android.';

  @override
  String get paywallLoadingPrice => 'Cargando precio…';

  @override
  String paywallUnlock(String price) {
    return 'Desbloquear Premium · $price';
  }

  @override
  String get paywallRestore => 'Restaurar compra anterior';

  @override
  String get premiumUnlockedTitle => '¡Premium activado!';

  @override
  String get premiumUnlockedBody =>
      'Se acabaron los anuncios y las pistas son ilimitadas. ¡Gracias por apoyar a Quotecrack!';

  @override
  String get premiumContinue => 'Empezar a jugar';

  @override
  String get purchaseFailed =>
      'No se pudo completar la compra. Inténtalo de nuevo.';

  @override
  String get purchaseRestoring => 'Restaurando tu compra…';

  @override
  String get completeDailyTitle => '¡Diario resuelto!';

  @override
  String get completeTitle => '¡Resuelto!';

  @override
  String solveHints(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pistas',
      one: '1 pista',
      zero: 'Sin pistas',
    );
    return '$_temp0';
  }

  @override
  String solveStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Racha de $count días',
      one: 'Racha de 1 día',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Logros desbloqueados',
      one: 'Logro desbloqueado',
    );
    return '$_temp0';
  }

  @override
  String get shareResult => 'Compartir resultado';

  @override
  String get nextPuzzle => 'Siguiente puzle';

  @override
  String get backToMenu => 'Volver al menú';

  @override
  String get reminderNudgeTitle => 'Protege tu racha';

  @override
  String get reminderNudgeBody =>
      'Un solo aviso al día, a la hora que elijas. Lo apagas cuando quieras.';

  @override
  String get reminderNudgeNo => 'Ahora no';

  @override
  String get packsSectionByDifficulty => 'Por dificultad';

  @override
  String get packsDifficultyHint =>
      'Las frases cortas son las difíciles: con menos letras hay menos de dónde agarrarse.';

  @override
  String get packsSectionThemed => 'Colecciones';

  @override
  String get statsFirstRun =>
      'Resuelve el puzle de hoy y tu historia empieza aquí.';

  @override
  String get statPuzzlesSolved => 'Puzles resueltos';

  @override
  String get statCurrentStreak => 'Racha actual';

  @override
  String get statBestStreak => 'Mejor racha';

  @override
  String get statFastestSolve => 'Resolución más rápida';

  @override
  String get statNoHintSolves => 'Sin pistas';

  @override
  String get statDailiesSolved => 'Diarios resueltos';

  @override
  String get statsDailyActivity => 'Actividad diaria';

  @override
  String statsHeatmapCaption(int weeks, String start, String end) {
    return 'Últimas $weeks semanas · $start a $end';
  }

  @override
  String get puzzleAlreadySolved => 'Este ya lo resolviste.';

  @override
  String get showSolution => 'Mostrar solución';

  @override
  String get backToPuzzle => 'Volver a mi intento';

  @override
  String get actionPrev => 'Letra anterior';

  @override
  String get actionNext => 'Letra siguiente';

  @override
  String get actionUndo => 'Deshacer';

  @override
  String get actionRedo => 'Rehacer';

  @override
  String get dailyPuzzleTitle => 'Puzle diario';

  @override
  String achievementsCountTitle(int unlocked, int total) {
    return 'Logros ($unlocked/$total)';
  }

  @override
  String get replayTutorial => 'Repetir tutorial';

  @override
  String get notificationDailyTitle => 'Ya está el puzle de hoy';

  @override
  String get notificationDailyBody => 'Dos minutos de calma y una buena frase.';

  @override
  String shareSolvedIn(String time) {
    return 'resuelto en $time';
  }

  @override
  String get packTitleBeginner => 'Principiante';

  @override
  String get packTaglineBeginner => 'Frases largas, muchas pistas';

  @override
  String get packTitleCasual => 'Relajado';

  @override
  String get packTaglineCasual => 'Para pensar sin sufrir';

  @override
  String get packTitleSkilled => 'Hábil';

  @override
  String get packTaglineSkilled => 'Menos letras, mejores ideas';

  @override
  String get packTitleExpert => 'Experto';

  @override
  String get packTaglineExpert => 'Una página en blanco y nada más';

  @override
  String get packTitleShortSweet => 'Cortas y al grano';

  @override
  String get packTaglineShortSweet => 'Una frase mientras se hace el café';

  @override
  String get packTitleProverbs => 'Refranes';

  @override
  String get packTaglineProverbs => 'Dichos que pasan de boca en boca';

  @override
  String get packTitleWisdom => 'Sabiduría';

  @override
  String get packTaglineWisdom => 'Quienes vieron más lejos';

  @override
  String get packTitleLiterature => 'Literatura';

  @override
  String get packTaglineLiterature => 'Líneas que merecen leerse dos veces';

  @override
  String get packTitleWit => 'Ingenio';

  @override
  String get packTaglineWit => 'Lenguas afiladas y respuestas rápidas';

  @override
  String get packTitleClassics => 'Clásicos';

  @override
  String get packTaglineClassics => 'Las voces que hay que conocer';

  @override
  String get packTitleInspire => 'Corazón y coraje';

  @override
  String get packTaglineInspire =>
      'Para el amor, la amistad y los días difíciles';

  @override
  String get achDescFirst => 'Resuelve tu primer criptograma';

  @override
  String achDescSolve(int count) {
    return 'Resuelve $count puzles';
  }

  @override
  String achDescStreak(int count) {
    return 'Alcanza una racha de $count días';
  }

  @override
  String achDescNoHints(int count) {
    return 'Resuelve $count puzles sin pistas';
  }

  @override
  String achDescSpeed(int count) {
    return 'Resuelve un puzle en menos de $count segundos';
  }

  @override
  String achDescDaily(int count) {
    return 'Resuelve $count puzles diarios';
  }

  @override
  String get achTitleFirstSolve => 'El primer código';

  @override
  String get achTitleSolve10 => 'Aprendiz';

  @override
  String get achTitleSolve25 => 'Rompecódigos';

  @override
  String get achTitleSolve50 => 'Sabueso';

  @override
  String get achTitleSolve100 => 'Centurión';

  @override
  String get achTitleSolve250 => 'Maestro';

  @override
  String get achTitleSolve500 => 'Gran maestro';

  @override
  String get achTitleStreak3 => 'Entrando en calor';

  @override
  String get achTitleStreak7 => 'Una semana completa';

  @override
  String get achTitleStreak14 => 'Dos semanas seguidas';

  @override
  String get achTitleStreak30 => 'Un mes entero';

  @override
  String get achTitleStreak100 => 'Irrompible';

  @override
  String get achTitleStreak365 => 'Un año entero';

  @override
  String get achTitleNoHints10 => 'Purista';

  @override
  String get achTitleNoHints25 => 'Autosuficiente';

  @override
  String get achTitleNoHints50 => 'Voluntad de hierro';

  @override
  String get achTitleNoHints100 => 'Cien sin ayuda';

  @override
  String get achTitleSpeed30 => 'En un parpadeo';

  @override
  String get achTitleSpeed60 => 'Veloz como el rayo';

  @override
  String get achTitleSpeed120 => 'Pensador rápido';

  @override
  String get achTitleDaily10 => 'Ritual diario';

  @override
  String get achTitleDaily25 => 'Siempre fiel';

  @override
  String get achTitleDaily50 => 'Café de la mañana';

  @override
  String get achTitleDaily100 => 'Cien mañanas';

  @override
  String get adNoVideo =>
      'No hay ningún vídeo disponible ahora. Inténtalo de nuevo en un momento.';

  @override
  String get badgeNew => 'NUEVO';

  @override
  String get updateDownloadingBody =>
      'Descargando la actualización en segundo plano…';

  @override
  String get updateReadyBody =>
      'Actualización descargada: reinicia Quotecrack para aplicarla.';

  @override
  String get updateRestartAction => 'Reiniciar';

  @override
  String levelTitle(int level) {
    return 'Nivel $level';
  }

  @override
  String continueToLevel(int level) {
    return 'Continuar: nivel $level';
  }

  @override
  String chapterLabel(int chapter) {
    return 'CAPÍTULO $chapter';
  }

  @override
  String get challengeLevel => 'Nivel difícil';

  @override
  String get playLevel => 'Jugar';

  @override
  String get coachStart => 'Cada número es una letra. Completa las que faltan.';

  @override
  String get coachStartLetters =>
      'Cada letra pequeña esconde otra. Completa las que faltan.';

  @override
  String get coachSame =>
      '¡Bien! Una letra acertada llena todos sus huecos a la vez.';

  @override
  String get coachWrong => 'Esa no es. Lee la palabra entera y prueba otra.';

  @override
  String get coachHint =>
      '¿Atascado? «¿Dónde?» te señala gratis una palabra fácil; la bombilla abre una letra.';

  @override
  String get solveFlawless => 'Sin errores';

  @override
  String get startingLettersTitle => 'Letras iniciales';

  @override
  String get startingLettersSubtitle =>
      'Los puzles empiezan con algunas letras puestas. Experto sigue en blanco.';

  @override
  String get numberCluesTitle => 'Números bajo las líneas';

  @override
  String get numberCluesSubtitle =>
      'Si lo apagas, letras, como en los periódicos';

  @override
  String get instantCheckTitle => 'Comprobar al escribir';

  @override
  String get instantCheckSubtitle =>
      'Las correctas se fijan, las erróneas se ponen en rojo';

  @override
  String get styleNoticeTitle => 'Una forma más amable de jugar';

  @override
  String get styleNoticeBody =>
      'Los puzles ya pueden empezar con unas letras puestas, números bajo las líneas y comprobación al instante. Tu progreso sigue igual y en Ajustes vuelves al modo clásico.';

  @override
  String get styleNoticeTry => 'Probar';

  @override
  String get styleNoticeKeep => 'Seguir en clásico';

  @override
  String get shareQuote => 'Compartir esta cita';

  @override
  String get journeyDone =>
      'Has resuelto todos los niveles. Llegarán más con las actualizaciones.';

  @override
  String get hintSpot => '¿Dónde?';

  @override
  String get hintLetter => 'Letra';

  @override
  String get hintWord => 'Palabra';

  @override
  String get hintMore => 'Pistas';

  @override
  String get hintSheetTitle => 'Tus pistas';

  @override
  String get hintHowSpot =>
      'Señala la palabra a la que menos le falta. Siempre gratis.';

  @override
  String get hintHowLetter =>
      'Abre la letra elegida en todos los lugares donde aparece. Gasta 1 pista.';

  @override
  String get hintHowWord =>
      'Abre la palabra entera. Gasta 1 pista por cada letra que falta.';

  @override
  String get hintEarnTitle => 'Cómo ganar más';

  @override
  String get hintEarnSolve => 'Termina un puzle sin usar pistas';

  @override
  String get hintEarnDaily => 'Resuelve el puzle diario';

  @override
  String get hintEarnChapter => 'Termina un capítulo de 10 niveles';

  @override
  String hintWatch(int count) {
    return 'Mira un vídeo: +$count';
  }

  @override
  String get hintWatchLoading => 'Ahora no hay ningún vídeo listo';

  @override
  String get hintUnlimited => 'Pistas ilimitadas con Premium';

  @override
  String get hintSpotOne => 'Mira aquí: falta una letra.';

  @override
  String hintSpotMany(int count) {
    return 'Prueba esta palabra: faltan $count letras.';
  }

  @override
  String hintBalanceLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Te quedan $count pistas',
      one: 'Te queda 1 pista',
    );
    return '$_temp0';
  }

  @override
  String hintEarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count pistas',
      one: '+1 pista',
    );
    return '$_temp0';
  }

  @override
  String get sectionSound => 'Sonido y tacto';

  @override
  String get termsOfUse => 'Condiciones de uso';

  @override
  String get creditsTitle => 'Frases, música y créditos';

  @override
  String get creditsSubtitle => 'De dónde viene todo';

  @override
  String get creditsQuotesTitle => 'Las frases';

  @override
  String get creditsQuotesBody =>
      'Refranes que pasan de generación en generación y líneas de autores cuya obra ya es de todos. Se revisaron una por una. La tarjeta indica la obra de la que sale cada una.';

  @override
  String get creditsMistakeBody =>
      '¿Has visto una palabra o un nombre equivocado? Escríbenos y lo corregiremos en la próxima versión.';

  @override
  String get creditsMusicTitle => 'La música';

  @override
  String get creditsMusicBody =>
      'Bach, Pachelbel, Schubert y la vieja melodía «Greensleeves», con las grabaciones del Salamander Grand Piano de Alexander Holm (Creative Commons Attribution 3.0), editadas y arregladas para este juego.';

  @override
  String get creditsFontsTitle => 'Las letras';

  @override
  String get creditsFontsBody =>
      'Lora e Inter, ambas con la licencia SIL Open Font License.';

  @override
  String get creditsCopyrightTitle => 'Derechos de autor';

  @override
  String get creditsCopyrightBody =>
      'El juego, su diseño y sus textos: © 2026 Luminosus Studios. Las frases son de todos.';

  @override
  String get writeToUs => 'Escríbenos';

  @override
  String get writeToUsSubtitle => 'Un error, un problema, una idea';

  @override
  String get rateGame => 'Valorar en Google Play';

  @override
  String get noPurchaseFound =>
      'No hay ninguna compra anterior en esta cuenta de Google.';
}
