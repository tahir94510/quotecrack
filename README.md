# Quotecrack: Cryptogram Puzzles

Ünlü sözleri harf-şifresi çözerek bulduğunuz, tamamen çevrimdışı çalışan bir
kelime bulmaca oyunu. **7 dilde** (İngilizce, Türkçe, İspanyolca, Almanca,
Fransızca, İtalyanca, Portekizce) tam yerelleştirilmiş arayüzle küresel
kitleye hitap eder; her cihaza (telefon/tablet/PC/TV) uyumludur ve Google
Play'de yayımlanmaya hazırdır.

**Play Store başlığı:** `Cryptogram: Quotecrack Puzzles` (yedi dilin metni: [docs/STORE_LISTING.md](docs/STORE_LISTING.md))
**Paket kimliği:** `io.github.tahir94510.quotecrack`

---

## Hiçbir şey kurmadan nasıl önizlerim?

Bu repo her push'ta GitHub Actions ile derlenir. Üç önizleme yolunuz var:

1. **Tarayıcıda oyna (en kolay):**
   `https://tahir94510.github.io/quotecrack/app/`

   > ℹ️ **Kalıcı karar: bu repo public kalır.** Nedeni: (1) Play Console'un
   > zorunlu tuttuğu gizlilik politikası sayfası bu reponun Pages sitesinde
   > yaşıyor ve linkin asla ölmemesi gerekiyor; (2) LICENSE "tüm hakları
   > saklı", kod görünür ama kopyalanması/yayınlanması yasak; (3) imza
   > anahtarları ve hesap bilgileri repoda DEĞİL, şifreli Secrets kasasında.
   > Pages ilk kurulum: Settings → Pages → Source: "GitHub Actions"
   > (yapıldı). Pages kapatılırsa CI yine yeşil kalır, yalnız önizleme ve
   > gizlilik sayfası yayından düşer, bu yüzden kapatmayın.

   (Reklam/satın alma web'de bilerek kapalıdır, oyunun kendisini test
   edersiniz.)

2. **Telefonunuzda dene (gerçek deneyim):**
   GitHub → **Actions** → en üstteki yeşil çalışma → **Artifacts** →
   `quotecrack-debug-apk` dosyasını indirin, telefonunuza atıp kurun.
   ("Bilinmeyen kaynaklara izin ver" sorusuna onay vermeniz gerekir.
   Debug APK'da Google'ın TEST reklamları görünür, bu normaldir.)

3. **Play Store paketleri (yayın için):**
   İmza secret'ları eklendiğinden aynı Artifacts listesinde şunlar da
   oluşur:
   - `quotecrack-release-aab` → Play Console'a yüklenen dosya
   - `quotecrack-release-apk` → mağazaya gidecek paketin birebir aynısını
     telefonda son kez doğrulamak için (⚠️ gerçek reklamlar aktif,
     görüntüleyin ama TIKLAMAYIN)

> Sürüm öncesi/sonrası tüm kontroller tek yerde:
> [docs/KALITE_KONTROL.md](docs/KALITE_KONTROL.md), her push'ta CI'ın
> otomatik kanıtladıkları + 33 maddelik cihaz turu + yayın rutini.
> Düzenli yeni bulmaca ekleme sistemi:
> [docs/ICERIK_EKLEME.md](docs/ICERIK_EKLEME.md).

## Yayınlamak için yapmanız gerekenler (sırasıyla)

| # | Adım | Nerede anlatılıyor |
|---|------|--------------------|
| 1 | Google Play Developer hesabı açın ($25, tek seferlik) | [docs/YAYINLAMA_REHBERI.md](docs/YAYINLAMA_REHBERI.md) §1 |
| 2 | İmza anahtarı üretin (Actions'ta tek tık) + 4 secret ekleyin | [docs/YAYINLAMA_REHBERI.md](docs/YAYINLAMA_REHBERI.md) §2 |
| 3 | AdMob hesabı + 3 reklam birimi; ID'leri 2 dosyaya yapıştırın | [docs/MONETIZASYON.md](docs/MONETIZASYON.md) |
| 4 | Play Console'da uygulamayı oluşturun, hazır metinleri yapıştırın | [docs/YAYINLAMA_REHBERI.md](docs/YAYINLAMA_REHBERI.md) §3-7 + [docs/STORE_LISTING.md](docs/STORE_LISTING.md) |
| 5 | `premium_unlock` ürününü oluşturun ($4.99) | [docs/MONETIZASYON.md](docs/MONETIZASYON.md) §IAP |
| 6 | 12 testçi × 14 gün kapalı test → üretime geçiş | [docs/YAYINLAMA_REHBERI.md](docs/YAYINLAMA_REHBERI.md) §8 |

> **Gerçekçi takvim:** Google, 13 Kasım 2023'ten sonra açılan bireysel
> hesaplardan, üretime geçmeden önce **en az 12 testçinin kesintisiz 14 gün**
> uygulamayı kapalı testte kullanmasını ister (bu eşik Aralık 2024'te 20'den
> 12'ye düşürüldü; kuruluş hesapları muaftır). Yani "bugün yükle, yarın
> yayında" değil; **~3 hafta** planlayın. (Google kuralları güncelleyebilir;
> Play Console'daki güncel sayıyı teyit edin.) Testçi bulma stratejileri
> rehberde.

## Oyun ne içeriyor?

- **Günlük bulmaca:** Her dilin kendi günlük bulmacası var; aynı gün o dili
  oynayan herkese aynı söz düşer. Seri (streak), takvim ısı haritası ve sonuç
  paylaşımı var. **İstatistik, seri, paket ilerlemesi ve günlük geçmiş her dil
  için ayrı bir profilde tutulur**; premium, ipuçları ve ayarlar tüm dillerde
  ortaktır (premium bir kez alınır, her dilde açık olur).
- **Her dil kendi içerik evreni:** Dili değiştirince tüm katalog o kültürün
  özgün sözlerine döner. **Her dilde 481-582 yerel
  söz** var (atasözleri, bilgelik, nükte, edebiyat, klasikler). Sözler kamu malı
  ya da halk mirasıdır; kaynağı kesin olmayanlar oyunda "Atfedilen" diye
  işaretlidir. Yeni söz eklerken [docs/ICERIK_EKLEME.md](docs/ICERIK_EKLEME.md).
- **Her dil için 11 paket:** 4 zorluk (Başlangıç'tan Uzman'a) + ücretsiz
  "Kısa & Öz" hızlı paketi + 4 tema (Atasözleri, Bilgelik, Nükte, Edebiyat) +
  1 premium Klasikler; hepsi o dile özgü ve zorluk algoritmasıyla otomatik
  derecelendirilmiş.
- **Kolay başlangıç:** İlk bulmacada yalnız üç harf eksiktir; verilen harfler
  seviye ilerledikçe azalır (`lib/engine/starter_letters.dart`).
- **Yol:** onluk bölümlere ayrılmış seviyeler, sıradaki bulmaca hep hazır.
- **İpuçları:** 5 ile başlar; ipuçsuz çözüm +1, günlük bulmaca +2, bölüm sonu +5,
  video +3. "Nereye bakmalı?" ipucu ücretsizdir. Premium'da sınırsız.
- **24 başarım ve istatistikler.** Çözülen her söz paylaşılabilen bir karta dönüşür.
- **7 dilde tam yerelleştirme:** Arayüzün her ekranı + paylaşım metni +
  günlük hatırlatma bildirimi seçilen dilde. Ayarlardan dil seçimi (veya
  cihaz dilini izle). Her dil **kendi alfabesinde ve kendi popüler klavyesinde**
  oynanır (Türkçe-Q, Almanca QWERTZ, Fransızca AZERTY, diğerleri QWERTY):
  Türkçe 29 harf (İ/ı ayrımı doğru), İspanyolca Ñ. Şifre matematiği her alfabe
  için determinizm ve sabit-noktasızlık testiyle kanıtlı.
- **Görünüm:** paketler bez ciltli kitaplardır (`lib/ui/theme/book_style.dart`).
  Uygulama simgesi şişe yeşili üzerine krem "Q" ve altın soru işaretidir.
  Bütün raster simgeler `tool/generate_icons.py` ile üretilir; mağaza görselleri
  ve tanıtım filmi oyunun kendisinden çekilir ([store_assets/README.md](store_assets/README.md)).
- **Ses:** gerçek piyano kayıtlarından altı sakin parça ve kısa efektler (kaynak ve
  lisans: `assets/audio/CREDITS.txt`). Müzik ve efektin ayrı ses ayarı vardır,
  arka plana geçerken ses yumuşakça kısılır.
- **Her cihazda oynanış:** dokunmatik + **fiziksel klavye** (harf yaz,
  Backspace/Delete sil, oklarla gez, Ctrl/Cmd+Z geri al), PC, tablet ve
  TV için tam destek.
- **3 tema** (açık/koyu/sepya), ayarlanabilir yazı boyutu, renk körü dostu
  palet, titreşim, zen modu, günlük hatırlatma bildirimi.
- **Gelir:** AdMob ve tek seferlik **Premium** (reklamsız, sınırsız ipucu, iki ek
  paket). Çözüm ekranında reklam yoktur. İlk 6 çözümde geçiş reklamı, ilk 3
  çözümde banner gösterilmez; sonra geçiş reklamı 3 çözümde bir ve en az 120 sn
  arayla çıkar. Video isteğe bağlıdır. GDPR/UMP onay akışı entegredir.

## Teknik özet

- **Flutter** (stable) · Android `targetSdk 36`, `minSdk 24` · yalnız
  Android yayını; web derlemesi sadece önizleme amaçlı.
- Backend yok, hesap yok, oyun verisi cihazda kalır (mağaza "Veri
  güvenliği" formu için büyük avantaj).
- Deterministik motor: gün/şifre seçimi her cihazda ve platformda birebir
  aynıdır (özel 32-bit RNG + FNV-1a; golden-vector testleriyle kilitli).
- 300+ otomatik test CI'da her push'ta koşar (motor + 7 alfabenin şifre
  matematiği, veri seti + ses varlığı doğrulaması, harf-girişi/undo/süre
  regresyonları, fiziksel klavye, yerelleştirme, streak gün sınırları,
  ekonomi, premium kapılama, müzik/ses ayarları, kutlama animasyonları,
  uçtan uca çözüm akışı). CI ayrıca `dart format` ve `flutter analyze`
  geçişini zorunlu tutar.
- **i18n:** `flutter_localizations` + gen-l10n; çeviriler `lib/l10n/app_*.arb`
  dosyalarında. Yeni dil eklemek = bir alfabe kaydı + bir ARB dosyası.

### Yerelde geliştirme (opsiyonel)

```bash
bash tool/setup_flutter.sh          # Flutter SDK kurar (Linux)
flutter pub get
flutter test                        # tüm testler
flutter run -d chrome               # tarayıcıda çalıştır
```

### Sürüm çıkarma

`pubspec.yaml` içindeki sürüm adını ve `AppConfig.appVersion`'ı birlikte artırın,
push'layın, Actions'tan imzalı AAB'yi indirin. Sürüm kodu CI'da commit sayısından
gelir, elle artırılmaz.

## Dürüst beklenti notu

Hiçbir mağaza uygulamasında gelir *garantisi* verilemez. Bu proje, organik
keşif şansını en üst düzeye çıkaran kanıtlanmış unsurları eksiksiz uygular:
doğru niş (talep kanıtlı, rekabet zayıf), ASO'ya hazır mağaza metinleri,
günlük alışkanlık döngüsü + bildirim, paylaşım virali, puan isteme akışı ve
hazır reklam+premium altyapısı. İlk haftalarda indirmeler yavaş başlar;
mağaza sıralaması oturdukça (genellikle 2-3 ay) organik trafik birikir.
