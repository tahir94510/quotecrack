# Sürüm yayınlama

Oyun Google Play'de yayında. Bu sayfa yeni bir sürümün çıkış yolunu ve Play Console'daki
beyanların neye dayandığını anlatır. İlk kurulumun (hesap, 12 testçi, 14 gün) eski
anlatımı git geçmişinde `docs/YAYINLAMA_REHBERI.md` adıyla durur.

## 1. Sürümü hazırla

1. `pubspec.yaml` içindeki sürüm adını ve `lib/config/app_config.dart` içindeki
   `appVersion`'ı birlikte artır. Sürüm kodu CI'da commit sayısından gelir.
2. `docs/STORE_LISTING.md` içindeki sürüm notlarını yedi dilde yaz.
3. Dala gönder. CI şunları yapar: biçim, çözümleme, testler, imzalı paket, web derlemesi.
   Yeşil değilse yayın yok.
4. Actions > ilgili çalışma > Artifacts: `quotecrack-release-aab`.

## 2. Önce dahili test

Play Console > Test edin ve yayınlayın > Dahili test. `app-release.aab` dosyasını yükle,
telefona Play'den kur, `docs/KALITE_KONTROL.md` B turunu yap. Pakette gerçek reklamlar
çalışır: bakılır, tıklanmaz.

## 3. Üretim: kademeli

1. Üretim > Yeni sürüm > aynı paketi "kitaplıktan ekle".
2. Kademeli yayın yüzdesi: önce %20, iki gün sonra %50, sonra %100.
3. Android vitals'ta kilitlenme oranı %1'i geçerse ya da "satın alma" yorumu gelirse
   **Kademeli yayını durdur**. Düzeltme her zaman daha yüksek sürüm koduyla çıkar, eski
   paket yeniden yayımlanamaz.
4. Mağaza sayfası, web sitesi ve sürüm aynı gün çıkar, çünkü üçü aynı oyunu anlatır.

## 4. Web sitesi

`pages/` klasörü varsayılan dala girince GitHub Pages'e çıkar. Sayfalar elle
düzenlenmez: sözler `tool/site/text/`, kurucu `tool/site/build_site.py`. Şu adresler
asla değişmez: `/`, `privacy.html` (uygulamanın içinde ve Play Console'da yazılı),
`delete.html` (Play Console'da yazılı).

## 5. Play Console beyanları ve dayanakları

| Beyan | Cevap | Neden |
|---|---|---|
| Gizlilik politikası | `…/quotecrack/privacy.html` | `pages/privacy.html` |
| Reklam | Var | AdMob |
| Uygulama erişimi | Kısıtlama yok | Hesap ve giriş yok |
| Hedef kitle | 13 ve üstü | Çocuklara yönelik değil |
| Reklam kimliği | Kullanılıyor, amaç reklam | AdMob |
| Veri güvenliği: cihaz kimlikleri | Toplanıyor ve paylaşılıyor, amaç reklam | AdMob |
| Veri güvenliği: yaklaşık konum | Toplanıyor ve paylaşılıyor, amaç reklam | AdMob IP'den çıkarır |
| Veri güvenliği: diğerleri | Toplanmıyor | Oyun verisi cihazda kalır |
| Aktarımda şifreleme | Evet | AdMob HTTPS kullanır |
| Silme isteği yolu | Evet, `…/quotecrack/delete.html` | Veri cihazda, kullanıcı siler |

2.16'da üç ek reklam ağı (AppLovin, Unity, Pangle) çıktı. Formda bunlara özel bir satır
yoksa değişiklik gerekmez.

## 6. İmza anahtarı

Paketler GitHub Secrets'taki yükleme anahtarıyla imzalanır (`KEYSTORE_BASE64`,
`KEYSTORE_PASSWORD`, `KEY_ALIAS`, `KEY_PASSWORD`). Anahtar repoda değildir. Kaybolursa
Play Console > Uygulama imzalama > "Yükleme anahtarını sıfırla", yenisi için Actions >
**Generate signing keystore**. "Failed to read key … not properly padded" hatasında
`KEY_PASSWORD`, `KEYSTORE_PASSWORD` ile aynı olmalıdır (PKCS12).
