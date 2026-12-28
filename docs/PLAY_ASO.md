# Play Store ASO / Doğal Büyüme Rehberi

Ücretli reklam yapmadan, oyunu kendi kendine büyütecek Play Console
kaldıraçları. Sıralamayı en çok şu sinyaller belirler: başlık ve açıklamadaki
anahtar kelimeler, yükleme/çökme oranı, puan ve yorumlar, ve KALICILIK
(D1/D7/D30 geri dönüş). Kalıcılık uzun vadede en güçlü sinyaldir.

## Kitle: önce kriptogram sevenler

Karar (28 Aralık 2026): vaat ve anahtar kelime kriptogram kalır, giriş herkese kolaydır.

- **Para niş kitleden geldi.** 6 ayda 82 cihaz edinmenin 11'i ABD'den, iki satışın ikisi de ABD'den.
- **Niş küçük değil.** ABD'de gazete bulmacası geleneği var. PlaySimple'ın 2025'te çıkan
  Cryptogram'ı 820 bin yüklemede, son 4 haftada 210 bin (appgoblin.info, Aralık 2026).
- **Rakibin en çok aldığı şikâyet** bulmaca ortasında reklam ve süre baskısı (App Store,
  Cryptogram: Word Brain Puzzle, 243 bin puan). Bizde ikisi de yok, mağaza metni bunu söyler.
- **Yaş:** benzer bir bulmaca sitesinin yaşı bilinen ziyaretçilerinin yarısı 65 üstü, üçte ikisi
  kadın (themahjong.com, 2023-24). Bu yüzden büyük yazı, sakin ses, süre baskısı yok.
- **Genel kitle denemesi pahalı:** Google 19,6 bin kez gösterdi, 50 kişi yükledi (%0,26).
  "Kelime oyunu" diye geniş yarışmak bütçesi olan yayıncıların işi.

## Kritik kontrol listesi (etkiye göre sıralı)

1. **Lokalize mağaza listeleri (en büyük kaldıraç).** Google Play, listen
   olmayan dillerde otomatik (makine) çeviri GÖSTERİR, yani teknik olarak
   şart değil. Ama otomatik çeviri: (a) o dilin anahtar kelimeleri için
   sıralamada elle yazılmış liste kadar iyi değildir, (b) "Google tarafından
   çevrildi" notuyla gelir ve dönüşümü düşürür. Yedi dilin
   elle yazılmış metni hazır: [STORE_LISTING.md](STORE_LISTING.md).
2. **Ekran görüntüleri.** Hazır: her dil ve cihaz türü için 7 görsel
   (`store_assets/screenshots/`). İlk ikisi en kritik.
3. **Feature graphic + video.** Yedi dilde afiş hazır (`store_assets/`), 21 sn'lik
   film `tool/make_promo_video.py` ile üretilir; Play'e YouTube bağlantısı girilir.
4. **Başlık ve kısa açıklama keyword'leri.** Yapıldı: cryptogram, cipher puzzle,
   decrypt quotes başlıkta/açıklamada doğal geçiyor. Başlık 30 karakter dolu
   kullanılmalı (şu an "Cryptogram: Quotecrack Puzzles").
5. **Kategori ve etiketler.** Aşağıdaki "Mağaza ayarları" bölümünde kesin
   seçimler verildi (kategori = Word; doğru 5 etiket; kaçınılacaklar).
6. **İçerik derecelendirme + Data safety formları.** Doldurulmalı (AdMob veri
   topladığı için Data safety'de beyan; SURUM_YAYINLAMA'da anlatıldı).
7. **Uygulama içi puan isteği.** Entegre (ilk birkaç çözümden sonra bir kez).
   Puan sayısı ve ortalaması doğrudan sıralama ve dönüşüm sinyalidir.
8. **app-ads.txt.** MONETIZASYON.md'de anlatıldı; gelir oturunca yap.
9. **Düzenli güncelleme kadansı.** Play "tazelik"i ödüllendirir. Çeyrekte bir
   içerik partisi (ICERIK_EKLEME.md) + "Yenilikler" notu yaz.
10. **Yorumlara yanıt ver.** Özellikle ilk haftalarda; yanıt oranı bir
    sıralama sinyali ve topluluk kurmanın en ucuz yolu.
11. **Store listing experiments (A/B).** Trafik oturduktan sonra ikon ve
    feature graphic için A/B testi aç; en iyi dönüşeni tut.

## Mağaza ayarları: kategori ve etiketler (2026 Play Console, kesin öneri)

Play Console > Grow > Store presence > **Store settings**.

### Uygulama veya oyun
**Oyun (Game).**

### Kategori
**Word (Kelime).** En doğru kategori bu: Quotecrack özünde ünlü sözleri/kelimeleri
çözdüğün bir KELİME oyunu. "Word" kategorisi "Puzzle"a göre daha odaklı ve daha
az doygun; kaliteli bir kriptogram burada daha kolay sıralanır. (Ham hacim
istersen "Puzzle" da seçilebilir, ama tavsiye "Word".)

### Etiketler (en fazla 5): "Etiket" ve "İlgili etiket"
Play'in etiket seçici **sabit bir taksonomidir** (TR arayüzde sütunlar:
"Etiket" = seçtiğin etiket, "İlgili etiketler" = Google'ın o etiketi bağladığı
geniş kategoriler/yerleşim). Etiketler birer **anahtar kelime DEĞİLDİR** (metin
aramasını doğrudan etkilemez); Google'ın **öneri/benzer-uygulama** yerleşimini
besler. Bu yüzden ölçüt **doğruluktur**: oyununun mekaniğine uymayan bir etiket,
yanlış kitleyi çeker → hızlı kaldırma → sıralama düşer.

**Önerilen 5 etiket (TR seçicideki gerçek adlarla; Etiket → İlgili etiketler):**
1. **Kelime → Kelime**: temel mekanik (harf-ikamesiyle söz çözme).
2. **Bulmaca → Bulmaca**: geniş bulmaca yerleşimi.
3. **Mantık bilmecesi → Bulmaca**: tümevarımsal (harf sıklığı, kısa kelimeler) çözüm.
4. **Zeka oyunu → Bulmaca, Zeka oyunu**: kriptogram klasik bir zeka bilmecesidir.
5. **Kelime oyunu / Kelime bulmaca → Kelime** (seçici sunuyorsa). Sunmuyorsa ikinci
   bir **Bulmaca → Kelime** varyantı da iyidir: seni hem Bulmaca hem Kelime
   yerleşimine sokar.

**Kaçın:** **"Kelime arama" (Word search)**: ızgarada gizli kelime bulma
mekaniğidir; kriptogramla alakasız, yanlış kitle çeker. Seçme.

> Not: Play yalnızca kendi sunduğu etiketlerden seçtirir; liste zamanla küçük
> değişiklikler gösterir. İlke sabit: şu kümeden en yakın ve DOĞRU olanları seç:
> {Kelime, Bulmaca, Mantık bilmecesi, Zeka oyunu, (varsa) Kelime oyunu/bulmaca}.
> Oyuncusu başka bir oyun bekleyecek hiçbir etiketi seçme.

### Tamamlanması gereken diğer mağaza unsurları
- **İçerik derecelendirme (IARC anketi):** İçerik temiz (söz + bulmaca) → beklenen
  sonuç **Everyone / PEGI 3**. Ankette **"reklam içerir"** olarak işaretle (AdMob).
- **Hedef kitle ve içerik:** Yaş gruplarını **13+** seç (reklam/IAP olduğu için
  çocuklara yönelik DEĞİL; "Designed for Families" gereksinimlerinden kaçınmak için
  13 yaş altını işaretleme).
- **Reklam beyanı:** Store settings'te **"Bu uygulama reklam içeriyor: Evet".**
- **Veri güvenliği (Data safety):** AdMob'un topladığı veriyi beyan et
  (SURUM_YAYINLAMA.md). Oyun verisi cihazda kalır → hesap/konum yok.
- **Gizlilik politikası URL'si:** `https://tahir94510.github.io/quotecrack/privacy.html`.

## Kalıcılık (uzun vadeli sıralamanın motoru) - hepsi mevcut

- Günlük bulmaca + seri (streak) + isteğe bağlı hatırlatma bildirimi.
- 24 achievement + yeni içerikte "NEW" etiketi (geri dönüş için kanca).
- Sonuç paylaşımı: süre + seri içeren metinle organik viral döngü.
- Çevrim dışı, hesapsız, reklamsız çözüm ekranı (yüksek memnuniyet, iyi yorum).

## Ölçüm

Yayından 4-6 hafta sonra: Play Console > Acquisition ile keyword/sayfa
trafiğini, Quality > Android vitals ile çökme/ANR'yi izle. Düşük D1 retention
görürsen ilk-deneyim (onboarding + ilk bulmaca) akışını sadeleştir; düşük
dönüşüm görürsen ekran görüntülerini/başlığı revize et.
