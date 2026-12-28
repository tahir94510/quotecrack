// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get aboutThisQuote => 'Bu söz hakkında';

  @override
  String a11yLetterCellEmpty(String letter) {
    return '$letter ipucu, boş';
  }

  @override
  String a11yLetterCellFilled(String letter, String guess) {
    return '$letter ipucu, cevap $guess';
  }

  @override
  String get a11yDismiss => 'Kapat';

  @override
  String get a11yBackspace => 'Geri sil';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get sectionAppearance => 'Görünüm';

  @override
  String get sectionLanguage => 'Dil';

  @override
  String get sectionGameplay => 'Oynanış';

  @override
  String get sectionDailyReminder => 'Günlük hatırlatma';

  @override
  String get sectionPremium => 'Premium';

  @override
  String get sectionPrivacyAbout => 'Gizlilik ve hakkında';

  @override
  String get appLanguage => 'Uygulama dili';

  @override
  String get languageSystem => 'Sistem varsayılanı';

  @override
  String get theme => 'Tema';

  @override
  String get themeAutoSubtitle => 'Otomatik (cihazını izler)';

  @override
  String get themeAuto => 'Otomatik';

  @override
  String get themeLight => 'Açık';

  @override
  String get themeDark => 'Koyu';

  @override
  String get themeSepia => 'Sepya';

  @override
  String get textSize => 'Yazı boyutu';

  @override
  String get colorblindTitle => 'Renk körlüğüne uygun renkler';

  @override
  String get colorblindSubtitle => 'Kırmızı yerine mavi/turuncu vurgular';

  @override
  String get highContrastTitle => 'Yüksek kontrastlı renkler';

  @override
  String get highContrastSubtitle => 'Daha güçlü metin, kenarlık ve vurgular';

  @override
  String get batterySaverTitle => 'Pil tasarrufu';

  @override
  String get batterySaverSubtitle =>
      'Ekran yenileme hızını sınırlayarak güç tüketimini azaltır';

  @override
  String get errorCheckingTitle => 'Hata denetimi';

  @override
  String get errorCheckingSubtitle =>
      'Tahta dolduğunda yanlış harfleri işaretle';

  @override
  String get showTimerTitle => 'Süreyi göster';

  @override
  String get showTimerSubtitle => 'Kapatırsan kimse süre tutmaz';

  @override
  String get hapticsTitle => 'Titreşimli geri bildirim';

  @override
  String get vibrationStrength => 'Titreşim gücü';

  @override
  String get soundEffectsTitle => 'Ses efektleri';

  @override
  String get soundEffectsSubtitle => 'Gerçek bir piyanodan notalar';

  @override
  String get effectsVolume => 'Efekt ses düzeyi';

  @override
  String get musicTitle => 'Müzik';

  @override
  String get musicSubtitle => 'Bach, Schubert ve Pachelbel, usulca';

  @override
  String get musicVolume => 'Müzik ses düzeyi';

  @override
  String get remindMeDaily => 'Bana her gün hatırlat';

  @override
  String reminderAt(String time) {
    return 'Saat $time';
  }

  @override
  String get neverMissStreak => 'Serini hiç kaçırma';

  @override
  String get reminderTime => 'Hatırlatma saati';

  @override
  String get premiumActive => 'Premium etkin';

  @override
  String get premiumActiveSubtitle =>
      'Quotecrack’i desteklediğin için teşekkürler!';

  @override
  String get goPremium => 'Premium’a geç';

  @override
  String get goPremiumSubtitle =>
      'Reklamları kaldır, sınırsız ipucu, bonus paketler';

  @override
  String get restorePurchases => 'Satın alımları geri yükle';

  @override
  String get checkingPurchases => 'Önceki satın alımlar denetleniyor…';

  @override
  String get privacyOptions => 'Gizlilik seçenekleri';

  @override
  String get privacyOptionsSubtitle => 'Reklam onay tercihlerini yönet';

  @override
  String get privacyPolicy => 'Gizlilik politikası';

  @override
  String get openSourceLicenses => 'Açık kaynak lisansları';

  @override
  String get version => 'Sürüm';

  @override
  String get startupErrorTitle => 'Quotecrack başlatılamadı';

  @override
  String get startupErrorBody =>
      'Uygulamayı tamamen kapatıp yeniden aç. Sorun sürerse yeniden yüklemek çözer.';

  @override
  String get homeDailyLabel => 'GÜNLÜK BULMACA';

  @override
  String get homeDailySolved => 'Bugünlük tamam. Yarın yenisi burada.';

  @override
  String get homeDailyMissed =>
      'Bir günü kaçırdın mı? O güne dokun, şimdi çöz, serin bozulmasın.';

  @override
  String homeDailyAwaits(String author) {
    return 'Bugün: $author imzalı bir söz';
  }

  @override
  String get pressBackAgainToExit => 'Çıkmak için tekrar geri\'ye bas';

  @override
  String get homeContinueLabel => 'DEVAM ET';

  @override
  String get homeContinueSubtitle => 'Kaldığın yerden devam et';

  @override
  String get continuePlaying => 'Devam et';

  @override
  String get playNow => 'Hemen oyna';

  @override
  String get replay => 'Tekrar oyna';

  @override
  String get puzzlePacks => 'Bulmaca paketleri';

  @override
  String packsSolved(int solved, int total) {
    return '$total bulmacanın $solved tanesi çözüldü';
  }

  @override
  String get statistics => 'İstatistikler';

  @override
  String get statisticsSubtitle => 'Seriler, süreler ve ısı haritan';

  @override
  String get achievements => 'Başarımlar';

  @override
  String achievementsUnlocked(int count) {
    return '$count açıldı';
  }

  @override
  String get goPremiumSubtitleHome =>
      'Reklamsız · sınırsız ipucu · bonus paketler';

  @override
  String get musicToggleTooltip => 'Müzik açık/kapalı';

  @override
  String get settingsTooltip => 'Ayarlar';

  @override
  String get paywallTitle => 'Quotecrack Premium';

  @override
  String get paywallHeadline => 'Bütün kitaplık, kesintisiz';

  @override
  String get paywallSubhead =>
      'Tek seferlik alım. Sonsuza dek senin. Abonelik yok.';

  @override
  String get paywallNoAdsTitle => 'Hiç reklam yok';

  @override
  String get paywallNoAdsBody =>
      'Seviye arasında da ana ekranda da hiçbir yerde';

  @override
  String get paywallHintsTitle => 'Sınırsız ipucu';

  @override
  String get paywallHintsBody =>
      'İstediğin an bir harf ya da bütün kelimeyi aç';

  @override
  String get paywallPacksTitle => 'İki ek kitap';

  @override
  String get paywallPacksBody =>
      'Klasikler ile Yürek ve Cesaret, yalnız bu rafta';

  @override
  String get paywallSupportTitle => 'Oyuna destek ol';

  @override
  String get paywallSupportBody =>
      'Tek bir alım Quotecrack’in büyümesine destek olur';

  @override
  String get paywallActive => 'Premium etkin. Keyfini çıkar!';

  @override
  String get paywallUnavailable =>
      'Satın alma yalnızca Android uygulamasında mevcut.';

  @override
  String get paywallLoadingPrice => 'Fiyat yükleniyor…';

  @override
  String paywallUnlock(String price) {
    return 'Premium’u aç · $price';
  }

  @override
  String get paywallRestore => 'Önceki satın alımı geri yükle';

  @override
  String get premiumUnlockedTitle => 'Premium açıldı!';

  @override
  String get premiumUnlockedBody =>
      'Reklamlar tamamen kalktı, ipuçların artık sınırsız. Quotecrack’e destek olduğun için teşekkürler!';

  @override
  String get premiumContinue => 'Oynamaya başla';

  @override
  String get purchaseFailed => 'Satın alma tamamlanamadı. Lütfen tekrar dene.';

  @override
  String get purchaseRestoring => 'Satın alımın geri yükleniyor…';

  @override
  String get completeDailyTitle => 'Günlük çözüldü!';

  @override
  String get completeTitle => 'Çözüldü!';

  @override
  String solveHints(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ipucu',
      one: '1 ipucu',
      zero: 'İpucu yok',
    );
    return '$_temp0';
  }

  @override
  String solveStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count günlük seri',
      one: '1 günlük seri',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Başarımlar açıldı',
      one: 'Başarım açıldı',
    );
    return '$_temp0';
  }

  @override
  String get shareResult => 'Sonucu paylaş';

  @override
  String get nextPuzzle => 'Sonraki bulmaca';

  @override
  String get backToMenu => 'Ana menüye dön';

  @override
  String get reminderNudgeTitle => 'Serini koru';

  @override
  String get reminderNudgeBody =>
      'Günde tek, sakin bir hatırlatma. Saatini sen seçersin, istediğin an kapatırsın.';

  @override
  String get reminderNudgeNo => 'Şimdi değil';

  @override
  String get packsSectionByDifficulty => 'Zorluğa göre';

  @override
  String get packsDifficultyHint =>
      'Zor olan kısa sözlerdir: harf azaldıkça tutunacak dal da azalır.';

  @override
  String get packsSectionThemed => 'Koleksiyonlar';

  @override
  String get statsFirstRun =>
      'Bugünün bulmacasını çöz, hikâyen burada başlasın.';

  @override
  String get statPuzzlesSolved => 'Çözülen bulmaca';

  @override
  String get statCurrentStreak => 'Güncel seri';

  @override
  String get statBestStreak => 'En iyi seri';

  @override
  String get statFastestSolve => 'En hızlı çözüm';

  @override
  String get statNoHintSolves => 'İpucusuz çözüm';

  @override
  String get statDailiesSolved => 'Çözülen günlük';

  @override
  String get statsDailyActivity => 'Günlük etkinlik';

  @override
  String statsHeatmapCaption(int weeks, String start, String end) {
    return 'Son $weeks hafta · $start ile $end';
  }

  @override
  String get puzzleAlreadySolved => 'Bunu daha önce çözdün.';

  @override
  String get showSolution => 'Çözümü göster';

  @override
  String get backToPuzzle => 'Kendi çözümüme dön';

  @override
  String get actionPrev => 'Önceki harf';

  @override
  String get actionNext => 'Sonraki harf';

  @override
  String get actionUndo => 'Geri al';

  @override
  String get actionRedo => 'İleri al';

  @override
  String get dailyPuzzleTitle => 'Günlük bulmaca';

  @override
  String achievementsCountTitle(int unlocked, int total) {
    return 'Başarımlar ($unlocked/$total)';
  }

  @override
  String get replayTutorial => 'Anlatımı yeniden oyna';

  @override
  String get notificationDailyTitle => 'Günün bulmacası hazır';

  @override
  String get notificationDailyBody => 'İki sakin dakika, bir güzel söz.';

  @override
  String shareSolvedIn(String time) {
    return '$time sürede çözüldü';
  }

  @override
  String get packTitleBeginner => 'Başlangıç';

  @override
  String get packTaglineBeginner => 'Uzun sözler, bol ipucu';

  @override
  String get packTitleCasual => 'Rahat';

  @override
  String get packTaglineCasual => 'Düşündürür ama yormaz';

  @override
  String get packTitleSkilled => 'Deneyimli';

  @override
  String get packTaglineSkilled => 'Az harf, iyi tahmin';

  @override
  String get packTitleExpert => 'Uzman';

  @override
  String get packTaglineExpert => 'Bomboş bir sayfa, başka hiçbir şey';

  @override
  String get packTitleShortSweet => 'Kısa ve Öz';

  @override
  String get packTaglineShortSweet => 'Çay demlenene kadar bir söz';

  @override
  String get packTitleProverbs => 'Atasözleri';

  @override
  String get packTaglineProverbs => 'Dilden dile dolaşan sözler';

  @override
  String get packTitleWisdom => 'Bilgelik';

  @override
  String get packTaglineWisdom => 'Çağının ilerisini görenler';

  @override
  String get packTitleLiterature => 'Edebiyat';

  @override
  String get packTaglineLiterature => 'İki kez okunmaya değer satırlar';

  @override
  String get packTitleWit => 'Nükte';

  @override
  String get packTaglineWit => 'Sivri diller, hazır cevaplar';

  @override
  String get packTitleClassics => 'Klasikler';

  @override
  String get packTaglineClassics => 'Herkesin bir kez tanışması gereken sesler';

  @override
  String get packTitleInspire => 'Yürek ve Cesaret';

  @override
  String get packTaglineInspire => 'Sevgi, dostluk ve zor günler için';

  @override
  String get achDescFirst => 'İlk kriptogramını çöz';

  @override
  String achDescSolve(int count) {
    return '$count bulmaca çöz';
  }

  @override
  String achDescStreak(int count) {
    return '$count günlük seriye ulaş';
  }

  @override
  String achDescNoHints(int count) {
    return 'İpucu kullanmadan $count bulmaca çöz';
  }

  @override
  String achDescSpeed(int count) {
    return 'Bir bulmacayı $count saniyenin altında çöz';
  }

  @override
  String achDescDaily(int count) {
    return '$count günlük bulmaca çöz';
  }

  @override
  String get achTitleFirstSolve => 'İlk şifre';

  @override
  String get achTitleSolve10 => 'Çırak';

  @override
  String get achTitleSolve25 => 'Kalfa';

  @override
  String get achTitleSolve50 => 'Şifre dedektifi';

  @override
  String get achTitleSolve100 => 'Yüzler Kulübü';

  @override
  String get achTitleSolve250 => 'Usta';

  @override
  String get achTitleSolve500 => 'Büyük usta';

  @override
  String get achTitleStreak3 => 'Isınma turu';

  @override
  String get achTitleStreak7 => 'Tam bir hafta';

  @override
  String get achTitleStreak14 => 'İki hafta aralıksız';

  @override
  String get achTitleStreak30 => 'Bir ay boyunca';

  @override
  String get achTitleStreak100 => 'Seri bozulmaz';

  @override
  String get achTitleStreak365 => 'Bütün bir yıl';

  @override
  String get achTitleNoHints10 => 'Kendi başına';

  @override
  String get achTitleNoHints25 => 'Kimseye sormadan';

  @override
  String get achTitleNoHints50 => 'Demir irade';

  @override
  String get achTitleNoHints100 => 'Tek başına yüz';

  @override
  String get achTitleSpeed30 => 'Göz açıp kapayana dek';

  @override
  String get achTitleSpeed60 => 'Şimşek gibi';

  @override
  String get achTitleSpeed120 => 'Hızlı düşünen';

  @override
  String get achTitleDaily10 => 'Günlük alışkanlık';

  @override
  String get achTitleDaily25 => 'Sadık dost';

  @override
  String get achTitleDaily50 => 'Sabah kahvesi';

  @override
  String get achTitleDaily100 => 'Yüz sabah';

  @override
  String get adNoVideo => 'Şu anda video yok. Lütfen birazdan tekrar dene.';

  @override
  String get badgeNew => 'YENİ';

  @override
  String get updateDownloadingBody => 'Güncelleme arka planda indiriliyor…';

  @override
  String get updateReadyBody =>
      'Güncelleme indi. Uygulamak için Quotecrack’i yeniden başlat.';

  @override
  String get updateRestartAction => 'Yeniden başlat';

  @override
  String levelTitle(int level) {
    return 'Seviye $level';
  }

  @override
  String continueToLevel(int level) {
    return 'Devam: seviye $level';
  }

  @override
  String chapterLabel(int chapter) {
    return 'BÖLÜM $chapter';
  }

  @override
  String get challengeLevel => 'Çetin seviye';

  @override
  String get playLevel => 'Oyna';

  @override
  String get coachStart =>
      'Her sayı bir harfin yerini tutuyor. Eksikleri tamamla.';

  @override
  String get coachStartLetters =>
      'Her küçük harf başka bir harfin yerini tutuyor. Eksikleri tamamla.';

  @override
  String get coachSame =>
      'Güzel! Doğru harf, geçtiği bütün boşlukları birden doldurur.';

  @override
  String get coachWrong =>
      'Bu değil. Kelimenin tamamını okuyup başka bir harf dene.';

  @override
  String get coachHint =>
      'Takıldın mı? “Nereye?” kolay bir kelimeyi ücretsiz gösterir, ampul bir harf açar.';

  @override
  String get solveFlawless => 'Hatasız';

  @override
  String get startingLettersTitle => 'Başlangıç harfleri';

  @override
  String get startingLettersSubtitle =>
      'Bulmacalar bazı harfleri açık başlar. Uzman paketi boş kalır.';

  @override
  String get numberCluesTitle => 'Çizgilerin altında sayılar';

  @override
  String get numberCluesSubtitle => 'Kapalıyken gazetelerdeki gibi harf';

  @override
  String get instantCheckTitle => 'Harfleri yazarken denetle';

  @override
  String get instantCheckSubtitle =>
      'Doğru harfler kilitlenir, yanlışlar kırmızı olur';

  @override
  String get styleNoticeTitle => 'Daha rahat bir oynanış';

  @override
  String get styleNoticeBody =>
      'Bulmacalar artık birkaç harf açık, çizgilerin altında sayılar ve anında denetimle başlayabiliyor. İlerlemen aynen kalır, klasik hale Ayarlar’dan dönebilirsin.';

  @override
  String get styleNoticeTry => 'Dene';

  @override
  String get styleNoticeKeep => 'Klasik kalsın';

  @override
  String get shareQuote => 'Bu sözü paylaş';

  @override
  String get journeyDone =>
      'Tüm seviyeleri çözdün. Yenileri güncellemelerle gelecek.';

  @override
  String get hintSpot => 'Nereye?';

  @override
  String get hintLetter => 'Harf';

  @override
  String get hintWord => 'Kelime';

  @override
  String get hintMore => 'İpuçları';

  @override
  String get hintSheetTitle => 'İpuçların';

  @override
  String get hintHowSpot =>
      'Bitmesine en az kalan kelimeyi gösterir. Her zaman ücretsiz.';

  @override
  String get hintHowLetter =>
      'Seçtiğin harfi geçtiği her yerde açar. 1 ipucu harcar.';

  @override
  String get hintHowWord =>
      'Kelimenin tamamını açar. Eksik her harf için 1 ipucu harcar.';

  @override
  String get hintEarnTitle => 'Nasıl kazanırsın';

  @override
  String get hintEarnSolve => 'Bir bulmacayı ipucu kullanmadan bitir';

  @override
  String get hintEarnDaily => 'Günün bulmacasını çöz';

  @override
  String get hintEarnChapter => '10 seviyelik bir bölümü bitir';

  @override
  String hintWatch(int count) {
    return 'Video izle, +$count kazan';
  }

  @override
  String get hintWatchLoading => 'Şu an hazır video yok';

  @override
  String get hintUnlimited => 'Premium ile sınırsız ipucu';

  @override
  String get hintSpotOne => 'Buraya bak: tek harf eksik.';

  @override
  String hintSpotMany(int count) {
    return 'Bu kelimeyi dene: $count harf eksik.';
  }

  @override
  String hintBalanceLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ipucun var',
      one: '1 ipucun var',
    );
    return '$_temp0';
  }

  @override
  String hintEarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count ipucu',
      one: '+1 ipucu',
    );
    return '$_temp0';
  }

  @override
  String get sectionSound => 'Ses ve dokunuş';

  @override
  String get termsOfUse => 'Kullanım koşulları';

  @override
  String get creditsTitle => 'Sözler, müzik ve emeği geçenler';

  @override
  String get creditsSubtitle => 'Her şey nereden geliyor';

  @override
  String get creditsQuotesTitle => 'Sözler';

  @override
  String get creditsQuotesBody =>
      'Kuşaktan kuşağa aktarılan atasözleri ve eserleri artık herkesin olan yazarların cümleleri. Hepsi tek tek denetlendi. Kaynağı kesin olmayanların kartında “Atfedilen” yazar.';

  @override
  String get creditsMistakeBody =>
      'Yanlış bir kelime ya da isim mi gördün? Bize yaz, sonraki sürümde düzelsin.';

  @override
  String get creditsMusicTitle => 'Müzik';

  @override
  String get creditsMusicBody =>
      'Bach, Pachelbel, Schubert ve eski “Greensleeves” ezgisi. Alexander Holm’un Salamander Grand Piano kayıtlarıyla (Creative Commons Attribution 3.0) çalındı, bu oyun için düzenlendi.';

  @override
  String get creditsFontsTitle => 'Yazı tipleri';

  @override
  String get creditsFontsBody =>
      'Lora ve Inter, ikisi de SIL Open Font License ile.';

  @override
  String get creditsCopyrightTitle => 'Telif hakkı';

  @override
  String get creditsCopyrightBody =>
      'Oyun, tasarımı ve metinleri: © 2026 Luminosus Studios. Sözlerin kendisi herkesindir.';

  @override
  String get writeToUs => 'Bize yaz';

  @override
  String get writeToUsSubtitle => 'Bir hata, bir sorun, bir fikir';

  @override
  String get rateGame => 'Google Play’de puan ver';

  @override
  String get noPurchaseFound =>
      'Bu Google hesabında önceki bir satın alma bulunamadı.';
}
