# Quotecrack

Her sayının bir harf sakladığı kriptogram oyunu: harfleri yerine koyunca ünlü bir söz
ortaya çıkar. Yedi dil, internetsiz oyun, hesap yok.

- **Google Play:** https://play.google.com/store/apps/details?id=io.github.tahir94510.quotecrack
- **Site:** https://tahir94510.github.io/quotecrack/ (tarayıcıda oynamak için `/app/`)
- **Paket kimliği:** `io.github.tahir94510.quotecrack`

## Ad ve logo

| Yer | Yazılış |
|---|---|
| Uygulama, simge altı, bildirim, site | **Quotecrack** (tek kelime, yalnız Q büyük) |
| Mağaza başlığı | Aranan kelime + ad, örneğin `Cryptogram: Quotecrack Puzzles` |
| Satın alma | Quotecrack Premium |
| Telif sahibi | Luminosus Studios |

Logo: krem "Q", altın soru işareti ve şifre çizgisi, şişe yeşili bez üzerinde
(`#265A4C` → `#14322B`). Renkli yüzeyde karosuz kullanılır. Bütün simgeler
`tool/generate_icons.py` ile, sitenin vektör logosu `tool/site/build_site.py` ile çizilir.

## Oyun

- **Seviyeler:** onluk bölümler. İlk bulmacada üç harf eksiktir, sonra verilen harfler
  azalır (`lib/engine/starter_letters.dart`).
- **Günlük bulmaca:** aynı dilde oynayan herkese aynı söz. Son altı günden kaçırılan biri
  sonradan çözülebilir ve seri korunur.
- **On bir kitap:** dört zorluk, beş konu, iki Premium kitap (Klasikler, Yürek ve Cesaret).
- **İpuçları:** "nereye bakmalı" ücretsizdir. Harf 1, kelime eksik harfi kadar ipucu yer.
  İpuçsuz çözüm +1, günlük +2, bölüm sonu +5, video +3. Premium'da sınırsız.
- **Yedi dil:** her birinin kendi sözleri (481 ile 582 arası), alfabesi ve klavyesi.
  Sözler halk mirası ya da kamu malıdır, kaynağı kesin olmayan "Atfedilen" diye yazılır.
- **Görünüm ve ses:** açık, koyu, sepya; büyük yazı, renk körü paleti; gerçek piyano
  kayıtları (`assets/audio/CREDITS.txt`).
- **Gelir:** AdMob ve tek seferlik Premium. Bulmaca çözerken reklam yoktur. İlk 6 çözümde
  geçiş reklamı, ilk 3 çözümde banner çıkmaz.

## Kod

Flutter, Android `minSdk 24`. Sunucu yok, oyun verisi cihazda kalır. Günlük seçim ve
şifre her cihazda aynı sonucu verir (`lib/engine`).

```bash
bash tool/setup_flutter.sh      # Flutter SDK (Linux)
flutter pub get
flutter test                    # bütün testler
flutter run -d chrome           # tarayıcıda çalıştır
python3 tool/site/build_site.py # web sitesini yeniden kur
```

Her gönderimde CI biçimi, çözümlemeyi, testleri ve imzalı paketi üretir.

| Belge | Ne için |
|---|---|
| [docs/SURUM_YAYINLAMA.md](docs/SURUM_YAYINLAMA.md) | Yeni sürüm, kademeli yayın, Play beyanları |
| [docs/KALITE_KONTROL.md](docs/KALITE_KONTROL.md) | Otomatik ve elle yapılan kontroller |
| [docs/STORE_LISTING.md](docs/STORE_LISTING.md) | Yedi dilde mağaza metinleri |
| [store_assets/README.md](store_assets/README.md) | Mağaza görselleri ve film nasıl çekilir |
| [docs/PLAY_ASO.md](docs/PLAY_ASO.md) | Kitle, arama ve ölçüm |
| [docs/MONETIZASYON.md](docs/MONETIZASYON.md) | AdMob ve Premium |
| [docs/ICERIK_EKLEME.md](docs/ICERIK_EKLEME.md) | Yeni söz ve başarım ekleme |
| [ROADMAP.md](ROADMAP.md) | Sırada ne var |

Depo herkese açıktır ama kod serbest değildir: [LICENSE](LICENSE). Depo açık ve Pages etkin
kaldığı sürece gizlilik sayfası yaşar, Play Console bu adrese bağlıdır.
